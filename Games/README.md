# Games

This folder contains the individual games / scripts for **&dcp**.

## Layout

Two layouts are supported by `Loader.lua` (in the repo root):

### Single-file game

```
Games/
  MyGame.lua
```

Load it with:

```bash
lua ../Loader.lua MyGame
```

Or from Lua:

```lua
local Loader = require("Loader")
local game = Loader.load("MyGame")
```

### Folder game

```
Games/
  MyGame/
    init.lua
    ... (extra files for this game)
```

`init.lua` is the entry point that `Loader.lua` will load.

## Adding a game

1. Create `Games/<GameName>.lua` (or `Games/<GameName>/init.lua`).
2. Run `lua ../Loader.lua` to verify it is listed.
3. Run `lua ../Loader.lua <GameName>` to test it.

> Note: `Loader.lua` lives in the repo root, **not** in this folder.
