--[[----------------------------------------------------------------------------
  &dcp - Loader.lua
  ------------------------------------------------------------------------------
  Main loader for the -dcp.cc project.

  Usage:
    -- As a module (from your own code):
    local Loader = require("Loader")
    local games = Loader.listGames()          -- list available games
    local game  = Loader.load("MyGame")       -- load one game
    local all   = Loader.loadAll()            -- load everything in Games/

    -- From the command line:
    lua Loader.lua                -- list available games
    lua Loader.lua MyGame         -- load Games/MyGame.lua
    lua Loader.lua MyGame --list  -- (same as above, explicit)

  Layout expected by this loader:
    Loader.lua          <- this file (repo root)
    Games/
      MyGame.lua        <- single-file game
      OtherGame/
        init.lua        <- folder game (init.lua is loaded)
        ...             <- extra files for that game

  Author: &dcp
  License: See LICENSE.md (Non-Commercial Use Only)
----------------------------------------------------------------------------]]--

local Loader = {}

Loader._VERSION = "1.0.0"
Loader._NAME = "&dcp Loader"

-- Configuration --------------------------------------------------------------
Loader.Config = {
  gamesDir = "Games",   -- folder that contains the games (relative to root)
  initFile = "init.lua", -- file loaded for folder-style games
  verbose  = true,       -- print log lines to stdout
}

-- Internal helpers -----------------------------------------------------------

local function joinPath(a, b)
  if a == "" or a == "." then return b end
  if a:sub(-1) == "/" or a:sub(-1) == "\\" then return a .. b end
  return a .. "/" .. b
end

local function fileExists(path)
  local f = io.open(path, "r")
  if f then f:close() return true end
  return false
end

local function isWindows()
  return package.config:sub(1, 1) == "\\"
end

local function scriptDir()
  -- Try to resolve the directory this file lives in (Lua 5.1+ / LuaJIT).
  if debug and debug.getinfo then
    local info = debug.getinfo(1, "S")
    if info and info.source and info.source:sub(1, 1) == "@" then
      local path = info.source:sub(2)
      local dir = path:match("^(.*)[/\\][^/\\]*$") or "."
      return dir
    end
  end
  return "."
end

local function log(fmt, ...)
  if Loader.Config.verbose then
    io.write("[&dcp] " .. string.format(fmt, ...) .. "\n")
  end
end

local function listDirectory(dir)
  -- Returns a list of entry names (not full paths), or {} on failure.
  -- 1) Try LuaFileSystem if it is available.
  local ok, lfs = pcall(require, "lfs")
  if ok and lfs and lfs.dir then
    local entries = {}
    for entry in lfs.dir(dir) do
      if entry ~= "." and entry ~= ".." then
        entries[#entries + 1] = entry
      end
    end
    table.sort(entries)
    return entries
  end

  -- 2) Fall back to the OS shell.
  local cmd
  if isWindows() then
    cmd = string.format('dir /b "%s" 2>nul', dir)
  else
    cmd = string.format('ls -1 "%s" 2>/dev/null', dir)
  end
  local pipe = io.popen(cmd)
  if not pipe then return {} end
  local entries = {}
  for line in pipe:lines() do
    line = line:gsub("\r$", "")
    if line ~= "" then entries[#entries + 1] = line end
  end
  pipe:close()
  table.sort(entries)
  return entries
end

local function resolveGamesDir()
  local dir = scriptDir()
  local candidate = joinPath(dir, Loader.Config.gamesDir)
  if fileExists(joinPath(candidate, ".gitkeep"))
     or fileExists(joinPath(candidate, "README.md"))
     or #listDirectory(candidate) > 0 then
    return candidate
  end
  -- Fall back to CWD-relative path (e.g. `lua Loader.lua` from repo root).
  return Loader.Config.gamesDir
end

-- Public API -----------------------------------------------------------------

--- List all games found in the Games folder.
--- Returns an array of game names (strings).
--- A "game" is either Games/<Name>.lua or Games/<Name>/init.lua.
function Loader.listGames()
  local gamesDir = resolveGamesDir()
  local entries = listDirectory(gamesDir)
  local games = {}

  for _, entry in ipairs(entries) do
    if entry:match("%.lua$") then
      games[#games + 1] = entry:gsub("%.lua$", "")
    else
      -- Folder-style game: only count it if it has an init.lua.
      local initPath = joinPath(joinPath(gamesDir, entry), Loader.Config.initFile)
      if fileExists(initPath) then
        games[#games + 1] = entry
      end
    end
  end

  table.sort(games)
  return games
end

--- Load a single game by name.
--- @param name string  Game name without extension, e.g. "MyGame"
--- @return any  Whatever the game file returns (or true if it returns nothing).
--- @return string|nil  Error message on failure, nil on success.
function Loader.load(name)
  if type(name) ~= "string" or name == "" then
    return nil, "game name must be a non-empty string"
  end

  local gamesDir = resolveGamesDir()
  local candidates = {
    joinPath(gamesDir, name .. ".lua"),
    joinPath(joinPath(gamesDir, name), Loader.Config.initFile),
  }

  local path = nil
  for _, candidate in ipairs(candidates) do
    if fileExists(candidate) then path = candidate break end
  end

  if not path then
    return nil, string.format("game '%s' not found in %s/", name, gamesDir)
  end

  log("loading '%s' from %s", name, path)

  local chunk, err = loadfile(path)
  if not chunk then
    return nil, string.format("failed to load %s: %s", path, tostring(err))
  end

  local ok, result = pcall(chunk)
  if not ok then
    return nil, string.format("error while running %s: %s", path, tostring(result))
  end

  -- If the game returns a function, call it (common loader pattern).
  if type(result) == "function" then
    local okFn, fnResult = pcall(result)
    if not okFn then
      return nil, string.format("error while calling %s: %s", path, tostring(fnResult))
    end
    return fnResult
  end

  return result == nil and true or result
end

--- Load every game found in the Games folder.
--- @return table  Map of game name -> loaded result (or error string).
function Loader.loadAll()
  local results = {}
  for _, name in ipairs(Loader.listGames()) do
    local result, err = Loader.load(name)
    results[name] = err and ("ERROR: " .. err) or result
  end
  return results
end

--- Print the list of available games to stdout.
function Loader.printGames()
  local games = Loader.listGames()
  if #games == 0 then
    log("no games found in %s/", resolveGamesDir())
    return games
  end
  log("available games (%d):", #games)
  for _, name in ipairs(games) do
    io.write("  - " .. name .. "\n")
  end
  return games
end

-- Command-line entry point ---------------------------------------------------
-- Runs only when this file is executed directly (`lua Loader.lua ...`),
-- not when it is require()'d as a module.

local function isMainChunk()
  if not arg or not arg[0] then return false end
  local invoked = tostring(arg[0]):gsub("\\", "/")
  local thisFile = scriptDir() .. "/Loader.lua"
  thisFile = thisFile:gsub("\\", "/")
  return invoked == thisFile or invoked:match("Loader%.lua$")
end

if isMainChunk() then
  local target = arg[1]
  if target == nil or target == "--list" or target == "-l" then
    Loader.printGames()
  elseif target == "--help" or target == "-h" then
    io.write(table.concat({
      Loader._NAME .. " v" .. Loader._VERSION,
      "",
      "Usage:",
      "  lua Loader.lua            List available games",
      "  lua Loader.lua <Game>     Load Games/<Game>.lua",
      "",
    }, "\n"))
  else
    local result, err = Loader.load(target)
    if err then
      io.stderr:write("[&dcp] ERROR: " .. err .. "\n")
      os.exit(1)
    end
    log("loaded '%s' successfully", target)
    if type(result) == "table" then
      log("returned table with %d key(s)", select("#", next(result) and result or {}))
    end
  end
end

return Loader
