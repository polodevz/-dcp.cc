local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local v4

do
	local function v5()
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local UserInputService = game:GetService("UserInputService")
		local HttpService = game:GetService("HttpService")
		local LocalPlayer = Players.LocalPlayer
		local ok, result = pcall(function()
			return getgenv()
		end)
		local _G_ = ok and type(result) == "table" and result or _G

		if type(_G_.NEOX_UHRR_Unload) == "function" then
			pcall(_G_.NEOX_UHRR_Unload)
		end

		local t1 = {
			TITLE = "NEOX HUB - Hyper Realistic Ragdoll",
			LOGO = "rbxthumb://type=Asset&id=80622869023191&w=150&h=150",
			DIR = "NEOX HUB/Unstable Hyper Realistic Ragdoll",
			Registry = {},
			Toggles = {},
			pickers = {},
			connections = {},
			unloadHooks = {},
			alerts = true,
			alive = true
		}
		local v15 = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function"

		v15 = v15 and typeof(isfolder) == "function" and typeof(makefolder) == "function"

		local function v16(p1)
			if not v15 then
				return
			end

			pcall(function()
				if not isfolder("NeoxHub") then
					makefolder("NeoxHub")
				end

				writefile("NeoxHub/WindUI.lua", p1)
			end)
		end
		local function v17(p2)
			if type(p2) == "string" then
				if not (#p2 < 10000) then
					local chunk = loadstring(p2)

					if not chunk then
						return nil
					end

					local ok2, result2 = pcall(chunk)

					return ok2 and type(result2) == "table" and type(result2.CreateWindow) == "function" and result2 or nil
				end
			end

			return nil
		end

		local lua

		if v15 then
			pcall(function()
				if isfile("NeoxHub/WindUI.lua") then
					lua = readfile("NeoxHub/WindUI.lua")
				end
			end)
		end

		local v22 = v17(lua)

		if v22 then
			task.spawn(function()
				task.wait(15)

				local ok2, result2 = pcall(function()
					return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
				end)

				if ok2 and type(result2) == "string" and #result2 > 10000 and result2 ~= lua then
					v16(result2)
				end
			end)
		else
			local v25

			for i = 1, 4 do
				local ok2, result2 = pcall(function()
					return game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua")
				end)
				local v29 = ok2 and v17(result2) or nil

				if v29 then
					v22 = v29
					v16(result2)

					break
				end

				v25 = ok2 and "bad source" or result2

				if i < 4 then
					task.wait(2)
				end
			end

			if not v22 then
				error("[NEOX HUB] WindUI failed to load after 4 tries. Re-execute. Last error: " .. tostring(v25), 0)
			end
		end

		t1.WindUI = v22
		pcall(function()
			v22:AddTheme({
				Name = "NEOX",
				Background = Color3.fromHex("#0f0f1a"),
				Dialog = Color3.fromHex("#161624"),
				Accent = Color3.fromHex("#7c3aed"),
				Outline = Color3.fromHex("#7c3aed"),
				Button = Color3.fromHex("#3b2f6e"),
				Text = Color3.fromHex("#f0eeff"),
				Placeholder = Color3.fromHex("#9d8ec7"),
				Icon = Color3.fromHex("#c4b5fd"),
				Slider = Color3.fromHex("#7c3aed"),
				SectionBoxBackground = Color3.fromHex("#c4b5fd"),
				SectionBoxBackgroundTransparency = 0.96,
				SectionBoxBorder = Color3.fromHex("#7c3aed"),
				SectionExpandIcon = Color3.fromHex("#c4b5fd")
			})
		end)

		local t2 = {
			{
				"Home",
				"house"
			},
			{
				"Farm",
				"skull",
				"Main"
			},
			{
				"Rewards",
				"gift",
				"Main"
			},
			{
				"Events",
				"cloud-lightning",
				"Main"
			},
			{
				"Tools",
				"swords",
				"Arsenal"
			},
			{
				"Tool Mods",
				"sliders-horizontal",
				"Arsenal"
			},
			{
				"Hit Effects",
				"sparkles",
				"Arsenal"
			},
			{
				"Dummies",
				"users",
				"Sandbox"
			},
			{
				"Powers",
				"wand-sparkles",
				"Sandbox"
			},
			{
				"Aura",
				"orbit",
				"Sandbox"
			},
			{
				"Wardrobe",
				"shirt",
				"Sandbox"
			},
			{
				"Lab",
				"flask-conical",
				"Sandbox"
			},
			{
				"Perks",
				"ticket",
				"Sandbox"
			},
			{
				"Player",
				"user",
				"Character"
			},
			{
				"Protection",
				"shield",
				"Character"
			},
			{
				"Teleport",
				"map-pin",
				"Character"
			},
			{
				"World",
				"globe",
				"Character"
			},
			{
				"Visuals",
				"eye",
				"Tools"
			},
			{
				"Performance",
				"gauge",
				"Tools"
			},
			{
				"Server",
				"server",
				"Tools"
			},
			{
				"Misc",
				"layout-grid",
				"Tools"
			},
			{
				"Config",
				"folder-cog",
				"Hub"
			},
			{
				"Settings",
				"settings",
				"Hub"
			}
		}
		local t3 = {}
		local t4 = {}
		local t5 = {
			KoFarm = true,
			EventLoop = true,
			DummyAura = true,
			Orbit = true,
			Fly = true,
			Noclip = true,
			GodMode = true
		}
		local lang = {
			code = "en",
			cache = {},
			pending = {},
			live = {},
			flushing = false,
			queued = false,
			LIST = {
				{
					"English",
					"en"
				},
				{
					"Español",
					"es"
				},
				{
					"Português",
					"pt"
				},
				{
					"Bahasa Indonesia",
					"id"
				},
				{
					"Tiếng Việt",
					"vi"
				},
				{
					"Filipino",
					"tl"
				},
				{
					"ไทย",
					"th"
				},
				{
					"Türkçe",
					"tr"
				},
				{
					"Русский",
					"ru"
				},
				{
					"العربية",
					"ar"
				},
				{
					"Français",
					"fr"
				},
				{
					"Deutsch",
					"de"
				},
				{
					"Italiano",
					"it"
				},
				{
					"Polski",
					"pl"
				},
				{
					"Nederlands",
					"nl"
				},
				{
					"Українська",
					"uk"
				},
				{
					"हिन्दी",
					"hi"
				},
				{
					"اردو",
					"ur"
				},
				{
					"বাংলা",
					"bn"
				},
				{
					"Bahasa Melayu",
					"ms"
				},
				{
					"日本語",
					"ja"
				},
				{
					"한국어",
					"ko"
				},
				{
					"简体中文",
					"zh-CN"
				},
				{
					"繁體中文",
					"zh-TW"
				}
			},
			KEYS = {
				"Home",
				"Farm",
				"Main",
				"Rewards",
				"Events",
				"Tools",
				"Arsenal",
				"Tool Mods",
				"Hit Effects",
				"Dummies",
				"Sandbox",
				"Powers",
				"Aura",
				"Wardrobe",
				"Lab",
				"Perks",
				"Player",
				"Character",
				"Protection",
				"Teleport",
				"World",
				"Visuals",
				"Performance",
				"Server",
				"Misc",
				"Config",
				"Hub",
				"Settings",
				"Membership",
				"Account",
				"Community",
				"Status",
				"KO Farm",
				"Daily",
				"Stunt Book",
				"Event Loop",
				"On Hit Effects",
				"Dummy Actions",
				"Spawn",
				"Behaviour",
				"Size",
				"Dummy Aura",
				"Orbit Me",
				"Dummy Looks",
				"Lab Controls",
				"Gravity",
				"Free Pass Perks",
				"Vehicles",
				"Movement",
				"Sky Platform",
				"Places",
				"Players",
				"Maps",
				"Utility",
				"Auto KO Farm",
				"Seconds Between Rounds",
				"Fill The Map With Dummies Each Round",
				"Auto Revive When All Dummies Are Down",
				"Auto Complete And Claim Daily Tests",
				"Auto Claim Calendar Reward",
				"Auto Claim Playtime Gifts",
				"Auto Use Free Daily Event",
				"Claim Group Reward",
				"Auto Collect All Stickers",
				"Collect Missing Stickers Now",
				"Event",
				"Start Event",
				"Start Random Event",
				"Start Every Event",
				"Stop Current Event",
				"Auto Event Loop",
				"Loop These Events (Empty = All)",
				"Unlock All Tools",
				"Tool",
				"Hold Selected Tool",
				"Hotbar Tools (Up To 9)",
				"Gold Tools",
				"Tool Power Multiplier",
				"Fire Rate Multiplier",
				"Range Multiplier",
				"Knockback Multiplier",
				"Blast Size Multiplier",
				"No Recoil",
				"No Spread",
				"Full Auto (Hold To Fire)",
				"Every Hit Also Does",
				"Knock Out All",
				"Revive All",
				"Launch All",
				"Push All Away",
				"Pull All To Me",
				"Bring All To Me",
				"Blast All",
				"Ragdoll All",
				"Delete All",
				"Dummies To Spawn",
				"Spawn Dummies Around Me",
				"Freeze All In Place",
				"Dummies Come At You",
				"Dummies Fight Each Other",
				"Armed Dummies",
				"Dummies Can Hurt Me",
				"Release The Spider",
				"Release The Snake",
				"Power",
				"Use On All Dummies",
				"Freeze All",
				"Shock All",
				"Burn All",
				"Infect All",
				"Heal All",
				"Mend All Bones",
				"Grow All",
				"Shrink All",
				"Exact Size",
				"Set All To Exact Size",
				"Aura Does",
				"Aura Radius (studs)",
				"Dummies Orbit Me",
				"Orbit Radius",
				"Orbit Height",
				"Orbit Speed",
				"Body Type (New Dummies)",
				"Outfit",
				"Skin",
				"Goo Color",
				"Click Mode",
				"Stop Time",
				"Slow Motion",
				"Free Camera",
				"Grab With Tool Out",
				"Custom Gravity",
				"Unlock All Gamepass Perks",
				"Vehicle",
				"Drive Vehicle",
				"Get Out",
				"Walk Speed",
				"Speed",
				"Jump Power",
				"Hip Height",
				"Height",
				"Infinite Jump",
				"Fly (E Up, Q Down)",
				"Noclip",
				"God Mode (Untouchable)",
				"Anti Ragdoll",
				"Anti Fling And Knockback Shield",
				"Auto Heal And No Limp",
				"Instant Get Up",
				"Safe Sky Platform",
				"Platform Height",
				"Place",
				"Teleport To Place",
				"Refresh Places",
				"Ctrl + Click To Teleport",
				"Teleport To Player",
				"Map",
				"Go To Map",
				"Back To Spawn",
				"Instant Interact",
				"Player Aura",
				"Aura Color",
				"Full Bright",
				"No Camera Shake",
				"No Rendering",
				"FPS Cap",
				"Max FPS",
				"Rejoin",
				"Server Hop",
				"Join Smallest Server",
				"Anti AFK",
				"Load Infinite Yield",
				"Re-Hook Game",
				"Live",
				"Copy Premium Link",
				"Session",
				"Copy Discord Invite",
				"Unload NEOX HUB",
				"Profile Status",
				"Select Config",
				"Config Name",
				"Save As New / Update",
				"Load Selected",
				"Overwrite Selected",
				"Rename Selected",
				"Delete Selected",
				"Auto Load Selected Config On Start",
				"Auto Save Current Config",
				"Export Settings To Clipboard",
				"Paste Settings",
				"Import Pasted Settings",
				"Reset All Settings To Default",
				"Language",
				"Appearance",
				"Menu",
				"Keybinds",
				"About",
				"Theme",
				"See-Through Window",
				"Window Scale",
				"Menu Key",
				"Hide Pop-up Alerts",
				"Current Language",
				"Auto KO Farm Key",
				"Auto Event Loop Key",
				"Dummy Aura Key",
				"Dummies Orbit Me Key",
				"Fly (E Up, Q Down) Key",
				"Noclip Key",
				"God Mode (Untouchable) Key",
				"My Configs",
				"Automatic",
				"Clipboard",
				"Reset"
			},
			BUILTIN = {
				es = {
					"Inicio",
					"Farmeo",
					"Principal",
					"Recompensas",
					"Eventos",
					"Herramientas",
					"Arsenal",
					"Mejoras De Armas",
					"Efectos Al Golpear",
					"Muñecos",
					"Sandbox",
					"Poderes",
					"Aura",
					"Vestuario",
					"Laboratorio",
					"Ventajas",
					"Jugador",
					"Personaje",
					"Protección",
					"Teletransporte",
					"Mundo",
					"Visuales",
					"Rendimiento",
					"Servidor",
					"Varios",
					"Configuración",
					"Hub",
					"Ajustes",
					"Membresía",
					"Cuenta",
					"Comunidad",
					"Estado",
					"Farmeo De KO",
					"Diario",
					"Libro De Acrobacias",
					"Bucle De Eventos",
					"Efectos Al Golpear",
					"Acciones De Muñecos",
					"Aparecer",
					"Comportamiento",
					"Tamaño",
					"Aura De Muñecos",
					"Orbitar A Mi Alrededor",
					"Apariencia De Muñecos",
					"Controles Del Laboratorio",
					"Gravedad",
					"Ventajas De Pases Gratis",
					"Vehículos",
					"Movimiento",
					"Plataforma En El Cielo",
					"Lugares",
					"Jugadores",
					"Mapas",
					"Utilidades",
					"Farmeo De KO Automático",
					"Segundos Entre Rondas",
					"Llenar El Mapa De Muñecos En Cada Ronda",
					"Revivir Cuando Todos Los Muñecos Caigan",
					"Completar Y Reclamar Pruebas Diarias",
					"Reclamar Recompensa Del Calendario",
					"Reclamar Regalos Por Tiempo Jugado",
					"Usar El Evento Diario Gratis",
					"Reclamar Recompensa Del Grupo",
					"Recolectar Todas Las Pegatinas",
					"Recolectar Pegatinas Faltantes Ahora",
					"Evento",
					"Iniciar Evento",
					"Iniciar Evento Aleatorio",
					"Iniciar Todos Los Eventos",
					"Detener Evento Actual",
					"Bucle De Eventos Automático",
					"Repetir Estos Eventos (Vacío = Todos)",
					"Desbloquear Todas Las Herramientas",
					"Herramienta",
					"Sostener Herramienta Elegida",
					"Herramientas En La Barra (Hasta 9)",
					"Herramientas Doradas",
					"Multiplicador De Poder",
					"Multiplicador De Cadencia",
					"Multiplicador De Alcance",
					"Multiplicador De Empuje",
					"Multiplicador De Explosión",
					"Sin Retroceso",
					"Sin Dispersión",
					"Automático (Mantén Para Disparar)",
					"Cada Golpe También Hace",
					"Noquear A Todos",
					"Revivir A Todos",
					"Lanzar A Todos",
					"Empujar A Todos Lejos",
					"Atraer A Todos Hacia Mí",
					"Traer A Todos Hacia Mí",
					"Explotar A Todos",
					"Ragdoll A Todos",
					"Borrar A Todos",
					"Muñecos A Aparecer",
					"Aparecer Muñecos A Mi Alrededor",
					"Congelar A Todos En Su Lugar",
					"Los Muñecos Vienen Por Ti",
					"Los Muñecos Pelean Entre Sí",
					"Muñecos Armados",
					"Los Muñecos Pueden Herirme",
					"Liberar A La Araña",
					"Liberar A La Serpiente",
					"Poder",
					"Usar En Todos Los Muñecos",
					"Congelar A Todos",
					"Electrocutar A Todos",
					"Quemar A Todos",
					"Infectar A Todos",
					"Curar A Todos",
					"Reparar Todos Los Huesos",
					"Agrandar A Todos",
					"Encoger A Todos",
					"Tamaño Exacto",
					"Poner A Todos En Tamaño Exacto",
					"El Aura Hace",
					"Radio Del Aura (studs)",
					"Los Muñecos Orbitan A Mi Alrededor",
					"Radio De Órbita",
					"Altura De Órbita",
					"Velocidad De Órbita",
					"Tipo De Cuerpo (Muñecos Nuevos)",
					"Atuendo",
					"Piel",
					"Color Del Moco",
					"Modo De Clic",
					"Detener El Tiempo",
					"Cámara Lenta",
					"Cámara Libre",
					"Agarrar Con Herramienta",
					"Gravedad Personalizada",
					"Desbloquear Todas Las Ventajas De Pases",
					"Vehículo",
					"Conducir Vehículo",
					"Salir",
					"Velocidad Al Caminar",
					"Velocidad",
					"Poder De Salto",
					"Altura De Cadera",
					"Altura",
					"Salto Infinito",
					"Volar (E Subir, Q Bajar)",
					"Noclip",
					"Modo Dios (Intocable)",
					"Anti Ragdoll",
					"Anti Lanzamiento Y Escudo De Empuje",
					"Curación Automática Y Sin Cojera",
					"Levantarse Al Instante",
					"Plataforma Segura En El Cielo",
					"Altura De La Plataforma",
					"Lugar",
					"Teletransportarse Al Lugar",
					"Actualizar Lugares",
					"Ctrl + Clic Para Teletransportarse",
					"Teletransportarse Al Jugador",
					"Mapa",
					"Ir Al Mapa",
					"Volver Al Inicio",
					"Interacción Instantánea",
					"Aura Del Jugador",
					"Color Del Aura",
					"Brillo Total",
					"Sin Temblor De Cámara",
					"Sin Renderizado",
					"Límite De FPS",
					"FPS Máximos",
					"Reunirse",
					"Cambiar De Servidor",
					"Unirse Al Servidor Más Pequeño",
					"Anti AFK",
					"Cargar Infinite Yield",
					"Reconectar Al Juego",
					"En Vivo",
					"Copiar Enlace Premium",
					"Sesión",
					"Copiar Invitación De Discord",
					"Cerrar NEOX HUB",
					"Estado Del Perfil",
					"Elegir Configuración",
					"Nombre De La Configuración",
					"Guardar Como Nueva / Actualizar",
					"Cargar Elegida",
					"Sobrescribir Elegida",
					"Renombrar Elegida",
					"Borrar Elegida",
					"Cargar Configuración Elegida Al Iniciar",
					"Guardar Configuración Automáticamente",
					"Exportar Ajustes Al Portapapeles",
					"Pegar Ajustes",
					"Importar Ajustes Pegados",
					"Restablecer Todos Los Ajustes",
					"Idioma",
					"Apariencia",
					"Menú",
					"Atajos De Teclado",
					"Acerca De",
					"Tema",
					"Ventana Transparente",
					"Escala De La Ventana",
					"Tecla Del Menú",
					"Ocultar Alertas",
					"Idioma Actual",
					"Tecla De Farmeo De KO",
					"Tecla De Bucle De Eventos",
					"Tecla De Aura De Muñecos",
					"Tecla De Órbita De Muñecos",
					"Tecla De Volar",
					"Tecla De Noclip",
					"Tecla De Modo Dios",
					"Mis Configuraciones",
					"Automático",
					"Portapapeles",
					"Restablecer"
				},
				pt = {
					"Início",
					"Farm",
					"Principal",
					"Recompensas",
					"Eventos",
					"Ferramentas",
					"Arsenal",
					"Modificar Armas",
					"Efeitos Ao Acertar",
					"Bonecos",
					"Sandbox",
					"Poderes",
					"Aura",
					"Guarda-Roupa",
					"Laboratório",
					"Vantagens",
					"Jogador",
					"Personagem",
					"Proteção",
					"Teleporte",
					"Mundo",
					"Visuais",
					"Desempenho",
					"Servidor",
					"Diversos",
					"Configurações",
					"Hub",
					"Ajustes",
					"Assinatura",
					"Conta",
					"Comunidade",
					"Status",
					"Farm De KO",
					"Diário",
					"Livro De Acrobacias",
					"Loop De Eventos",
					"Efeitos Ao Acertar",
					"Ações Dos Bonecos",
					"Gerar",
					"Comportamento",
					"Tamanho",
					"Aura Dos Bonecos",
					"Orbitar Em Volta De Mim",
					"Visual Dos Bonecos",
					"Controles Do Laboratório",
					"Gravidade",
					"Vantagens De Passes Grátis",
					"Veículos",
					"Movimento",
					"Plataforma No Céu",
					"Lugares",
					"Jogadores",
					"Mapas",
					"Utilidades",
					"Farm De KO Automático",
					"Segundos Entre Rodadas",
					"Encher O Mapa De Bonecos Em Cada Rodada",
					"Reviver Quando Todos Os Bonecos Caírem",
					"Completar E Resgatar Testes Diários",
					"Resgatar Recompensa Do Calendário",
					"Resgatar Presentes Por Tempo Jogado",
					"Usar O Evento Diário Grátis",
					"Resgatar Recompensa Do Grupo",
					"Coletar Todos Os Adesivos",
					"Coletar Adesivos Faltando Agora",
					"Evento",
					"Iniciar Evento",
					"Iniciar Evento Aleatório",
					"Iniciar Todos Os Eventos",
					"Parar Evento Atual",
					"Loop De Eventos Automático",
					"Repetir Estes Eventos (Vazio = Todos)",
					"Desbloquear Todas As Ferramentas",
					"Ferramenta",
					"Segurar Ferramenta Escolhida",
					"Ferramentas Na Barra (Até 9)",
					"Ferramentas Douradas",
					"Multiplicador De Poder",
					"Multiplicador De Cadência",
					"Multiplicador De Alcance",
					"Multiplicador De Empurrão",
					"Multiplicador De Explosão",
					"Sem Recuo",
					"Sem Dispersão",
					"Automático (Segure Para Atirar)",
					"Cada Golpe Também Faz",
					"Nocautear Todos",
					"Reviver Todos",
					"Lançar Todos",
					"Empurrar Todos Para Longe",
					"Puxar Todos Para Mim",
					"Trazer Todos Até Mim",
					"Explodir Todos",
					"Ragdoll Em Todos",
					"Apagar Todos",
					"Bonecos Para Gerar",
					"Gerar Bonecos Ao Meu Redor",
					"Congelar Todos No Lugar",
					"Bonecos Vêm Atrás De Você",
					"Bonecos Brigam Entre Si",
					"Bonecos Armados",
					"Bonecos Podem Me Ferir",
					"Soltar A Aranha",
					"Soltar A Cobra",
					"Poder",
					"Usar Em Todos Os Bonecos",
					"Congelar Todos",
					"Eletrocutar Todos",
					"Queimar Todos",
					"Infectar Todos",
					"Curar Todos",
					"Consertar Todos Os Ossos",
					"Aumentar Todos",
					"Encolher Todos",
					"Tamanho Exato",
					"Deixar Todos No Tamanho Exato",
					"A Aura Faz",
					"Raio Da Aura (studs)",
					"Bonecos Orbitam Em Volta De Mim",
					"Raio Da Órbita",
					"Altura Da Órbita",
					"Velocidade Da Órbita",
					"Tipo De Corpo (Novos Bonecos)",
					"Roupa",
					"Pele",
					"Cor Da Gosma",
					"Modo De Clique",
					"Parar O Tempo",
					"Câmera Lenta",
					"Câmera Livre",
					"Agarrar Com Ferramenta",
					"Gravidade Personalizada",
					"Desbloquear Todas As Vantagens De Passes",
					"Veículo",
					"Dirigir Veículo",
					"Sair",
					"Velocidade Ao Andar",
					"Velocidade",
					"Força Do Pulo",
					"Altura Do Quadril",
					"Altura",
					"Pulo Infinito",
					"Voar (E Subir, Q Descer)",
					"Noclip",
					"Modo Deus (Intocável)",
					"Anti Ragdoll",
					"Anti Arremesso E Escudo De Empurrão",
					"Cura Automática E Sem Mancar",
					"Levantar Na Hora",
					"Plataforma Segura No Céu",
					"Altura Da Plataforma",
					"Lugar",
					"Teleportar Para O Lugar",
					"Atualizar Lugares",
					"Ctrl + Clique Para Teleportar",
					"Teleportar Para O Jogador",
					"Mapa",
					"Ir Para O Mapa",
					"Voltar Ao Início",
					"Interação Instantânea",
					"Aura Do Jogador",
					"Cor Da Aura",
					"Brilho Total",
					"Sem Tremor De Câmera",
					"Sem Renderização",
					"Limite De FPS",
					"FPS Máximo",
					"Reentrar",
					"Trocar De Servidor",
					"Entrar No Menor Servidor",
					"Anti AFK",
					"Carregar Infinite Yield",
					"Reconectar Ao Jogo",
					"Ao Vivo",
					"Copiar Link Premium",
					"Sessão",
					"Copiar Convite Do Discord",
					"Fechar NEOX HUB",
					"Status Do Perfil",
					"Escolher Configuração",
					"Nome Da Configuração",
					"Salvar Como Nova / Atualizar",
					"Carregar Escolhida",
					"Sobrescrever Escolhida",
					"Renomear Escolhida",
					"Apagar Escolhida",
					"Carregar Configuração Escolhida Ao Iniciar",
					"Salvar Configuração Automaticamente",
					"Exportar Ajustes Para A Área De Transferência",
					"Colar Ajustes",
					"Importar Ajustes Colados",
					"Redefinir Todos Os Ajustes",
					"Idioma",
					"Aparência",
					"Menu",
					"Atalhos",
					"Sobre",
					"Tema",
					"Janela Transparente",
					"Escala Da Janela",
					"Tecla Do Menu",
					"Esconder Alertas",
					"Idioma Atual",
					"Tecla Do Farm De KO",
					"Tecla Do Loop De Eventos",
					"Tecla Da Aura Dos Bonecos",
					"Tecla Da Órbita Dos Bonecos",
					"Tecla De Voar",
					"Tecla Do Noclip",
					"Tecla Do Modo Deus",
					"Minhas Configurações",
					"Automático",
					"Área De Transferência",
					"Redefinir"
				},
				id = {
					"Beranda",
					"Farm",
					"Utama",
					"Hadiah",
					"Event",
					"Alat",
					"Senjata",
					"Modifikasi Alat",
					"Efek Saat Memukul",
					"Boneka",
					"Sandbox",
					"Kekuatan",
					"Aura",
					"Lemari Baju",
					"Lab",
					"Keuntungan",
					"Pemain",
					"Karakter",
					"Perlindungan",
					"Teleportasi",
					"Dunia",
					"Visual",
					"Performa",
					"Server",
					"Lainnya",
					"Konfigurasi",
					"Hub",
					"Pengaturan",
					"Keanggotaan",
					"Akun",
					"Komunitas",
					"Status",
					"Farm KO",
					"Harian",
					"Buku Aksi",
					"Ulangi Event",
					"Efek Saat Memukul",
					"Aksi Boneka",
					"Munculkan",
					"Perilaku",
					"Ukuran",
					"Aura Boneka",
					"Mengorbit Di Sekitarku",
					"Tampilan Boneka",
					"Kontrol Lab",
					"Gravitasi",
					"Keuntungan Gamepass Gratis",
					"Kendaraan",
					"Gerakan",
					"Platform Langit",
					"Tempat",
					"Pemain",
					"Peta",
					"Utilitas",
					"Farm KO Otomatis",
					"Detik Antar Ronde",
					"Penuhi Peta Dengan Boneka Tiap Ronde",
					"Hidupkan Lagi Saat Semua Boneka Jatuh",
					"Selesaikan Dan Klaim Tes Harian",
					"Klaim Hadiah Kalender",
					"Klaim Hadiah Waktu Bermain",
					"Pakai Event Harian Gratis",
					"Klaim Hadiah Grup",
					"Kumpulkan Semua Stiker",
					"Kumpulkan Stiker Yang Kurang Sekarang",
					"Event",
					"Mulai Event",
					"Mulai Event Acak",
					"Mulai Semua Event",
					"Hentikan Event Sekarang",
					"Ulangi Event Otomatis",
					"Ulangi Event Ini (Kosong = Semua)",
					"Buka Semua Alat",
					"Alat",
					"Pegang Alat Pilihan",
					"Alat Di Hotbar (Maks 9)",
					"Alat Emas",
					"Pengali Kekuatan Alat",
					"Pengali Kecepatan Tembak",
					"Pengali Jangkauan",
					"Pengali Dorongan",
					"Pengali Ukuran Ledakan",
					"Tanpa Recoil",
					"Tanpa Sebaran",
					"Otomatis Penuh (Tahan Untuk Tembak)",
					"Setiap Pukulan Juga",
					"Pingsankan Semua",
					"Hidupkan Semua",
					"Lempar Semua",
					"Dorong Semua Menjauh",
					"Tarik Semua Ke Saya",
					"Bawa Semua Ke Saya",
					"Ledakkan Semua",
					"Ragdoll Semua",
					"Hapus Semua",
					"Jumlah Boneka",
					"Munculkan Boneka Di Sekitarku",
					"Bekukan Semua Di Tempat",
					"Boneka Mendatangimu",
					"Boneka Saling Bertarung",
					"Boneka Bersenjata",
					"Boneka Bisa Melukaiku",
					"Lepaskan Laba-Laba",
					"Lepaskan Ular",
					"Kekuatan",
					"Pakai Ke Semua Boneka",
					"Bekukan Semua",
					"Setrum Semua",
					"Bakar Semua",
					"Infeksi Semua",
					"Sembuhkan Semua",
					"Perbaiki Semua Tulang",
					"Besarkan Semua",
					"Kecilkan Semua",
					"Ukuran Tepat",
					"Atur Semua Ke Ukuran Tepat",
					"Aura Melakukan",
					"Radius Aura (studs)",
					"Boneka Mengorbit Di Sekitarku",
					"Radius Orbit",
					"Tinggi Orbit",
					"Kecepatan Orbit",
					"Tipe Tubuh (Boneka Baru)",
					"Pakaian",
					"Kulit",
					"Warna Lendir",
					"Mode Klik",
					"Hentikan Waktu",
					"Gerak Lambat",
					"Kamera Bebas",
					"Ambil Sambil Pegang Alat",
					"Gravitasi Kustom",
					"Buka Semua Keuntungan Gamepass",
					"Kendaraan",
					"Kendarai Kendaraan",
					"Keluar",
					"Kecepatan Jalan",
					"Kecepatan",
					"Kekuatan Lompat",
					"Tinggi Pinggul",
					"Tinggi",
					"Lompat Tanpa Batas",
					"Terbang (E Naik, Q Turun)",
					"Noclip",
					"Mode Dewa (Tak Tersentuh)",
					"Anti Ragdoll",
					"Anti Terlempar Dan Perisai Dorongan",
					"Sembuh Otomatis Dan Tanpa Pincang",
					"Langsung Bangun",
					"Platform Langit Aman",
					"Tinggi Platform",
					"Tempat",
					"Teleport Ke Tempat",
					"Muat Ulang Tempat",
					"Ctrl + Klik Untuk Teleport",
					"Teleport Ke Pemain",
					"Peta",
					"Pergi Ke Peta",
					"Kembali Ke Spawn",
					"Interaksi Instan",
					"Aura Pemain",
					"Warna Aura",
					"Terang Penuh",
					"Tanpa Guncangan Kamera",
					"Tanpa Render",
					"Batas FPS",
					"FPS Maksimal",
					"Gabung Ulang",
					"Pindah Server",
					"Gabung Server Terkecil",
					"Anti AFK",
					"Muat Infinite Yield",
					"Hubungkan Ulang Game",
					"Langsung",
					"Salin Link Premium",
					"Sesi",
					"Salin Undangan Discord",
					"Tutup NEOX HUB",
					"Status Profil",
					"Pilih Konfigurasi",
					"Nama Konfigurasi",
					"Simpan Baru / Perbarui",
					"Muat Pilihan",
					"Timpa Pilihan",
					"Ganti Nama Pilihan",
					"Hapus Pilihan",
					"Muat Konfigurasi Pilihan Saat Mulai",
					"Simpan Konfigurasi Otomatis",
					"Ekspor Pengaturan Ke Clipboard",
					"Tempel Pengaturan",
					"Impor Pengaturan Yang Ditempel",
					"Atur Ulang Semua Pengaturan",
					"Bahasa",
					"Tampilan",
					"Menu",
					"Tombol Pintas",
					"Tentang",
					"Tema",
					"Jendela Transparan",
					"Skala Jendela",
					"Tombol Menu",
					"Sembunyikan Notifikasi",
					"Bahasa Saat Ini",
					"Tombol Farm KO",
					"Tombol Ulangi Event",
					"Tombol Aura Boneka",
					"Tombol Orbit Boneka",
					"Tombol Terbang",
					"Tombol Noclip",
					"Tombol Mode Dewa",
					"Konfigurasi Saya",
					"Otomatis",
					"Clipboard",
					"Atur Ulang"
				},
				vi = {
					"Trang Chủ",
					"Cày",
					"Chính",
					"Phần Thưởng",
					"Sự Kiện",
					"Công Cụ",
					"Kho Vũ Khí",
					"Chỉnh Vũ Khí",
					"Hiệu Ứng Khi Đánh",
					"Hình Nộm",
					"Sandbox",
					"Sức Mạnh",
					"Hào Quang",
					"Tủ Đồ",
					"Phòng Thí Nghiệm",
					"Đặc Quyền",
					"Người Chơi",
					"Nhân Vật",
					"Bảo Vệ",
					"Dịch Chuyển",
					"Thế Giới",
					"Hình Ảnh",
					"Hiệu Năng",
					"Máy Chủ",
					"Khác",
					"Cấu Hình",
					"Hub",
					"Cài Đặt",
					"Thành Viên",
					"Tài Khoản",
					"Cộng Đồng",
					"Trạng Thái",
					"Cày KO",
					"Hằng Ngày",
					"Sổ Tay Pha Nguy Hiểm",
					"Lặp Sự Kiện",
					"Hiệu Ứng Khi Đánh",
					"Hành Động Hình Nộm",
					"Tạo",
					"Hành Vi",
					"Kích Thước",
					"Hào Quang Hình Nộm",
					"Bay Quanh Tôi",
					"Ngoại Hình Hình Nộm",
					"Điều Khiển Phòng Thí Nghiệm",
					"Trọng Lực",
					"Đặc Quyền Gamepass Miễn Phí",
					"Phương Tiện",
					"Di Chuyển",
					"Bệ Trên Trời",
					"Địa Điểm",
					"Người Chơi",
					"Bản Đồ",
					"Tiện Ích",
					"Tự Động Cày KO",
					"Số Giây Giữa Các Vòng",
					"Lấp Đầy Bản Đồ Bằng Hình Nộm Mỗi Vòng",
					"Hồi Sinh Khi Tất Cả Hình Nộm Gục",
					"Hoàn Thành Và Nhận Thử Thách Hằng Ngày",
					"Nhận Thưởng Lịch",
					"Nhận Quà Thời Gian Chơi",
					"Dùng Sự Kiện Miễn Phí Hằng Ngày",
					"Nhận Thưởng Nhóm",
					"Thu Thập Tất Cả Nhãn Dán",
					"Thu Thập Nhãn Dán Còn Thiếu Ngay",
					"Sự Kiện",
					"Bắt Đầu Sự Kiện",
					"Bắt Đầu Sự Kiện Ngẫu Nhiên",
					"Bắt Đầu Mọi Sự Kiện",
					"Dừng Sự Kiện Hiện Tại",
					"Tự Động Lặp Sự Kiện",
					"Lặp Các Sự Kiện Này (Trống = Tất Cả)",
					"Mở Khóa Tất Cả Công Cụ",
					"Công Cụ",
					"Cầm Công Cụ Đã Chọn",
					"Công Cụ Trên Thanh (Tối Đa 9)",
					"Công Cụ Vàng",
					"Hệ Số Sức Mạnh Công Cụ",
					"Hệ Số Tốc Độ Bắn",
					"Hệ Số Tầm Xa",
					"Hệ Số Lực Đẩy",
					"Hệ Số Kích Thước Vụ Nổ",
					"Không Giật",
					"Không Tản Đạn",
					"Tự Động Hoàn Toàn (Giữ Để Bắn)",
					"Mỗi Đòn Đánh Cũng",
					"Hạ Gục Tất Cả",
					"Hồi Sinh Tất Cả",
					"Hất Tung Tất Cả",
					"Đẩy Tất Cả Ra Xa",
					"Kéo Tất Cả Về Phía Tôi",
					"Đưa Tất Cả Đến Chỗ Tôi",
					"Cho Nổ Tất Cả",
					"Ragdoll Tất Cả",
					"Xóa Tất Cả",
					"Số Hình Nộm Cần Tạo",
					"Tạo Hình Nộm Quanh Tôi",
					"Đóng Băng Tất Cả Tại Chỗ",
					"Hình Nộm Lao Vào Bạn",
					"Hình Nộm Đánh Nhau",
					"Hình Nộm Có Vũ Khí",
					"Hình Nộm Có Thể Làm Tôi Bị Thương",
					"Thả Con Nhện",
					"Thả Con Rắn",
					"Sức Mạnh",
					"Dùng Lên Tất Cả Hình Nộm",
					"Đóng Băng Tất Cả",
					"Giật Điện Tất Cả",
					"Đốt Tất Cả",
					"Lây Nhiễm Tất Cả",
					"Hồi Máu Tất Cả",
					"Nối Lại Tất Cả Xương",
					"Phóng To Tất Cả",
					"Thu Nhỏ Tất Cả",
					"Kích Thước Chính Xác",
					"Đặt Tất Cả Theo Kích Thước Chính Xác",
					"Hào Quang Sẽ",
					"Bán Kính Hào Quang (studs)",
					"Hình Nộm Bay Quanh Tôi",
					"Bán Kính Quỹ Đạo",
					"Độ Cao Quỹ Đạo",
					"Tốc Độ Quỹ Đạo",
					"Kiểu Cơ Thể (Hình Nộm Mới)",
					"Trang Phục",
					"Màu Da",
					"Màu Chất Nhầy",
					"Chế Độ Nhấp",
					"Dừng Thời Gian",
					"Chuyển Động Chậm",
					"Camera Tự Do",
					"Nắm Khi Cầm Công Cụ",
					"Trọng Lực Tùy Chỉnh",
					"Mở Khóa Tất Cả Đặc Quyền Gamepass",
					"Phương Tiện",
					"Lái Phương Tiện",
					"Ra Khỏi Xe",
					"Tốc Độ Đi",
					"Tốc Độ",
					"Lực Nhảy",
					"Chiều Cao Hông",
					"Chiều Cao",
					"Nhảy Vô Hạn",
					"Bay (E Lên, Q Xuống)",
					"Noclip",
					"Chế Độ Bất Tử (Không Thể Chạm)",
					"Chống Ragdoll",
					"Chống Văng Và Khiên Chống Đẩy",
					"Tự Hồi Máu Và Không Đi Khập Khiễng",
					"Đứng Dậy Ngay",
					"Bệ An Toàn Trên Trời",
					"Độ Cao Của Bệ",
					"Địa Điểm",
					"Dịch Chuyển Đến Địa Điểm",
					"Làm Mới Địa Điểm",
					"Ctrl + Nhấp Để Dịch Chuyển",
					"Dịch Chuyển Đến Người Chơi",
					"Bản Đồ",
					"Đi Đến Bản Đồ",
					"Về Điểm Xuất Phát",
					"Tương Tác Tức Thì",
					"Hào Quang Người Chơi",
					"Màu Hào Quang",
					"Sáng Tối Đa",
					"Không Rung Camera",
					"Tắt Hiển Thị",
					"Giới Hạn FPS",
					"FPS Tối Đa",
					"Vào Lại",
					"Đổi Máy Chủ",
					"Vào Máy Chủ Ít Người Nhất",
					"Chống AFK",
					"Tải Infinite Yield",
					"Kết Nối Lại Game",
					"Trực Tiếp",
					"Sao Chép Link Premium",
					"Phiên",
					"Sao Chép Lời Mời Discord",
					"Tắt NEOX HUB",
					"Trạng Thái Hồ Sơ",
					"Chọn Cấu Hình",
					"Tên Cấu Hình",
					"Lưu Mới / Cập Nhật",
					"Tải Cấu Hình Đã Chọn",
					"Ghi Đè Cấu Hình Đã Chọn",
					"Đổi Tên Cấu Hình Đã Chọn",
					"Xóa Cấu Hình Đã Chọn",
					"Tự Tải Cấu Hình Đã Chọn Khi Mở",
					"Tự Lưu Cấu Hình Hiện Tại",
					"Xuất Cài Đặt Vào Bộ Nhớ Tạm",
					"Dán Cài Đặt",
					"Nhập Cài Đặt Đã Dán",
					"Đặt Lại Tất Cả Cài Đặt",
					"Ngôn Ngữ",
					"Giao Diện",
					"Menu",
					"Phím Tắt",
					"Thông Tin",
					"Chủ Đề",
					"Cửa Sổ Trong Suốt",
					"Tỷ Lệ Cửa Sổ",
					"Phím Mở Menu",
					"Ẩn Thông Báo",
					"Ngôn Ngữ Hiện Tại",
					"Phím Cày KO",
					"Phím Lặp Sự Kiện",
					"Phím Hào Quang Hình Nộm",
					"Phím Hình Nộm Bay Quanh",
					"Phím Bay",
					"Phím Noclip",
					"Phím Chế Độ Bất Tử",
					"Cấu Hình Của Tôi",
					"Tự Động",
					"Bộ Nhớ Tạm",
					"Đặt Lại"
				},
				tl = {
					"Home",
					"Farm",
					"Pangunahin",
					"Gantimpala",
					"Mga Event",
					"Mga Tool",
					"Arsenal",
					"Ayos Ng Armas",
					"Epekto Sa Bawat Tama",
					"Mga Dummy",
					"Sandbox",
					"Mga Kapangyarihan",
					"Aura",
					"Aparador",
					"Lab",
					"Mga Perk",
					"Player",
					"Karakter",
					"Proteksyon",
					"Teleport",
					"Mundo",
					"Biswal",
					"Performance",
					"Server",
					"Iba Pa",
					"Config",
					"Hub",
					"Settings",
					"Membership",
					"Account",
					"Komunidad",
					"Status",
					"KO Farm",
					"Araw-Araw",
					"Stunt Book",
					"Ulit Ng Event",
					"Epekto Sa Bawat Tama",
					"Aksyon Sa Mga Dummy",
					"Mag-Spawn",
					"Ugali",
					"Laki",
					"Aura Ng Dummy",
					"Umikot Sa Akin",
					"Itsura Ng Dummy",
					"Lab Controls",
					"Gravity",
					"Libreng Gamepass Perks",
					"Mga Sasakyan",
					"Galaw",
					"Sky Platform",
					"Mga Lugar",
					"Mga Player",
					"Mga Mapa",
					"Mga Gamit",
					"Auto KO Farm",
					"Segundo Sa Pagitan Ng Round",
					"Punuin Ang Mapa Ng Dummy Bawat Round",
					"Buhayin Kapag Bagsak Lahat Ng Dummy",
					"Tapusin At Kunin Ang Daily Tests",
					"Kunin Ang Gantimpala Sa Kalendaryo",
					"Kunin Ang Regalo Sa Oras Ng Laro",
					"Gamitin Ang Libreng Daily Event",
					"Kunin Ang Gantimpala Ng Grupo",
					"Kolektahin Lahat Ng Sticker",
					"Kolektahin Ang Kulang Na Sticker Ngayon",
					"Event",
					"Simulan Ang Event",
					"Simulan Ang Random Na Event",
					"Simulan Lahat Ng Event",
					"Itigil Ang Kasalukuyang Event",
					"Auto Ulit Ng Event",
					"Ulitin Ang Mga Event Na Ito (Wala = Lahat)",
					"I-Unlock Lahat Ng Tool",
					"Tool",
					"Hawakan Ang Napiling Tool",
					"Mga Tool Sa Hotbar (Hanggang 9)",
					"Gintong Tool",
					"Multiplier Ng Lakas Ng Tool",
					"Multiplier Ng Bilis Ng Putok",
					"Multiplier Ng Abot",
					"Multiplier Ng Tulak",
					"Multiplier Ng Laki Ng Pagsabog",
					"Walang Recoil",
					"Walang Spread",
					"Full Auto (Hawakan Para Pumutok)",
					"Bawat Tama Ay Gagawin Din",
					"I-Knock Out Lahat",
					"Buhayin Lahat",
					"Ilunsad Lahat",
					"Itulak Lahat Palayo",
					"Hilahin Lahat Papunta Sa Akin",
					"Dalhin Lahat Sa Akin",
					"Pasabugin Lahat",
					"Ragdoll Lahat",
					"Burahin Lahat",
					"Ilang Dummy Ang I-Spawn",
					"Mag-Spawn Ng Dummy Sa Paligid Ko",
					"I-Freeze Lahat Sa Pwesto",
					"Lalapitan Ka Ng Mga Dummy",
					"Mag-Aaway Ang Mga Dummy",
					"Armadong Dummy",
					"Kayang Saktan Ako Ng Dummy",
					"Pakawalan Ang Gagamba",
					"Pakawalan Ang Ahas",
					"Kapangyarihan",
					"Gamitin Sa Lahat Ng Dummy",
					"I-Freeze Lahat",
					"Kuryentehin Lahat",
					"Sunugin Lahat",
					"I-Infect Lahat",
					"Pagalingin Lahat",
					"Ayusin Lahat Ng Buto",
					"Palakihin Lahat",
					"Paliitin Lahat",
					"Eksaktong Laki",
					"Gawing Eksaktong Laki Lahat",
					"Gagawin Ng Aura",
					"Radius Ng Aura (studs)",
					"Iikot Ang Mga Dummy Sa Akin",
					"Radius Ng Ikot",
					"Taas Ng Ikot",
					"Bilis Ng Ikot",
					"Uri Ng Katawan (Bagong Dummy)",
					"Damit",
					"Balat",
					"Kulay Ng Goo",
					"Click Mode",
					"Itigil Ang Oras",
					"Slow Motion",
					"Malayang Kamera",
					"Humawak Habang May Tool",
					"Custom Gravity",
					"I-Unlock Lahat Ng Gamepass Perks",
					"Sasakyan",
					"Imaneho Ang Sasakyan",
					"Bumaba",
					"Bilis Ng Lakad",
					"Bilis",
					"Lakas Ng Talon",
					"Taas Ng Balakang",
					"Taas",
					"Walang Hanggang Talon",
					"Lumipad (E Pataas, Q Pababa)",
					"Noclip",
					"God Mode (Hindi Matatamaan)",
					"Anti Ragdoll",
					"Anti Fling At Panangga Sa Tulak",
					"Auto Heal At Walang Pilay",
					"Agad Na Tumayo",
					"Ligtas Na Sky Platform",
					"Taas Ng Platform",
					"Lugar",
					"Mag-Teleport Sa Lugar",
					"I-Refresh Ang Mga Lugar",
					"Ctrl + Click Para Mag-Teleport",
					"Mag-Teleport Sa Player",
					"Mapa",
					"Pumunta Sa Mapa",
					"Bumalik Sa Spawn",
					"Instant Na Interact",
					"Aura Ng Player",
					"Kulay Ng Aura",
					"Full Bright",
					"Walang Yugyog Ng Kamera",
					"Walang Rendering",
					"FPS Cap",
					"Max FPS",
					"Sumali Ulit",
					"Lumipat Ng Server",
					"Sumali Sa Pinakamaliit Na Server",
					"Anti AFK",
					"I-Load Ang Infinite Yield",
					"I-Hook Ulit Ang Laro",
					"Live",
					"Kopyahin Ang Premium Link",
					"Session",
					"Kopyahin Ang Discord Invite",
					"Isara Ang NEOX HUB",
					"Status Ng Profile",
					"Pumili Ng Config",
					"Pangalan Ng Config",
					"I-Save Bilang Bago / I-Update",
					"I-Load Ang Napili",
					"Patungan Ang Napili",
					"Palitan Ang Pangalan Ng Napili",
					"Burahin Ang Napili",
					"Auto Load Ng Napiling Config Sa Simula",
					"Auto Save Ng Kasalukuyang Config",
					"I-Export Ang Settings Sa Clipboard",
					"I-Paste Ang Settings",
					"I-Import Ang Na-Paste Na Settings",
					"I-Reset Lahat Ng Settings",
					"Wika",
					"Itsura",
					"Menu",
					"Keybinds",
					"Tungkol",
					"Tema",
					"See-Through Na Window",
					"Laki Ng Window",
					"Menu Key",
					"Itago Ang Mga Alerto",
					"Kasalukuyang Wika",
					"Key Ng KO Farm",
					"Key Ng Ulit Ng Event",
					"Key Ng Aura Ng Dummy",
					"Key Ng Ikot Ng Dummy",
					"Key Ng Lipad",
					"Key Ng Noclip",
					"Key Ng God Mode",
					"Mga Config Ko",
					"Awtomatiko",
					"Clipboard",
					"I-Reset"
				},
				th = {
					"หน้าแรก",
					"ฟาร์ม",
					"หลัก",
					"รางวัล",
					"อีเวนต์",
					"เครื่องมือ",
					"คลังอาวุธ",
					"ปรับแต่งอาวุธ",
					"เอฟเฟกต์เมื่อโจมตี",
					"หุ่นทดลอง",
					"แซนด์บ็อกซ์",
					"พลัง",
					"ออร่า",
					"ตู้เสื้อผ้า",
					"แล็บ",
					"สิทธิพิเศษ",
					"ผู้เล่น",
					"ตัวละคร",
					"การป้องกัน",
					"วาร์ป",
					"โลก",
					"ภาพ",
					"ประสิทธิภาพ",
					"เซิร์ฟเวอร์",
					"อื่นๆ",
					"การตั้งค่าโปรไฟล์",
					"ฮับ",
					"ตั้งค่า",
					"สมาชิก",
					"บัญชี",
					"ชุมชน",
					"สถานะ",
					"ฟาร์ม KO",
					"รายวัน",
					"สมุดสตันท์",
					"วนอีเวนต์",
					"เอฟเฟกต์เมื่อโจมตี",
					"คำสั่งหุ่น",
					"เสก",
					"พฤติกรรม",
					"ขนาด",
					"ออร่าหุ่น",
					"โคจรรอบตัวฉัน",
					"รูปลักษณ์หุ่น",
					"การควบคุมแล็บ",
					"แรงโน้มถ่วง",
					"สิทธิพิเศษเกมพาสฟรี",
					"ยานพาหนะ",
					"การเคลื่อนที่",
					"แท่นบนฟ้า",
					"สถานที่",
					"ผู้เล่น",
					"แผนที่",
					"เครื่องมือเสริม",
					"ฟาร์ม KO อัตโนมัติ",
					"วินาทีระหว่างรอบ",
					"เติมหุ่นให้เต็มแผนที่ทุกรอบ",
					"ชุบชีวิตเมื่อหุ่นล้มทั้งหมด",
					"ทำและรับรางวัลภารกิจรายวัน",
					"รับรางวัลปฏิทิน",
					"รับของขวัญตามเวลาเล่น",
					"ใช้อีเวนต์ฟรีรายวัน",
					"รับรางวัลกลุ่ม",
					"เก็บสติกเกอร์ทั้งหมด",
					"เก็บสติกเกอร์ที่ขาดตอนนี้",
					"อีเวนต์",
					"เริ่มอีเวนต์",
					"เริ่มอีเวนต์แบบสุ่ม",
					"เริ่มทุกอีเวนต์",
					"หยุดอีเวนต์ปัจจุบัน",
					"วนอีเวนต์อัตโนมัติ",
					"วนอีเวนต์เหล่านี้ (ว่าง = ทั้งหมด)",
					"ปลดล็อกเครื่องมือทั้งหมด",
					"เครื่องมือ",
					"ถือเครื่องมือที่เลือก",
					"เครื่องมือในฮอตบาร์ (สูงสุด 9)",
					"เครื่องมือทองคำ",
					"ตัวคูณพลังเครื่องมือ",
					"ตัวคูณอัตรายิง",
					"ตัวคูณระยะ",
					"ตัวคูณแรงกระแทก",
					"ตัวคูณขนาดระเบิด",
					"ไม่มีแรงถีบ",
					"ไม่มีกระสุนกระจาย",
					"ยิงอัตโนมัติ (กดค้างเพื่อยิง)",
					"ทุกการโจมตีจะ",
					"น็อกทั้งหมด",
					"ชุบชีวิตทั้งหมด",
					"ปล่อยทั้งหมดขึ้นฟ้า",
					"ผลักทั้งหมดออกไป",
					"ดึงทั้งหมดเข้าหาฉัน",
					"พาทั้งหมดมาหาฉัน",
					"ระเบิดทั้งหมด",
					"แร็กดอลล์ทั้งหมด",
					"ลบทั้งหมด",
					"จำนวนหุ่นที่จะเสก",
					"เสกหุ่นรอบตัวฉัน",
					"แช่แข็งทั้งหมดอยู่กับที่",
					"หุ่นเข้ามาหาคุณ",
					"หุ่นต่อสู้กันเอง",
					"หุ่นติดอาวุธ",
					"หุ่นทำร้ายฉันได้",
					"ปล่อยแมงมุม",
					"ปล่อยงู",
					"พลัง",
					"ใช้กับหุ่นทั้งหมด",
					"แช่แข็งทั้งหมด",
					"ช็อตไฟฟ้าทั้งหมด",
					"เผาทั้งหมด",
					"ติดเชื้อทั้งหมด",
					"รักษาทั้งหมด",
					"ต่อกระดูกทั้งหมด",
					"ขยายทั้งหมด",
					"ย่อทั้งหมด",
					"ขนาดที่แน่นอน",
					"ตั้งทั้งหมดเป็นขนาดที่แน่นอน",
					"ออร่าจะ",
					"รัศมีออร่า (studs)",
					"หุ่นโคจรรอบตัวฉัน",
					"รัศมีวงโคจร",
					"ความสูงวงโคจร",
					"ความเร็ววงโคจร",
					"แบบร่างกาย (หุ่นใหม่)",
					"ชุด",
					"สีผิว",
					"สีเมือก",
					"โหมดคลิก",
					"หยุดเวลา",
					"สโลว์โมชัน",
					"กล้องอิสระ",
					"จับขณะถือเครื่องมือ",
					"แรงโน้มถ่วงกำหนดเอง",
					"ปลดล็อกสิทธิพิเศษเกมพาสทั้งหมด",
					"ยานพาหนะ",
					"ขับยานพาหนะ",
					"ลงจากรถ",
					"ความเร็วเดิน",
					"ความเร็ว",
					"พลังกระโดด",
					"ความสูงสะโพก",
					"ความสูง",
					"กระโดดไม่จำกัด",
					"บิน (E ขึ้น, Q ลง)",
					"Noclip",
					"โหมดอมตะ (ไม่มีใครแตะได้)",
					"กันแร็กดอลล์",
					"กันกระเด็นและโล่กันแรงผลัก",
					"ฮีลอัตโนมัติและไม่เดินกะเผลก",
					"ลุกขึ้นทันที",
					"แท่นบนฟ้าที่ปลอดภัย",
					"ความสูงของแท่น",
					"สถานที่",
					"วาร์ปไปสถานที่",
					"รีเฟรชสถานที่",
					"Ctrl + คลิกเพื่อวาร์ป",
					"วาร์ปไปหาผู้เล่น",
					"แผนที่",
					"ไปที่แผนที่",
					"กลับจุดเกิด",
					"โต้ตอบทันที",
					"ออร่าผู้เล่น",
					"สีออร่า",
					"สว่างเต็มที่",
					"ไม่มีกล้องสั่น",
					"ปิดการเรนเดอร์",
					"จำกัด FPS",
					"FPS สูงสุด",
					"เข้าใหม่",
					"ย้ายเซิร์ฟเวอร์",
					"เข้าเซิร์ฟเวอร์ที่คนน้อยที่สุด",
					"กัน AFK",
					"โหลด Infinite Yield",
					"เชื่อมเกมใหม่",
					"สด",
					"คัดลอกลิงก์พรีเมียม",
					"เซสชัน",
					"คัดลอกคำเชิญ Discord",
					"ปิด NEOX HUB",
					"สถานะโปรไฟล์",
					"เลือกโปรไฟล์",
					"ชื่อโปรไฟล์",
					"บันทึกใหม่ / อัปเดต",
					"โหลดที่เลือก",
					"เขียนทับที่เลือก",
					"เปลี่ยนชื่อที่เลือก",
					"ลบที่เลือก",
					"โหลดโปรไฟล์ที่เลือกเมื่อเริ่ม",
					"บันทึกโปรไฟล์ปัจจุบันอัตโนมัติ",
					"ส่งออกการตั้งค่าไปคลิปบอร์ด",
					"วางการตั้งค่า",
					"นำเข้าการตั้งค่าที่วาง",
					"รีเซ็ตการตั้งค่าทั้งหมด",
					"ภาษา",
					"รูปลักษณ์",
					"เมนู",
					"ปุ่มลัด",
					"เกี่ยวกับ",
					"ธีม",
					"หน้าต่างโปร่งใส",
					"ขนาดหน้าต่าง",
					"ปุ่มเมนู",
					"ซ่อนการแจ้งเตือน",
					"ภาษาปัจจุบัน",
					"ปุ่มฟาร์ม KO",
					"ปุ่มวนอีเวนต์",
					"ปุ่มออร่าหุ่น",
					"ปุ่มหุ่นโคจร",
					"ปุ่มบิน",
					"ปุ่ม Noclip",
					"ปุ่มโหมดอมตะ",
					"โปรไฟล์ของฉัน",
					"อัตโนมัติ",
					"คลิปบอร์ด",
					"รีเซ็ต"
				}
			},
			NAMES = {},
			BY_NAME = {},
			BY_CODE = {}
		}

		for _, v in ipairs(lang.LIST) do
			table.insert(lang.NAMES, v[1])
			lang.BY_NAME[v[1]] = v[2]
			lang.BY_CODE[v[2]] = v[1]
		end

		lang.canFiles = typeof(readfile) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function"
		lang.ensureFolder = function()
			pcall(function()
				if not (typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" or isfolder("NeoxHub")) then
					makefolder("NeoxHub")
				end
			end)
		end
		lang.cacheFile = function(p3)
			return "NeoxHub/lang_" .. p3 .. ".json"
		end
		lang.REVERSE = {}
		lang.IS_KEY = {}

		for _, key in ipairs(lang.KEYS) do
			lang.IS_KEY[key] = true
		end

		for _, v in pairs(lang.BUILTIN) do
			for i, v2 in ipairs(v) do
				if lang.KEYS[i] then
					lang.REVERSE[v2] = lang.KEYS[i]
				end
			end
		end

		lang.loadCache = function(p4)
			lang.cache = {}

			if p4 == "en" then
				return
			end

			if lang.canFiles then
				pcall(function()
					local v43 = lang.cacheFile(p4)

					if isfile(v43) then
						local data = HttpService:JSONDecode(readfile(v43))

						if type(data) == "table" then
							lang.cache = data
						end
					end
				end)
			end

			local v45 = lang.BUILTIN[p4]

			if v45 then
				for i, key in ipairs(lang.KEYS) do
					if v45[i] and v45[i] ~= "" then
						lang.cache[key] = v45[i]
					end
				end
			end

			for k, v in pairs(lang.cache) do
				if type(v) == "string" then
					lang.REVERSE[v] = k
				end
			end
		end
		lang.roots = function()
			local t6 = {}

			if lang.root and lang.root.Parent then
				t6[1] = lang.root

				return t6
			end

			local t7 = {}

			pcall(function()
				if typeof(gethui) == "function" then
					t7[#t7 + 1] = gethui()
				end
			end)
			pcall(function()
				t7[#t7 + 1] = game:GetService("CoreGui")
			end)
			pcall(function()
				t7[#t7 + 1] = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			end)

			for _, v in ipairs(t7) do
				pcall(function()
					for _, child in ipairs(v:GetChildren()) do
						if child:IsA("ScreenGui") then
							local v56 = child.Name:find("WindUI") ~= nil

							if not v56 then
								for _, descendant in ipairs(child:GetDescendants()) do
									if (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and (descendant.Text == t1.TITLE or descendant:GetAttribute("NeoxEn") ~= nil) then
										v56 = true

										break
									end
								end
							end

							if v56 then
								t6[#t6 + 1] = child
							end
						end
					end
				end)
			end

			if #t6 == 1 then
				lang.root = t6[1]
			end

			return t6
		end
		lang.relabel = function()
			local n1 = 0

			for _, v in ipairs(lang.roots()) do
				for _, descendant in ipairs(v:GetDescendants()) do
					if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
						pcall(function()
							local Text = descendant.Text

							if type(Text) ~= "string" or Text == "" then
								return
							end

							local attribute = descendant:GetAttribute("NeoxEn")

							if type(attribute) ~= "string" then
								if lang.IS_KEY[Text] then
									attribute = Text
								else
									attribute = lang.REVERSE[Text]
								end
							end

							if type(attribute) ~= "string" then
								return
							end

							local text = lang.code == "en" and attribute or lang.tr(attribute, true)

							descendant:SetAttribute("NeoxEn", attribute)

							if descendant.Text ~= text then
								descendant.Text = text
								n1 += 1
							end
						end)
					end
				end
			end

			return n1
		end
		lang.saveCache = function()
			if lang.code ~= "en" then
				if lang.canFiles then
					lang.ensureFolder()
					pcall(function()
						writefile(lang.cacheFile(lang.code), HttpService:JSONEncode(lang.cache))
					end)

					return
				end
			end
		end
		lang.loadChoice = function()
			if not lang.canFiles then
				return
			end

			pcall(function()
				if isfile("NeoxHub/language.txt") then
					local code = tostring(readfile("NeoxHub/language.txt")):gsub("%s", "")

					if lang.BY_CODE[code] then
						lang.code = code
					end
				end
			end)
			lang.loadCache(lang.code)
		end
		lang.saveChoice = function()
			if not lang.canFiles then
				return
			end

			lang.ensureFolder()
			pcall(function()
				writefile("NeoxHub/language.txt", lang.code)
			end)
		end

		local function v68(p5)
			local ok2, result2 = pcall(function()
				return game:HttpGet(p5)
			end)

			if ok2 and type(result2) == "string" and result2 ~= "" then
				return result2
			end

			local v71 = typeof(request) == "function"

			v71 = v71 and request or typeof(http_request) == "function" and http_request or type(syn) == "table" and type(syn.request) == "function" and syn.request or nil

			if v71 then
				local ok3, result3 = pcall(v71, {
					Url = p5,
					Method = "GET"
				})

				if ok3 and type(result3) == "table" and type(result3.Body) == "string" then
					return result3.Body
				end
			end

			return nil
		end
		local function v74(p6, p7)
			local v75 = v68("https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=" .. p6 .. "&dt=t&q=" .. HttpService:UrlEncode(p7))

			if not v75 then
				return nil
			end

			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(v75)
			end)

			if ok2 then
				if type(result2) == "table" and type(result2[1]) == "table" then
					local t8 = {}

					for _, v in ipairs(result2[1]) do
						if type(v) == "table" and type(v[1]) == "string" then
							t8[#t8 + 1] = v[1]
						end
					end

					local v81 = #t8 > 0 and table.concat(t8) or nil

					return v81
				end
			end

			return nil
		end
		local function v82(p8)
			return p8:find("%d") ~= nil or #p8 > 90
		end

		lang.tr = function(p9, p10)
			local v83 = tostring(p9 or "")

			if lang.code ~= "en" and v83 ~= "" then
				if v83:find("%a") then
					local v84 = lang.cache[v83]

					if type(v84) == "string" and v84 ~= "" then
						return v84
					end

					if p10 or not v82(v83) then
						lang.pending[v83] = true
						lang.schedule()
					end

					return v83
				end
			end

			return v83
		end

		local function v85(p11, p12)
			if type(p11) ~= "table" then
				return false
			end

			if type(p11.SetTitle) == "function" and pcall(p11.SetTitle, p11, p12) then
				return true
			end

			for _, v in ipairs({
				"ToggleFrame",
				"ButtonFrame",
				"SliderFrame",
				"DropdownFrame",
				"InputFrame",
				"ParagraphFrame",
				"Frame"
			}) do
				local value = rawget(p11, v)

				if type(value) == "table" and type(value.SetTitle) == "function" and pcall(value.SetTitle, value, p12) then
					return true
				end
			end

			return false
		end

		lang.bind = function(p13, p14)
			local v89 = tostring(p14 or "")

			if v89 ~= "" then
				if type(p13) == "table" then
					table.insert(lang.live, {
						obj = p13,
						en = v89
					})

					return
				end
			end
		end
		lang.applyLive = function()
			local n2 = 0

			for _, v in ipairs(lang.live) do
				if not v85(v.obj, lang.tr(v.en, true)) then
					n2 += 1
				end
			end

			return n2
		end
		lang.flush = function()
			if lang.flushing then
				lang.queued = true

				return
			end

			lang.flushing = true

			local code = lang.code
			local t9 = {}

			for k in pairs(lang.pending) do
				t9[#t9 + 1] = k
			end

			table.clear(lang.pending)

			local t10 = {}
			local n3 = 0

			local function v98()
				if #t10 == 0 then
					return
				end

				local v99 = table.concat(t10, "\n")
				local v100 = v74(code, v99)
				local t11 = {}

				if v100 then
					for match in (v100 .. "\n"):gmatch("(.-)\n") do
						t11[#t11 + 1] = match
					end
				end

				if #t11 == #t10 then
					for i, v in ipairs(t10) do
						local v105 = t11[i]:gsub("^%s+", ""):gsub("%s+$", "")

						if v105 ~= "" then
							lang.cache[v] = v105
						end
					end
				else
					for _, v in ipairs(t10) do
						local v108 = v74(code, v)

						if v108 and v108 ~= "" then
							lang.cache[v] = v108
						end

						task.wait(0.05)
					end
				end

				t10 = {}
				n3 = 0
				task.wait(0.15)
			end

			for _, v in ipairs(t9) do
				if code ~= lang.code then
					break
				end

				if not lang.cache[v] then
					local v111 = #HttpService:UrlEncode(v) + 6

					if n3 + v111 > 1500 then
						v98()
					end

					t10[#t10 + 1] = v
					n3 += v111
				end
			end

			if code == lang.code then
				v98()
			end

			lang.flushing = false

			if code == lang.code then
				lang.saveCache()
				lang.applyLive()
				pcall(lang.relabel)
			end

			if lang.queued then
				lang.queued = false
				lang.flush()
			end
		end
		lang.schedule = function()
			if lang.scheduled then
				return
			end

			lang.scheduled = true
			task.delay(0.6, function()
				lang.scheduled = false
				lang.flush()
			end)
		end
		lang.set = function(p15)
			if not lang.BY_CODE[p15] then
				return
			end

			lang.code = p15
			lang.saveChoice()
			lang.loadCache(p15)

			if p15 ~= "en" then
				for _, v in ipairs(lang.live) do
					if not lang.cache[v.en] then
						lang.pending[v.en] = true
					end
				end
			end

			local v114 = lang.applyLive()

			pcall(lang.relabel)

			if p15 ~= "en" and next(lang.pending) then
				task.spawn(lang.flush)
			end

			return v114
		end
		lang.loadChoice()
		t1.Lang = lang

		local function title(p16)
			local v116 = tostring(p16 or "")

			return lang.tr(t4[v116] or v116, true)
		end

		t1.title = title

		local t12 = {}

		for k, v in pairs({
			Home = {
				{
					"Membership",
					"crown",
					true
				},
				{
					"Account",
					"user",
					true
				},
				{
					"Community",
					"users",
					true
				}
			},
			Farm = {
				{
					"Status",
					"activity",
					true
				},
				{
					"KO Farm",
					"skull",
					true
				}
			},
			Rewards = {
				{
					"Daily",
					"calendar-check",
					true
				},
				{
					"Stunt Book",
					"book-open",
					true
				}
			},
			Events = {
				{
					"Events",
					"cloud-lightning",
					true
				},
				{
					"Event Loop",
					"repeat",
					true
				}
			},
			Tools = { {
				"Arsenal",
				"swords",
				true
			} },
			["Tool Mods"] = { {
				"Tool Mods",
				"sliders-horizontal",
				true
			} },
			["Hit Effects"] = { {
				"On Hit Effects",
				"sparkles",
				true
			} },
			Dummies = {
				{
					"Dummy Actions",
					"zap",
					true
				},
				{
					"Spawn",
					"user-plus",
					true
				},
				{
					"Behaviour",
					"brain",
					true
				}
			},
			Powers = {
				{
					"Powers",
					"wand-sparkles",
					true
				},
				{
					"Size",
					"scaling",
					true
				}
			},
			Aura = {
				{
					"Dummy Aura",
					"radar",
					true
				},
				{
					"Orbit Me",
					"orbit",
					true
				}
			},
			Wardrobe = { {
				"Dummy Looks",
				"shirt",
				true
			} },
			Lab = {
				{
					"Lab Controls",
					"flask-conical",
					true
				},
				{
					"Gravity",
					"arrow-down-to-line",
					true
				}
			},
			Perks = {
				{
					"Free Pass Perks",
					"ticket",
					true
				},
				{
					"Vehicles",
					"car",
					true
				}
			},
			Player = { {
				"Movement",
				"footprints",
				true
			} },
			Protection = {
				{
					"Protection",
					"shield",
					true
				},
				{
					"Sky Platform",
					"cloud",
					true
				}
			},
			Teleport = {
				{
					"Places",
					"map-pin",
					true
				},
				{
					"Players",
					"users",
					true
				}
			},
			World = { {
				"Maps",
				"map",
				true
			} },
			Visuals = { {
				"Visuals",
				"eye",
				true
			} },
			Performance = { {
				"Performance",
				"gauge",
				true
			} },
			Server = { {
				"Server",
				"server",
				true
			} },
			Misc = { {
				"Utility",
				"wrench",
				true
			} }
		}) do
			for i, v2 in ipairs(v) do
				t12[k .. "/" .. v2[1]] = {
					order = i * 10,
					icon = v2[2],
					opened = v2[3] == true
				}
			end
		end

		local t13 = {}

		t13.__index = t13
		t1.boxes = {}
		t1.extraOrder = 500

		local function v123(p17)
			if p17.obj then
				return p17.obj
			end

			local Misc = t1.tabs[p17.tabName] or t1.tabs.Misc
			local v125 = t12[p17.tabName .. "/" .. p17.header]

			if not v125 then
				t1.extraOrder += 10
				v125 = {
					order = t1.extraOrder,
					opened = false
				}
			end

			local function v126(p18)
				local ok2, result2 = pcall(function()
					return Misc:Section({
						Title = lang.tr(p17.header, true),
						Icon = p18,
						Box = true,
						BoxBorder = true,
						Opened = v125.opened,
						TextSize = 17
					})
				end)

				if ok2 then
					if type(result2) == "table" and type(result2.Toggle) == "function" then
						return result2
					end
				end

				return nil
			end

			local icon = v125.icon and v126(v125.icon)

			icon = icon or v126(nil)

			if icon then
				pcall(function()
					icon.ElementFrame.LayoutOrder = v125.order
				end)
				lang.bind(icon, p17.header)
				p17.obj = icon
			else
				pcall(function()
					Misc:Section({
						Title = lang.tr(p17.header, true)
					})
				end)
				p17.obj = Misc
			end

			return p17.obj
		end

		for _, v in ipairs({
			"Toggle",
			"Slider",
			"Dropdown",
			"Input",
			"Button",
			"Paragraph",
			"Colorpicker",
			"Keybind",
			"Divider",
			"Space",
			"Code"
		}) do
			t13[v] = function(p19, p20)
				local v132 = v123(p19)[v](v123(p19), p20)

				if v == "Button" then
					pcall(function()
						local ButtonIcon = v132.UIElements and v132.UIElements.ButtonIcon

						if ButtonIcon then
							ButtonIcon.Visible = false
						end
					end)
				end

				return v132
			end
		end

		t1.section = function(p21, p22)
			if not t1.tabs[p21] then
				p21 = "Misc"
			end

			local v134 = p21 .. "/" .. p22
			local obj = t1.boxes[v134]

			if not obj then
				obj = setmetatable({
					tabName = p21,
					header = p22
				}, t13)
				t1.boxes[v134] = obj
			end

			return obj
		end

		local u136

		t1.tabs = {}
		t1.order = {}

		local t14 = {
			Options = {},
			Toggles = {},
			NX = t1
		}

		local function notify(p23, p24, p25, p26)
			if not t1.alive then
				return
			end

			local v139 = tostring(p24 or "")

			if v139 == "" or not t1.alerts and not p26 then
				return
			end

			pcall(function()
				v22:Notify({
					Title = lang.tr(p23 or "NEOX HUB"),
					Content = lang.tr(v139),
					Duration = tonumber(p25) or 4,
					Icon = "bell"
				})
			end)
		end

		t1.notify = notify
		t14.Notify = function(p27, p28, p29, p30)
			notify("NEOX HUB", p29, p30)
		end
		t14.T = function(p31, p32)
			return p32
		end

		local function v140(p33)
			local t15 = {}

			if type(p33) == "table" then
				for k, v in pairs(p33) do
					if type(k) == "number" then
						t15[tostring(v)] = true
					elseif v == true then
						t15[tostring(k)] = true
					end
				end
			end

			return t15
		end
		local function v144(p34, p35)
			local t16 = {}
			local v146 = p35 or {}

			for _, v in ipairs(v146) do
				if p34[v] then
					t16[#t16 + 1] = v
				end
			end

			for k, v in pairs(p34) do
				if v then
					if not table.find(t16, k) then
						t16[#t16 + 1] = k
					end
				end
			end

			return t16
		end
		local function v151(p36, p37)
			p36.Value = p37

			if p36.building or not p36.Callback then
				return
			end

			local ok2, result2 = pcall(p36.Callback, p37)

			if not ok2 then
				warn("[NEOX HUB] " .. tostring(p36.Idx) .. ": " .. tostring(result2))
			end
		end
		local function v154(p38, p39)
			if p38.Blocked and p39 == true then
				return false
			end

			for _, guard in ipairs(p38.Guards) do
				local ok2, result2 = pcall(guard, p39)

				if ok2 and result2 == false then
					return false
				end
			end

			return true
		end

		local t17 = {}

		t17.__index = t17
		t17.SetValue = function(p40, p41)
			local Type = p40.Type

			if Type == "Toggle" then
				local v161 = p41 == true

				if not v154(p40, v161) then
					v161 = false
				end

				p40.building = true
				pcall(function()
					p40.element:Set(v161)
				end)
				p40.building = false

				if not (p40.Value == v161 and p40.Initialized) then
					p40.Initialized = true
					v151(p40, v161)
				end
			elseif Type == "Slider" then
				local v162 = math.clamp(tonumber(p41) or p40.Default, p40.Min, p40.Max)

				p40.building = true
				pcall(function()
					p40.element:Set(v162)
				end)
				p40.building = false
				v151(p40, v162)
			elseif Type ~= "Dropdown" then
				local v163 = tostring(p41 or "")

				p40.building = true
				pcall(function()
					p40.element:Set(v163)
				end)
				p40.building = false
				v151(p40, v163)
			elseif p40.Multi then
				local v164 = v140(p41)

				p40.building = true
				pcall(function()
					p40.element:Select(v144(v164, p40.Values))
				end)
				p40.building = false
				v151(p40, v164)
			else
				if type(p41) == "number" then
					p41 = p40.Values[p41]
				end

				if p41 == nil then
					return
				end

				p40.building = true
				pcall(function()
					p40.element:Select(p41)
				end)
				p40.building = false
				v151(p40, p41)
			end
		end
		t17.SetValues = function(p42, p43)
			p42.Values = type(p43) == "table" and p43 or {}
			p42.building = true
			pcall(function()
				p42.element:Refresh(p42.Values)
			end)

			if p42.Multi then
				pcall(function()
					local element = p42.element
					local v166 = element
					local Select = element.Select

					Select(v166, v144(p42.Value or {}, p42.Values))
				end)
			elseif p42.Value == nil or not table.find(p42.Values, p42.Value) then
				p42.Value = nil
			else
				pcall(function()
					p42.element:Select(p42.Value)
				end)
			end

			p42.building = false
		end
		t17.Refresh = t17.SetValues
		t17.AddGuard = function(p44, p45)
			table.insert(p44.Guards, p45)

			return p44
		end
		t17.OnChanged = function(p46, p47)
			local Callback = p46.Callback

			p46.Callback = function(p48)
				if Callback then
					Callback(p48)
				end

				p47(p48)
			end

			return p46
		end
		t17.AddKeyPicker = function(p49, p50, p51)
			if p49.Type ~= "Toggle" or p49.picker then
				return p49
			end

			local Default = type(p51) == "table" and p51.Default or nil

			p49.picker = {
				text = (p49.titleEn or p49.title) .. " Key",
				default = Default,
				toggle = p49,
				key = tostring(p50 or p49.Idx .. "Key")
			}
			t1.pickers[#t1.pickers + 1] = p49.picker

			return p49
		end
		t17.Hide = function(p52)
			p52.Blocked = true

			if p52.Value == true then
				p52.building = true
				pcall(function()
					p52.element:Set(false)
				end)
				p52.building = false
				v151(p52, false)
			end

			if not pcall(function()
				p52.element:Destroy()
			end) then
				pcall(function()
					p52.element:Lock()
				end)
			end

			local box = p52.box

			if box then
				box.count = (box.count or 1) - 1

				if box.count <= 0 and box.obj and box.obj ~= t1.tabs[box.tabName] then
					pcall(function()
						box.obj:Destroy()
					end)
				end
			end

			if t1.Registry[p52.Idx] then
				t1.Registry[p52.Idx] = nil

				local v171 = table.find(t1.order, p52.Idx)

				if v171 then
					table.remove(t1.order, v171)
				end
			end

			if p52.picker then
				local v172 = table.find(t1.pickers, p52.picker)

				if v172 then
					table.remove(t1.pickers, v172)
				end

				p52.picker = nil
			end
		end

		local function v173(p53, p54, p55, p56, p57)
			local idx = tostring(p55)

			p53.Idx = idx
			p53.Type = p54
			p53.Default = p56
			p53.Guards = {}

			if t1.Registry[idx] then
				local n4 = 2

				while t1.Registry[idx .. "#" .. n4] do
					n4 += 1
				end

				idx ..= "#" .. n4
			end

			t1.Registry[idx] = {
				key = idx,
				kind = p54,
				obj = p53,
				default = p56,
				nosave = p57 == true,
				order = #t1.order + 1
			}
			t1.order[#t1.order + 1] = idx
			t14.Options[p53.Idx] = p53

			if p54 == "Toggle" then
				t14.Toggles[p53.Idx] = p53
			end

			return p53
		end

		local t18 = {}

		t18.__index = t18
		t18.AddToggle = function(p58, p59, p60)
			local v177 = p60 or {}
			local t19 = {
				Value = false,
				Callback = v177.Callback,
				building = true,
				title = title(v177.Text)
			}
			local Text = v177.Text

			t19.titleEn = tostring(Text or "")
			t19.Initialized = true

			local obj = setmetatable(t19, t17)

			v173(obj, "Toggle", p59, false, v177.NoSave)
			obj.element = p58.tab:Toggle({
				Title = obj.title,
				Value = false,
				Callback = function(p61)
					local value = p61 == true

					if obj.building then
						obj.Value = value

						return
					end

					if not value or v154(obj, true) then
						v151(obj, value)

						return
					end

					obj.building = true
					pcall(function()
						obj.element:Set(false)
					end)
					obj.building = false
					obj.Value = false
				end
			})
			obj.building = false
			obj.box = p58.tab
			lang.bind(obj.element, v177.Text)
			p58.tab.count = (p58.tab.count or 0) + 1

			if t5[obj.Idx] then
				obj:AddKeyPicker(obj.Idx .. "Key")
			end

			return obj
		end
		t18.AddCheckbox = t18.AddToggle
		t18.AddSlider = function(p62, p63, p64)
			local v182 = p64 or {}
			local v183 = tonumber(v182.Min) or 0
			local v184 = tonumber(v182.Max) or 100
			local v185 = math.clamp(tonumber(v182.Default) or v183, v183, v184)
			local v186 = tonumber(v182.Rounding) or 0
			local v187 = v186 > 0 and 10 ^ (-v186) or 1
			local obj = setmetatable({
				Value = v185,
				Min = v183,
				Max = v184,
				Callback = v182.Callback,
				building = true,
				title = title(v182.Text)
			}, t17)

			v173(obj, "Slider", p63, v185, v182.NoSave)
			obj.element = p62.tab:Slider({
				Title = obj.title,
				Step = v187,
				Value = {
					Min = v183,
					Max = v184,
					Default = v185
				},
				Callback = function(p65)
					local v189 = tonumber(p65) or v185
					local v190

					if v186 > 0 then
						local v191 = 10 ^ v186

						v190 = math.floor(v189 * v191 + 0.5) / v191
					else
						v190 = math.floor(v189 + 0.5)
					end

					v151(obj, v190)
				end
			})
			obj.building = false
			obj.box = p62.tab
			lang.bind(obj.element, v182.Text)
			p62.tab.count = (p62.tab.count or 0) + 1

			return obj
		end
		t18.AddDropdown = function(p66, p67, p68)
			local v192 = p68 or {}
			local Values = type(v192.Values) == "table" and v192.Values or {}
			local v194 = v192.Multi == true
			local v195 = v194 and {} or nil
			local obj = setmetatable({
				Value = v195,
				Values = Values,
				Multi = v194,
				Callback = v192.Callback,
				building = true,
				title = title(v192.Text)
			}, t17)

			v173(obj, "Dropdown", p67, v194 and v144(v195, Values) or v195, v192.NoSave)
			obj.element = p66.tab:Dropdown({
				Title = obj.title,
				Values = Values,
				Value = v194 and v144(v195, Values) or v195,
				Multi = v194,
				AllowNone = v194 or nil,
				SearchBarEnabled = v192.Searchable == true or #Values > 10 or nil,
				Callback = function(p69)
					if v194 then
						v151(obj, v140(p69))
					else
						if type(p69) == "table" then
							p69 = p69.Title or p69[1]
						end

						v151(obj, p69)
					end
				end
			})
			obj.building = false
			obj.box = p66.tab
			lang.bind(obj.element, v192.Text)
			p66.tab.count = (p66.tab.count or 0) + 1

			return obj
		end
		t18.AddInput = function(p70, p71, p72)
			local v197 = p72
			local v198 = v197 or {}
			local v199 = tostring(v198.Default or "")
			local obj = setmetatable({
				Value = v199,
				Callback = v198.Callback,
				building = true,
				title = title(v198.Text)
			}, t17)

			v173(obj, "Input", p71, v199, v198.NoSave)
			obj.element = p70.tab:Input({
				Title = obj.title,
				Value = v199,
				Placeholder = v198.Placeholder or v198.Numeric and "Number" or "",
				Callback = function(p73)
					local v201 = tostring(p73 or "")

					if v198.Numeric and v201 ~= "" and not tonumber(v201) then
						return
					end

					v151(obj, v201)
				end
			})
			obj.building = false
			obj.box = p70.tab
			lang.bind(obj.element, v198.Text)
			p70.tab.count = (p70.tab.count or 0) + 1

			return obj
		end

		local function v202(p74, p75)
			local v203 = p75 or {}

			p74.tab.count = (p74.tab.count or 0) + 1

			local v204 = title(v203.Text)
			local Func = v203.Func or v203.Callback

			pcall(function()
				lang.bind(p74.tab:Button({
					Title = v204,
					Callback = function()
						if type(Func) ~= "function" then
							return
						end

						local ok2, result2 = pcall(Func)

						if not ok2 then
							warn("[NEOX HUB] " .. v204 .. ": " .. tostring(result2))
						end
					end
				}), v203.Text)
			end)

			return setmetatable({}, {
				__index = {
					AddButton = function(p76, p77)
						return v202(p74, p77)
					end
				}
			})
		end

		t18.AddButton = function(p78, p79)
			return v202(p78, p79)
		end
		t18.AddParagraph = function(p80, p81)
			local v208 = p81 or {}
			local u209
			local desc = tostring(v208.Content or v208.Desc or "")

			p80.tab.count = (p80.tab.count or 0) + 1
			pcall(function()
				local tab = p80.tab
				local v212 = tab
				local Paragraph = tab.Paragraph
				local tr = lang.tr
				local Title = v208.Title
				local t20 = {
					Title = tr(Title or "", true),
					Desc = desc
				}

				u209 = Paragraph(v212, t20)
			end)
			lang.bind(u209, v208.Title)

			local function v217(p82)
				local v218 = tostring(p82)

				if u209 then
					if v218 ~= desc then
						desc = v218
						pcall(function()
							u209:SetDesc(v218)
						end)

						return
					end
				end
			end

			return {
				SetText = function(p83, p84)
					v217(p84)
				end,
				SetDesc = function(p85, p86)
					v217(p86)
				end,
				SetTitle = function(p87, p88)
					if u209 then
						pcall(function()
							u209:SetTitle(tostring(p88))
						end)
					end
				end
			}
		end
		t18.AddLabel = function(p89, p90)
			return p89:AddParagraph({
				Title = tostring(p90 or "")
			})
		end
		t18.AddDivider = function()
		end

		local function v219(p91)
			local v220 = t3[tostring(p91)]

			if v220 then
				return v220[1], v220[2]
			end

			return "Misc", title(p91)
		end

		t1.card = function(p92, p93)
			return setmetatable({
				tab = t1.section(p92, p93)
			}, t18)
		end

		local t21 = {}

		t21.__index = t21
		t21.AddLeftGroupbox = function(p94, p95)
			local v222, v223 = v219(p95)

			return t1.card(v222, v223)
		end
		t21.AddRightGroupbox = t21.AddLeftGroupbox

		local t22 = {}

		t22.__index = t22
		t22.AddTabSection = function()
		end
		t22.AddTab = function()
			return setmetatable({}, t21)
		end
		t22.AddSettingsTab = function()
			return setmetatable({}, t21)
		end

		local compat = {
			Restores = {},
			Api = {
				HookMetamethod = hookmetamethod,
				GetNamecallMethod = getnamecallmethod,
				GetConnections = getconnections or get_signal_cons,
				NewCClosure = newcclosure
			}
		}
		local t23 = {
			Namecall = function()
				local Api = compat.Api

				if not Api.HookMetamethod or not Api.GetNamecallMethod then
					return false
				end

				local proxy = newproxy(true)

				getmetatable(proxy).__index = function()
					return "plain"
				end

				local v229 = Api.HookMetamethod(proxy, "__index", function()
					return "hooked"
				end)
				local v230 = type(v229) == "function" and proxy.probe == "hooked" and v229(proxy, "probe") == "plain"

				return v230
			end,
			Connections = function()
				if not compat.Api.GetConnections then
					return false
				end

				local BindableEvent = Instance.new("BindableEvent")
				local n5 = 0

				local function v233()
					n5 += 1
				end

				local connection = BindableEvent.Event:Connect(v233)

				for _, v in ipairs(compat.Api.GetConnections(BindableEvent.Event)) do
					if v.Function == v233 then
						pcall(v.Fire, v)
					end
				end

				connection:Disconnect()
				BindableEvent:Destroy()

				return n5 == 1
			end
		}

		compat.Caps = setmetatable({}, {
			__index = function(p96, p97)
				local v237 = t23[p97]

				if not v237 then
					return nil
				end

				local thread = coroutine.create(v237)
				local v239, v240 = coroutine.resume(thread)
				local v241 = v239 and coroutine.status(thread) == "dead" and v240 == true

				if coroutine.status(thread) == "suspended" then
					pcall(coroutine.close, thread)
				end

				rawset(p96, p97, v241)

				return v241
			end
		})
		compat.Has = function(p98)
			local v242 = type(p98) == "table" and p98 or { p98 }

			for _, v in ipairs(v242) do
				if not compat.Caps[v] then
					return false, v
				end
			end

			return true
		end
		compat.HookMeta = function(p99, p100, p101)
			if not compat.Caps.Namecall then
				return nil
			end

			local u245 = p101

			pcall(function()
				local v246 = compat.Api.NewCClosure(p101)

				if type(v246) == "function" then
					u245 = v246
				end
			end)

			local ok2, result2 = pcall(compat.Api.HookMetamethod, p99, p100, u245)

			if not ok2 or type(result2) ~= "function" then
				return nil
			end

			local function v249()
				compat.Api.HookMetamethod(p99, p100, result2)
			end

			table.insert(compat.Restores, v249)

			local function v250()
				local v251 = table.find(compat.Restores, v249)

				if not v251 then
					return
				end

				table.remove(compat.Restores, v251)
				pcall(v249)
			end

			return result2, v250
		end
		compat.RestoreAll = function()
			for i = #compat.Restores, 1, -1 do
				pcall(compat.Restores[i])
			end

			table.clear(compat.Restores)
		end

		local function v253(p102)
			if type(p102) == "string" then
				return t14.Options[p102]
			end

			return p102
		end

		compat.NeedCap = function(p103, p104)
			local v254 = v253(p103)

			if type(v254) == "table" and v254.Hide and not compat.Has(p104) then
				v254:Hide()
			end
		end
		compat.Block = function(p105)
			local v255 = v253(p105)

			if type(v255) == "table" then
				if v255.Hide then
					v255:Hide()
				end
			end
		end
		t14.Compat = compat
		table.insert(t1.unloadHooks, compat.RestoreAll)

		local function every(p106, p107, p108)
			task.spawn(function()
				while t1.alive do
					pcall(p108)
					task.wait(p107)
				end
			end)
		end

		t14.Every = every
		t14.OnUnload = function(p109, p110)
			table.insert(t1.unloadHooks, 1, p110)
		end
		t14.Unload = function()
			t1.unload()
		end
		t14.LoadAutoloadConfig = function()
		end

		local function connect(p111, p112)
			local connection = p111:Connect(p112)

			t1.connections[#t1.connections + 1] = connection

			return connection
		end

		t1.connect = connect
		t14.CreateWindow = function(p113, p114)
			pcall(function()
				if type(getthreadidentity) == "function" and type(setthreadidentity) == "function" and getthreadidentity() < 3 then
					setthreadidentity(8)
				end
			end)
			u136 = v22:CreateWindow({
				Title = t1.TITLE,
				Icon = t1.LOGO,
				Folder = "NEOX HUB",
				Size = UDim2.fromOffset(620, 460),
				Theme = "NEOX",
				SideBarWidth = 190,
				HideSearchBar = false,
				KeySystem = false,
				OpenButton = {
					Title = "NEOX HUB",
					CornerRadius = UDim.new(1, 0),
					StrokeThickness = 2,
					Enabled = true,
					Draggable = true,
					OnlyMobile = true,
					Color = ColorSequence.new(Color3.fromHex("#7c3aed"), Color3.fromHex("#c4b5fd"))
				}
			})
			t1.Window = u136
			pcall(function()
				u136:SetToggleKey(Enum.KeyCode.Q)
			end)
			pcall(function()
				v22:SetNotificationLower(true)
			end)

			local t24 = {}

			for _, v in ipairs(t2) do
				local v262 = v[3]
				local v263 = u136

				if v262 then
					if t24[v262] == nil then
						local ok2, result2 = pcall(function()
							return u136:Section({
								Title = lang.tr(v262, true),
								Opened = true
							})
						end)

						t24[v262] = ok2 and type(result2) == "table" and type(result2.Tab) == "function" and result2 or false

						if t24[v262] then
							lang.bind(t24[v262], v262)
						end
					end

					v263 = t24[v262] or u136
				end

				local v266 = lang.tr(v[1], true)
				local ok2, result2 = pcall(function()
					return v263:Tab({
						Title = v266,
						Icon = v[2]
					})
				end)

				if not ok2 or type(result2) ~= "table" then
					ok2, result2 = pcall(function()
						return v263:Tab({
							Title = v266
						})
					end)
				end

				if not ok2 or type(result2) ~= "table" then
					result2 = u136:Tab({
						Title = v266
					})
				end

				lang.bind(result2, v[1])
				t1.tabs[v[1]] = result2
			end

			pcall(function()
				u136:OnDestroy(function()
					t1.windowGone = true

					if t1.unload then
						t1.unload()
					end
				end)
			end)
			t14.Window = setmetatable({}, t22)

			if type(p114) == "table" and type(p114.OnUnlocked) == "function" then
				local u269 = false

				task.spawn(function()
					local ok2, result2 = pcall(p114.OnUnlocked)

					if not ok2 then
						warn("[NEOX HUB] " .. tostring(result2))
					end

					u269 = true
				end)

				local v272 = os.clock() + 3

				while not u269 and os.clock() < v272 do
					task.wait()
				end
			end

			t14:Finish()

			if lang.code ~= "en" then
				task.spawn(function()
					for i = 1, 4 do
						task.wait(1.5)
						pcall(lang.relabel)
					end
				end)
			end

			return t14.Window
		end

		local t25 = {
			"None",
			"E",
			"R",
			"T",
			"Y",
			"U",
			"F",
			"G",
			"H",
			"J",
			"K",
			"L",
			"Z",
			"X",
			"C",
			"V",
			"B",
			"N",
			"M",
			"P",
			"CapsLock",
			"LeftAlt",
			"RightAlt",
			"LeftControl",
			"RightControl",
			"F1",
			"F2",
			"F3",
			"F4",
			"F5",
			"F6",
			"F7",
			"F8",
			"F9",
			"F10"
		}

		t14.Finish = function()
			local function v275(p115, p116)
				notify(p115, p116, 3, true)
			end

			local t26 = {
				start = os.clock(),
				fps = 0,
				frames = 0,
				fpsAt = 0,
				cache = {},
				PREMIUM_URL = "www.neoxsoftworks.eu/getneox",
				DISCORD = "https://neoxsoftworks.eu/discord",
				genv = function(p117)
					local ok2, result2 = pcall(function()
						return _G_[p117]
					end)
					local v279 = ok2 and result2 or nil

					return v279
				end,
				dur = function(p118)
					local v280 = math.max(0, math.floor(p118))

					if v280 < 60 then
						return v280 .. "s"
					end

					if v280 < 3600 then
						return string.format("%dm %ds", v280 // 60, v280 % 60)
					end

					if v280 < 86400 then
						return string.format("%dh %dm", v280 // 3600, v280 % 3600 // 60)
					end

					return string.format("%dd %dh", v280 // 86400, v280 % 86400 // 3600)
				end
			}

			t26.isPremium = function()
				local neoxKeyType = t26.genv("NEOX_KEY_TYPE")

				return neoxKeyType == "lifetime" or neoxKeyType == "1month"
			end
			t26.keyType = function()
				local neoxKeyType = t26.genv("NEOX_KEY_TYPE")

				if neoxKeyType == "lifetime" then
					return "Lifetime"
				end

				if neoxKeyType == "1month" then
					return "Monthly"
				end

				if neoxKeyType == "default" then
					return "Standard 10H"
				end

				return "Unknown"
			end
			t26.timeLeft = function()
				if t26.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t26.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) ~= "number" then
					return "Unknown"
				end

				local v284 = math.floor(neoxKeyExpiry - os.time())

				if v284 <= 0 then
					return "Expired"
				end

				return t26.dur(v284)
			end
			t26.expiresOn = function()
				if t26.genv("NEOX_KEY_IS_LIFETIME") then
					return "Never"
				end

				local neoxKeyExpiry = t26.genv("NEOX_KEY_EXPIRY")

				if type(neoxKeyExpiry) == "number" then
					return os.date("%Y-%m-%d %H:%M", neoxKeyExpiry)
				end

				return "Unknown"
			end
			t26.field = function(p119, p120, p121)
				return string.format("<font color=\"rgb(%d,%d,%d)\">%s:</font> %s", math.floor(p121.R * 255), math.floor(p121.G * 255), math.floor(p121.B * 255), p119, tostring(p120))
			end
			t26.copy = function(p122, p123, p124)
				local setclipboard_ = setclipboard or toclipboard

				if type(setclipboard_) == "function" and pcall(setclipboard_, p122) then
					v275("Copied", p123)
				else
					v275("NEOX HUB", p124 or p122)
				end
			end
			t26.put = function(p125, p126, p127)
				if p125 then
					if t26.cache[p126] ~= p127 then
						t26.cache[p126] = p127
						pcall(function()
							p125:SetDesc(p127)
						end)
					end
				end
			end
			t26.executor = "Unknown"
			pcall(function()
				if type(identifyexecutor) == "function" then
					local v287, v288 = identifyexecutor()

					if type(v287) == "string" and v287 ~= "" then
						t26.executor = type(v288) == "string" and v288 ~= "" and v287 .. " " .. v288 or v287
					end
				end
			end)

			local Home = t1.section("Home", "Membership")

			if t26.isPremium() then
				Home:Paragraph({
					Title = "NEOX HUB | PREMIUM ACTIVE",
					Desc = "Thank you for supporting NEOX HUB!\nNo ads, no key resets. Enjoy the match.",
					Image = t1.LOGO,
					ImageSize = 60
				})
			else
				Home:Paragraph({
					Title = "NEOX HUB | GO PREMIUM",
					Desc = "You are on the free 10 hour key.\n\n" .. "With Premium you get:\n" .. "  - No ads, no new key every 10 hours\n" .. "  - Play all night without your key running out\n" .. "  - Monthly or Lifetime (never expires)\n" .. "  - You support new features and fixes\n\n" .. "Get it at: " .. t26.PREMIUM_URL,
					Image = t1.LOGO,
					ImageSize = 60
				})
				Home:Button({
					Title = lang.tr("Copy Premium Link", true),
					Callback = function()
						t26.copy("https://" .. t26.PREMIUM_URL, "Premium link copied! Paste it in your browser.", "Go to " .. t26.PREMIUM_URL)
					end
				})
			end

			local Home2 = t1.section("Home", "Account")

			connect(RunService.Heartbeat, function()
				t26.frames += 1

				local now = os.clock()

				if now - t26.fpsAt >= 1 then
					t26.fps = t26.frames
					t26.frames = 0
					t26.fpsAt = now
				end
			end)
			t26.sessionDesc = function()
				local field = t26.field
				local color3 = Color3.fromRGB(100, 230, 160)
				local color32 = Color3.fromRGB(120, 180, 255)
				local color33 = Color3.fromRGB(160, 165, 180)
				local color34 = Color3.fromRGB(255, 175, 90)
				local v297 = tostring(game.JobId)

				if #v297 > 18 then
					v297 = string.sub(v297, 1, 18) .. "..."
				end

				local neoxKeyUsageCount = t26.genv("NEOX_KEY_USAGE_COUNT")
				local neoxKeyDiscord = t26.genv("NEOX_KEY_DISCORD")
				local neoxActiveHwid = t26.genv("NEOX_ACTIVE_HWID")
				local s1 = "-"

				pcall(function()
					local value = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()

					if type(value) == "number" then
						s1 = math.floor(value) .. "ms"
					end
				end)

				local s2 = "Unknown"

				pcall(function()
					s2 = tostring(LocalPlayer.AccountAge) .. " days"
				end)

				local User = field("User", LocalPlayer.Name, color3)
				local Executor = field("Executor", t26.executor, color3)
				local Game = field("Game", "Unstable Hyper Realistic Ragdoll [" .. tostring(game.PlaceId) .. "]", color32)
				local Server = field("Server", v297, color33)
				local Players2 = field("Players", #Players:GetPlayers() .. "/" .. tostring(Players.MaxPlayers), color33)
				local sessionTime = field("Session time", t26.dur(os.clock() - t26.start), color34)
				local keyType = field("Key Type", t26.keyType(), color32)
				local timeLeft = field("Time Left", t26.timeLeft(), color34)
				local expiresOn = field("Expires On", t26.expiresOn(), color33)
				local Usage = field("Usage", type(neoxKeyUsageCount) == "number" and tostring(neoxKeyUsageCount) or "-", color33)
				local Discord = field("Discord", type(neoxKeyDiscord) == "string" and neoxKeyDiscord ~= "" and neoxKeyDiscord or "Not Linked", color32)
				local v315 = field
				local s3 = "HWID"
				local v317 = type(neoxActiveHwid) == "string" and #neoxActiveHwid >= 4 and "****" .. string.sub(neoxActiveHwid, -4) or "Unknown"

				return User .. "\n" .. Executor .. "\n" .. Game .. "\n" .. Server .. "\n" .. Players2 .. "\n" .. sessionTime .. "\n" .. keyType .. "\n" .. timeLeft .. "\n" .. expiresOn .. "\n" .. Usage .. "\n" .. Discord .. "\n" .. v315(s3, v317, color33) .. "\n" .. field("Ping", s1, color3) .. "\n" .. field("FPS", tostring(t26.fps), color3) .. "\n" .. field("Account Age", s2, color33)
			end
			t26.session = Home2:Paragraph({
				Title = lang.tr("Session", true),
				Desc = t26.sessionDesc()
			})
			t1.section("Home", "Community"):Button({
				Title = lang.tr("Copy Discord Invite", true),
				Callback = function()
					t26.copy(t26.DISCORD, "Discord invite has been copied to your clipboard.", "neoxsoftworks.eu/discord")
				end
			})
			task.spawn(function()
				while t1.alive do
					task.wait(1)

					if not t1.alive then
						break
					end

					if not u136 or not u136.Closed then
						pcall(function()
							t26.put(t26.session, "session", t26.sessionDesc())
						end)
					end
				end
			end)
			task.spawn(function()
				if t26.isPremium() then
					return
				end

				task.wait(20)

				local t27 = {}
				local now = os.clock()

				local function v320(p128, p129, p130)
					if t27[p128] then
						return
					end

					t27[p128] = true
					v275(p129, p130 .. "\nCopy the link in Home > Copy Premium Link.")
				end

				while t1.alive do
					local neoxKeyExpiry = t26.genv("NEOX_KEY_EXPIRY")
					local v322 = type(neoxKeyExpiry) == "number" and math.floor(neoxKeyExpiry - os.time()) or nil

					if v322 and v322 > 0 then
						if v322 <= 900 then
							v320("15m", "Key Expiring Soon", "Your free key ends in about " .. math.max(1, math.floor(v322 / 60)) .. " minutes. Premium never stops your session.")
						elseif v322 <= 3600 then
							v320("60m", "Key Ends In 1 Hour", "Your free key has about 1 hour left. With Premium you never need a new key.")
						end
					end

					if os.clock() - now >= 1800 then
						v320("play", "Nice Session!", "You've been playing for 30+ minutes. Premium keeps it going all night with no key resets.")
					end

					task.wait(30)
				end
			end)

			local Settings = t1.card("Settings", "Language")
			local v324 = Settings
			local AddParagraph = Settings.AddParagraph
			local v326 = AddParagraph(v324, {
				Title = "Current Language",
				Content = lang.BY_CODE[lang.code] or "English"
			})

			Settings:AddDropdown("NX_Language", {
				Text = "Language",
				Values = lang.NAMES,
				Searchable = true,
				NoSave = true,
				Callback = function(p131)
					local v327 = p131 and lang.BY_NAME[p131]

					if not v327 or v327 == lang.code then
						return
					end

					pcall(function()
						v326:SetText(lang.BY_CODE[v327])
					end)
					task.spawn(function()
						lang.set(v327)

						if not lang.BUILTIN[v327] and v327 ~= "en" then
							notify("NEOX HUB", "Translating the menu, one moment...", 3, true)
							task.wait(1)

							local n6 = 0

							while (lang.flushing or lang.scheduled) and n6 < 20 do
								task.wait(0.3)
								n6 += 0.3
							end
						end

						pcall(lang.relabel)
						notify("NEOX HUB", "Language changed.", 3, true)
					end)
				end
			})

			local Settings2 = t1.card("Settings", "Appearance")
			local t28 = {}

			pcall(function()
				local t29 = {}

				for k, v in pairs(v22:GetThemes()) do
					local Name = type(k) == "string" and k or type(v) == "string" and v or type(v) == "table" and v.Name or nil

					if not (type(Name) ~= "string" or t29[Name]) then
						t29[Name] = true
						table.insert(t28, Name)
					end
				end
			end)
			table.sort(t28)

			local v335 = table.find(t28, "NEOX")

			if v335 then
				table.remove(t28, v335)
			end

			table.insert(t28, 1, "NEOX")
			Settings2:AddDropdown("NX_Theme", {
				Text = "Theme",
				Values = t28,
				Default = 1,
				Callback = function(p132)
					pcall(function()
						v22:SetTheme(p132)
					end)
				end
			})
			Settings2:AddToggle("NX_SeeThrough", {
				Text = "See-Through Window",
				Default = false,
				Callback = function(p133)
					pcall(function()
						u136:ToggleTransparency(p133)
					end)
				end
			})
			Settings2:AddSlider("NX_MenuScale", {
				Text = "Window Scale",
				Min = 0.7,
				Max = 1.3,
				Default = 1,
				Rounding = 2,
				Callback = function(p134)
					pcall(function()
						u136:SetUIScale(p134)
					end)
				end
			})

			local Settings3 = t1.card("Settings", "Menu")

			Settings3:AddDropdown("NX_MenuKey", {
				Text = "Menu Key",
				Values = {
					"Q",
					"RightShift",
					"LeftAlt",
					"RightAlt",
					"RightControl",
					"Insert",
					"Home",
					"End",
					"Delete",
					"K",
					"F6",
					"F7",
					"F8"
				},
				Default = 1,
				Callback = function(p135)
					local v337 = Enum.KeyCode[tostring(p135)]

					if v337 then
						pcall(function()
							u136:SetToggleKey(v337)
						end)
					end
				end
			})
			Settings3:AddToggle("NX_HideAlerts", {
				Text = "Hide Pop-up Alerts",
				Default = false,
				Callback = function(p136)
					t1.alerts = not p136
				end
			})

			if #t1.pickers > 0 then
				local Settings4 = t1.card("Settings", "Keybinds")

				for _, picker in ipairs(t1.pickers) do
					local v341 = table.clone(t25)
					local default = type(picker.default) == "string" and picker.default ~= "" and picker.default or "None"

					if not table.find(v341, default) then
						table.insert(v341, 2, default)
					end

					picker.bound = default ~= "None" and default or nil
					Settings4:AddDropdown(picker.key, {
						Text = picker.text,
						Values = v341,
						Default = default,
						Callback = function(p137)
							local bound = p137 and p137 ~= "None" and p137

							picker.bound = bound or nil
						end
					})
				end

				connect(UserInputService.InputBegan, function(p138, p139)
					if p139 or not t1.alive or p138.UserInputType ~= Enum.UserInputType.Keyboard then
						return
					end

					local Name = p138.KeyCode.Name

					for _, picker in ipairs(t1.pickers) do
						if picker.bound == Name and picker.toggle and not picker.toggle.Blocked then
							picker.toggle:SetValue(not picker.toggle.Value)
						end
					end
				end)
			end

			local Settings4 = t1.card("Settings", "About")

			Settings4.tab:Paragraph({
				Title = t1.TITLE,
				Desc = "Toggle the window with the key selected above (default: Q).",
				Image = t1.LOGO,
				ImageSize = 40
			})
			Settings4.tab:Button({
				Title = lang.tr("Unload NEOX HUB", true),
				Callback = function()
					t1.unload()
				end
			})

			local t30 = {
				current = nil,
				savedAt = nil,
				savedText = nil,
				selected = nil,
				typed = "",
				importText = "",
				autoSave = false,
				resetArmed = 0,
				building = true,
				PROFILES = t1.DIR .. "/profiles",
				AUTOLOAD = t1.DIR .. "/autoload.txt"
			}

			t30.canFiles = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
			t30.ensureFolders = function()
				if type(makefolder) ~= "function" then
					return false
				end

				for _, v in ipairs({
					"NEOX HUB",
					t1.DIR,
					t30.PROFILES
				}) do
					pcall(function()
						if type(isfolder) ~= "function" or not isfolder(v) then
							makefolder(v)
						end
					end)
				end

				return true
			end
			t30.clean = function(p140)
				return (string.gsub(string.gsub(string.gsub(tostring(p140 or ""), "[^%w%-_ ]", ""), "^%s+", ""), "%s+$", ""))
			end
			t30.path = function(p141)
				return t30.PROFILES .. "/" .. p141 .. ".json"
			end
			t30.list = function()
				local t31 = {}

				if type(listfiles) ~= "function" then
					return t31
				end

				local ok2, result2 = pcall(listfiles, t30.PROFILES)

				if not ok2 or type(result2) ~= "table" then
					return t31
				end

				for _, v in ipairs(result2) do
					local v356 = string.match(tostring(v), "([^/\\]+)%.json$")

					if v356 then
						table.insert(t31, v356)
					end
				end

				table.sort(t31)

				return t31
			end

			local function v357(p142)
				local Value = p142.obj.Value

				if p142.kind == "Color" then
					local ok2, result2 = pcall(function()
						return Value:ToHex()
					end)
					local v361 = ok2 and result2 or nil

					return v361
				end

				if p142.kind ~= "Dropdown" or not p142.obj.Multi then
					local kind = type(Value)

					if kind ~= "boolean" and kind ~= "number" and kind ~= "string" then
						return nil
					end

					return Value
				end

				local t32 = {}
				local v364 = type(Value) == "table" and Value or {}

				for k, v in pairs(v364) do
					if v then
						t32[#t32 + 1] = tostring(k)
					end
				end

				table.sort(t32)

				return t32
			end

			t30.payload = function()
				local t33 = {}

				for _, v in ipairs(t1.order) do
					local v370 = t1.Registry[v]
					local v371 = not v370.nosave and v357(v370) or nil

					if v371 ~= nil then
						t33[v] = {
							kind = v370.kind,
							value = v371
						}
					end
				end

				return t33
			end

			local t34 = {
				Input = 1,
				Dropdown = 2,
				Slider = 3,
				Color = 4,
				Toggle = 5
			}

			t30.apply = function(p143)
				if type(p143) ~= "table" then
					return 0
				end

				local t35 = {}

				for k, v in pairs(p143) do
					local v376 = t1.Registry[k]

					if v376 and not v376.nosave and type(v) == "table" and v.value ~= nil then
						table.insert(t35, {
							entry = v376,
							value = v.value
						})
					end
				end

				table.sort(t35, function(p144, p145)
					local v377 = t34[p144.entry.kind] or 6
					local v378 = t34[p145.entry.kind] or 6

					if v377 == v378 then
						return p144.entry.order < p145.entry.order
					end

					return v377 < v378
				end)

				local n7 = 0

				for _, v in ipairs(t35) do
					if v.entry.obj.Value == v.value and type(v.value) ~= "table" then
						n7 += 1
					elseif pcall(function()
							v.entry.obj:SetValue(v.value)
						end) then
						n7 += 1
					end
				end

				return n7
			end
			t30.encode = function(p146)
				local ok2, result2 = pcall(function()
					return HttpService:JSONEncode(p146)
				end)
				local v384 = ok2 and result2 or nil

				return v384
			end
			t30.decode = function(p147)
				local ok2, result2 = pcall(function()
					return HttpService:JSONDecode(p147)
				end)
				local v387 = ok2 and result2 or nil

				return v387
			end
			t30.ago = function(p148)
				if not p148 then
					return "never"
				end

				local v388 = math.max(0, math.floor(os.clock() - p148))

				if v388 < 60 then
					return v388 .. "s ago"
				end

				if v388 < 3600 then
					return math.floor(v388 / 60) .. "m ago"
				end

				return math.floor(v388 / 3600) .. "h ago"
			end
			t30.autoName = function()
				if not t30.canFiles then
					return nil
				end

				local ok2, result2 = pcall(isfile, t30.AUTOLOAD)

				if not ok2 or not result2 then
					return nil
				end

				local ok3, result3 = pcall(readfile, t30.AUTOLOAD)
				local v393 = ok3 and t30.clean(result3) or ""

				return v393 ~= "" and v393 or nil
			end
			t30.status = function()
				if not t30.statusRef then
					return
				end

				local v395 = "Current: " .. (t30.current or "none loaded")
				local v396 = "Last saved: " .. t30.ago(t30.savedAt)
				local autoLoad = t30.autoName() or "off"
				local t36 = {
					v395,
					v396,
					"Auto load: " .. autoLoad
				}

				if not t30.canFiles then
					t36 = {
						"Your executor cannot save files.",
						"Use Export / Import with the clipboard instead."
					}
				end

				pcall(function()
					t30.statusRef:SetDesc(table.concat(t36, "\n"))
				end)
			end
			t30.refresh = function(p149)
				if not t30.drop then
					return
				end

				local v398 = t30.list()

				pcall(function()
					t30.drop:Refresh(v398)
				end)

				if p149 and table.find(v398, p149) then
					t30.selected = p149
					pcall(function()
						t30.drop:Select(p149)
					end)
				end
			end
			t30.save = function(p150, p151)
				local v399 = t30.clean(p150)

				if v399 == "" then
					v275("Config", "Type a config name first.")

					return false
				end

				local v400 = t30.encode(t30.payload())

				if t30.canFiles and v400 and t30.ensureFolders() then
					if pcall(writefile, t30.path(v399), v400) then
						local now = os.clock()

						t30.current = v399
						t30.savedAt = now
						t30.savedText = v400

						if not p151 then
							v275("Config Saved", "Saved as \"" .. v399 .. "\".")
						end

						t30.refresh(v399)
						t30.status()

						return true
					end
				end

				v275("Save Failed", t30.canFiles and "Could not write the config file." or "Your executor does not support saving files.")

				return false
			end
			t30.load = function(p152, p153)
				local v402 = t30.clean(p152)
				local ok2, result2 = pcall(readfile, t30.path(v402))
				local v405 = ok2 and t30.decode(result2) or nil

				if type(v405) ~= "table" then
					if not p153 then
						v275("Load Failed", "Could not read \"" .. v402 .. "\".")
					end

					return false
				end

				local v406 = t30.apply(v405)

				t30.current = v402
				t30.savedText = t30.encode(t30.payload())

				if not p153 then
					v275("Config Loaded", "\"" .. v402 .. "\": applied " .. v406 .. " settings.")
				end

				t30.status()

				return true, v406
			end

			local function v407()
				if t30.selected then
					return true
				end

				v275("Config", "Pick a config in Select Config first.")

				return false
			end

			t30.statusRef = t1.section("Config", "Status"):Paragraph({
				Title = lang.tr("Profile Status", true),
				Desc = ""
			})

			local Config = t1.section("Config", "My Configs")

			t30.drop = Config:Dropdown({
				Title = lang.tr("Select Config", true),
				Values = t30.list(),
				Value = nil,
				Callback = function(p154)
					local v409 = type(p154) == "table" and p154[1]
					local v410 = v409 or p154

					t30.selected = v410 and t30.clean(v410) or nil
				end
			})
			Config:Input({
				Title = lang.tr("Config Name", true),
				Value = "",
				Placeholder = "e.g. Main",
				Callback = function(p155)
					t30.typed = tostring(p155 or "")
				end
			})
			Config:Button({
				Title = lang.tr("Save As New / Update", true),
				Callback = function()
					local selected = t30.clean(t30.typed)

					if selected == "" then
						selected = t30.selected or ""
					end

					t30.save(selected)
				end
			})
			Config:Button({
				Title = lang.tr("Load Selected", true),
				Callback = function()
					if v407() then
						t30.load(t30.selected)
					end
				end
			})
			Config:Button({
				Title = lang.tr("Overwrite Selected", true),
				Callback = function()
					if v407() then
						t30.save(t30.selected)
					end
				end
			})
			Config:Button({
				Title = lang.tr("Rename Selected", true),
				Callback = function()
					if not v407() then
						return
					end

					local selected = t30.selected
					local v413 = t30.clean(t30.typed)

					if v413 == "" or v413 == selected then
						v275("Config", "Type the new name in Config Name first.")

						return
					end

					local ok2, result2 = pcall(readfile, t30.path(selected))

					if ok2 and type(result2) == "string" then
						if pcall(writefile, t30.path(v413), result2) then
							if type(delfile) == "function" then
								pcall(delfile, t30.path(selected))

								if t30.autoName() == selected then
									pcall(writefile, t30.AUTOLOAD, v413)
								end

								if t30.current == selected then
									t30.current = v413
								end
							else
								if t30.autoName() == selected then
									pcall(writefile, t30.AUTOLOAD, v413)
								end

								if t30.current == selected then
									t30.current = v413
								end
							end

							v275("Config", "Renamed to \"" .. v413 .. "\".")
							t30.refresh(v413)
							t30.status()

							return
						end
					end

					v275("Rename Failed", "Could not rename that config.")
				end
			})
			Config:Button({
				Title = lang.tr("Delete Selected", true),
				Callback = function()
					if not v407() then
						return
					end

					local selected = t30.selected
					local ok2, result2 = pcall(isfile, t30.path(selected))

					if t30.canFiles and type(delfile) == "function" and ok2 then
						if result2 then
							pcall(delfile, t30.path(selected))

							if t30.autoName() == selected then
								pcall(delfile, t30.AUTOLOAD)
							end

							if t30.current == selected then
								t30.current = nil
							end

							v275("Config", "Deleted \"" .. selected .. "\".")
							t30.selected = nil
							t30.refresh()
							t30.status()

							return
						end
					end

					v275("Delete Failed", "Could not delete that config.")
				end
			})

			local Config2 = t1.section("Config", "Automatic")

			Config2:Toggle({
				Title = lang.tr("Auto Load Selected Config On Start", true),
				Value = t30.autoName() ~= nil,
				Callback = function(p156)
					if t30.building then
						return
					end

					if p156 and t30.autoName() and not t30.selected and not t30.current then
						return
					end

					if p156 then
						local selected = t30.selected or t30.current

						if not selected then
							v275("Config", "Pick or save a config first, then turn this on.")

							return
						end

						t30.ensureFolders()
						pcall(writefile, t30.AUTOLOAD, selected)
						v275("Config", "\"" .. selected .. "\" will load when the script starts.")
					elseif t30.canFiles and type(delfile) == "function" then
						pcall(delfile, t30.AUTOLOAD)
					end

					t30.status()
				end
			})
			Config2:Toggle({
				Title = lang.tr("Auto Save Current Config", true),
				Value = false,
				Callback = function(p157)
					if t30.building then
						return
					end

					t30.autoSave = p157 == true

					if t30.autoSave and not t30.current then
						v275("Config", "Load or save a config first; auto save keeps that one up to date.")
					end
				end
			})

			local Config3 = t1.section("Config", "Clipboard")

			Config3:Button({
				Title = lang.tr("Export Settings To Clipboard", true),
				Callback = function()
					local v422 = t30.encode(t30.payload())
					local setclipboard_ = setclipboard or toclipboard

					if v422 and type(setclipboard_) == "function" and pcall(setclipboard_, v422) then
						v275("Exported", "Settings copied to clipboard.")

						return
					end

					v275("Export Failed", "Your executor does not support the clipboard.")
				end
			})
			Config3:Input({
				Title = lang.tr("Paste Settings", true),
				Value = "",
				Placeholder = "Paste exported settings here",
				Callback = function(p158)
					t30.importText = tostring(p158 or "")
				end
			})
			Config3:Button({
				Title = lang.tr("Import Pasted Settings", true),
				Callback = function()
					local v424 = string.match(tostring(t30.importText or ""), "^%s*(.-)%s*$")

					if v424 == "" then
						v275("Import Failed", "Paste exported settings into the box first.")

						return
					end

					local v425 = t30.decode(v424)

					if type(v425) ~= "table" then
						v275("Import Failed", "That is not valid exported settings.")

						return
					end

					local v426 = t30.apply(v425)

					if v426 ~= 0 then
						v275("Imported", "Applied " .. v426 .. " settings. Save them as a config to keep them.")

						return
					end

					v275("Import Failed", "Nothing in there matched this script.")
				end
			})
			t1.section("Config", "Reset"):Button({
				Title = lang.tr("Reset All Settings To Default", true),
				Callback = function()
					if os.clock() - t30.resetArmed > 4 then
						t30.resetArmed = os.clock()
						v275("Reset", "Tap again within 4 seconds to reset every setting to default.")

						return
					end

					t30.resetArmed = 0

					local t37 = {}

					for _, v in ipairs(t1.order) do
						local v430 = t1.Registry[v]

						if not (v430.default == nil or v430.nosave) then
							local default = v430.default

							if v430.kind == "Color" then
								local ok2, result2 = pcall(function()
									return default:ToHex()
								end)

								default = ok2 and result2 or nil
							end

							if default ~= nil then
								t37[v] = {
									kind = v430.kind,
									value = default
								}
							end
						end
					end

					local v434 = t30.apply(t37)

					t30.current = nil
					t30.status()
					v275("Reset", "Reset " .. v434 .. " settings to default.")
				end
			})
			t30.building = false
			t30.status()
			task.spawn(function()
				while t1.alive do
					task.wait(60)

					if not t1.alive then
						break
					end

					if not t30.autoSave or not t30.current or not t30.canFiles then
						t30.status()

						continue
					end

					local exitTo

					repeat
						local v436 = t30.encode(t30.payload())

						if v436 and v436 ~= t30.savedText then
							t30.save(t30.current, true)
						end

						exitTo = nil

						while true do
							t30.status()

							if t1.alive then
								task.wait(60)

								if not t1.alive then
									break
								end

								if t30.autoSave and t30.current and t30.canFiles then
									exitTo = 1

									break
								end

								continue
							end

							break
						end
					until exitTo ~= 1

					return
				end
			end)
			pcall(function()
				u136:SelectTab(1)
			end)
			v275(t1.TITLE, "Loaded Successfully! Press Q to hide or show the menu.")
			task.delay(1, function()
				if not t1.alive then
					return
				end

				local v437 = t30.autoName()

				if not v437 then
					return
				end

				local v438, v439 = t30.load(v437, true)

				if v438 then
					t30.refresh(v437)
					v275("Config Auto-Loaded", "\"" .. v437 .. "\": applied " .. tostring(v439) .. " settings.")
				end
			end)
		end
		t1.unload = function()
			if not t1.alive then
				return
			end

			for _, v in ipairs(t1.order) do
				local v442 = t1.Registry[v]

				if v442.kind == "Toggle" and v442.obj.Value == true and v442.default ~= true then
					pcall(function()
						v442.obj:SetValue(false)
					end)
				end
			end

			for _, unloadHook in ipairs(t1.unloadHooks) do
				pcall(unloadHook)
			end

			t1.alive = false

			for _, connection in ipairs(t1.connections) do
				pcall(function()
					connection:Disconnect()
				end)
			end

			table.clear(t1.connections)

			if not t1.windowGone then
				t1.windowGone = true
				pcall(function()
					u136:Destroy()
				end)
			end

			if _G_.NEOX_UHRR_Unload == t1.unload then
				_G_.NEOX_UHRR_Unload = nil
			end
		end
		_G_.NEOX_UHRR_Unload = t1.unload

		return t14
	end

	v4 = v5()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local StarterPlayer = game:GetService("StarterPlayer")
local NX = v4.NX
local LocalPlayer = Players.LocalPlayer
local t38 = {
	alive = true,
	antiAfk = false,
	startAt = os.clock(),
	startKOs = nil,
	farmCycles = 0,
	farmKills = 0,
	eventIndex = 0,
	lastEvent = nil,
	stickersSent = {},
	dailyBusy = false,
	giftsBusy = false,
	stickerBusy = false,
	lastReply = nil,
	toolOrig = {},
	madeTools = {},
	walkSet = false,
	jumpSaved = nil,
	gravitySaved = nil,
	noclipParts = {}
}
local t39 = {
	koFarm = false,
	farmDelay = 3,
	fillDummies = false,
	autoDaily = false,
	autoCalendar = false,
	autoGifts = false,
	autoStickers = false,
	autoFreeEvent = false,
	eventLoop = false,
	loopEvents = {},
	eventPick = nil,
	giveAll = false,
	goldTools = false,
	hotbarTools = {},
	toolPick = nil,
	fireMult = 1,
	damageMult = 1,
	rangeMult = 1,
	impulseMult = 1,
	blastMult = 1,
	noRecoil = false,
	noSpread = false,
	fullAuto = false,
	spawnCount = 10,
	dummyAura = false,
	auraRadius = 25,
	auraAction = "Knock Out",
	freezeDummies = false,
	clickMode = nil,
	freezeTime = false,
	slowMotion = false,
	freeCamera = false,
	grabMode = false,
	customGravity = false,
	gravity = 60,
	godMode = false,
	instantGetUp = false,
	speedOn = false,
	speed = 40,
	jumpOn = false,
	jump = 80,
	infiniteJump = false,
	fly = false,
	noclip = false,
	mapPick = nil,
	noShake = false,
	fullBright = false,
	orbit = false,
	orbitRadius = 12,
	orbitHeight = 4,
	orbitSpeed = 20,
	hitEffect = nil,
	powerPick = nil,
	sizeValue = 2,
	autoRevive = false,
	outfit = nil,
	skin = nil,
	goo = nil,
	bodyType = nil,
	fighters = false,
	brawl = false,
	armed = false,
	hurtsMe = false,
	spiderFree = false,
	snakeFree = false,
	freePerks = false,
	vehiclePick = nil,
	antiRagdoll = false,
	autoHeal = false,
	antiFling = false,
	skyOn = false,
	skyHeight = 300,
	hipOn = false,
	hip = 4,
	aura = false,
	auraColor = nil,
	placePick = nil,
	playerPick = nil,
	clickTp = false,
	instantInteract = false,
	noRender = false,
	fpsOn = false,
	fps = 60
}
local t40 = {}

local function v460(p159)
	t40[#t40 + 1] = p159

	return p159
end
local function v461(p160, ...)
	if type(p160) ~= "function" then
		return nil
	end

	local ok, result, result2 = pcall(p160, ...)

	if ok then
		return result, result2
	end

	return nil
end
local function v465(p161, p162)
	task.spawn(function()
		if t38.alive then
			repeat
				pcall(p162)
				task.wait(type(p161) == "function" and p161() or p161)
			until not t38.alive
		end
	end)
end

local v466, v467

do
	local t41 = {
		label = "#b8a6ff",
		good = "#64e6a0",
		warn = "#ffb35a",
		bad = "#ff7a7a",
		money = "#8cff3c",
		muted = "#8f86b0",
		info = "#7fb8ff"
	}

	local function v469(p163)
		return (string.gsub(tostring(p163), "[<>&]", {
			["<"] = "&lt;",
			[">"] = "&gt;",
			["&"] = "&amp;"
		}))
	end

	v466 = function(p164, p165)
		return string.format("<font color=\"%s\">%s</font>", t41[p165] or p165, v469(p164))
	end
	v467 = function(p166, p167, p168)
		return v466(p166, "label") .. "   " .. (p168 and v466(p167, p168) or v469(p167))
	end
end

local function v470(p169)
	local t42 = {}

	for _, v in ipairs(p169) do
		local ok, result = pcall(v)

		if ok then
			if type(result) == "string" and result ~= "" then
				t42[#t42 + 1] = result
			end
		end
	end

	local v476 = #t42 > 0 and table.concat(t42, "\n")

	return v476 or v466("Waiting for game data...", "muted")
end
local function v477(p170)
	local v478 = math.max(0, math.floor(p170))

	if v478 < 3600 then
		return string.format("%02d:%02d", v478 // 60, v478 % 60)
	end

	return string.format("%d:%02d:%02d", v478 // 3600, v478 % 3600 // 60, v478 % 60)
end
local function v479(p171)
	return (tostring(math.floor(tonumber(p171) or 0)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

local t43 = {
	found = false,
	triedAt = 0
}
local v481

do
	local t44 = {
		DummyBody = {
			"Client",
			"Dummies",
			"DummyBody"
		},
		DummyManager = {
			"Client",
			"Dummies",
			"DummyManager"
		},
		BodyKit = {
			"Client",
			"World",
			"BodyKit"
		},
		MapClient = {
			"Client",
			"World",
			"MapClient"
		},
		WorldBus = {
			"Client",
			"World",
			"WorldBus"
		},
		EventRunner = {
			"Client",
			"Events",
			"EventRunner"
		},
		SandboxLink = {
			"Client",
			"UI",
			"SandboxLink"
		},
		State = {
			"Client",
			"UI",
			"State"
		},
		Root = {
			"Client",
			"UI",
			"Root"
		},
		UIActions = {
			"Client",
			"UI",
			"Actions"
		},
		Walk = {
			"Client",
			"Hands",
			"Walk"
		},
		Untouchable = {
			"Client",
			"Hands",
			"Untouchable"
		},
		SelfRagdoll = {
			"Client",
			"Hands",
			"SelfRagdoll"
		},
		CamShake = {
			"Client",
			"Camera",
			"CamShake"
		},
		Explosion = {
			"Client",
			"Fx",
			"Explosion"
		},
		Net = {
			"Shared",
			"Net",
			"Net"
		},
		Keys = {
			"Shared",
			"Net",
			"Keys"
		},
		Tools = {
			"Shared",
			"Config",
			"Tools"
		},
		ToolGold = {
			"Shared",
			"ToolGold"
		},
		DailyRules = {
			"Shared",
			"Rules",
			"DailyRules"
		},
		GiftRules = {
			"Shared",
			"Rules",
			"GiftRules"
		},
		CalendarRules = {
			"Shared",
			"Rules",
			"CalendarRules"
		},
		EventRules = {
			"Shared",
			"Rules",
			"EventRules"
		},
		Gifts = {
			"Shared",
			"Config",
			"Gifts"
		},
		StuntBook = {
			"Shared",
			"Config",
			"StuntBook"
		},
		Monetization = {
			"Shared",
			"Config",
			"Monetization"
		},
		Maps = {
			"Shared",
			"Config",
			"Maps"
		},
		ServerNow = {
			"Shared",
			"ServerNow"
		},
		Crowd = {
			"Client",
			"Dummies",
			"Crowd"
		},
		Animals = {
			"Client",
			"World",
			"Animals"
		},
		Looks = {
			"Client",
			"Dummies",
			"Looks"
		},
		FxMain = {
			"Client",
			"Fx",
			"Fx"
		},
		Pool = {
			"Client",
			"Fx",
			"Pool"
		},
		Vehicles = {
			"Client",
			"Vehicles"
		}
	}
	local t45 = {
		DummyBody = {
			"credit",
			"creditWorld",
			"ofPart",
			"onKO"
		},
		DummyManager = {
			"list",
			"spawn",
			"despawn",
			"setFrozen",
			"setGravity"
		},
		BodyKit = {
			"kill",
			"launch",
			"knock",
			"alive",
			"remove"
		},
		MapClient = {
			"revive",
			"enter",
			"current",
			"toSpawn",
			"busy"
		},
		WorldBus = {
			"spawn",
			"hit",
			"grab",
			"event",
			"toy",
			"handle"
		},
		EventRunner = {
			"run",
			"active",
			"queued",
			"hasRoom",
			"stop"
		},
		SandboxLink = {
			"value",
			"set",
			"freeCamWay",
			"flyWay"
		},
		State = {
			"request",
			"setSetting",
			"Profile",
			"isDailyToday"
		},
		Root = {
			"Fusion",
			"scope",
			"gui"
		},
		Walk = {
			"setBase",
			"setFactor",
			"isSprinting"
		},
		Untouchable = {
			"set",
			"on",
			"_testReset"
		},
		SelfRagdoll = {
			"isDown",
			"isHeld",
			"getUp",
			"rescue",
			"letGo"
		},
		CamShake = {
			"setEnabled",
			"isEnabled",
			"kick",
			"trauma"
		},
		Net = {
			"request",
			"onNotify",
			"startClient",
			"listen"
		},
		ToolGold = {
			"wanted",
			"has",
			"setPart",
			"set"
		},
		DailyRules = {
			"row",
			"roll",
			"advance",
			"isDone"
		},
		GiftRules = {
			"row",
			"roll",
			"secondsLeft",
			"isReady"
		},
		CalendarRules = {
			"markDay",
			"nextClaim"
		},
		ServerNow = {
			"now",
			"utcDay"
		},
		Crowd = {
			"setFighter",
			"setBrawl",
			"setArmed",
			"setHurtsPlayer"
		},
		Animals = {
			"setSpiderFree",
			"setSnakeFree",
			"whistle"
		},
		Looks = {
			"colors",
			"paint",
			"colorFor",
			"pick"
		},
		FxMain = {
			"burst",
			"setGooColor",
			"setGoo",
			"bladeTrail"
		},
		Pool = {
			"setWater",
			"splat",
			"setGooColor",
			"clear"
		},
		Vehicles = {
			"getIn",
			"getOut",
			"driving",
			"backToPad"
		},
		Explosion = {
			"rollDust",
			"blast"
		}
	}

	local function v484(p172)
		local _
		local state = 1
		local v492, PlayerScripts, v494, Client, forIndex, forLimit, forStep, v499, v500, v501, forIndex2, forLimit2, forStep2

		while true do
			if state == 1 then
				v492 = p172

				if v492[1] == "Client" then
					state = 2
				else
					state = 5
				end
			elseif state == 2 then
				PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
				v494 = PlayerScripts

				if v494 then
					state = 4
				else
					state = 3
				end
			elseif state == 3 then
				Client = v494
				state = 6
			elseif state == 4 then
				Client = PlayerScripts:FindFirstChild("Client")
				state = 14
			elseif state == 5 then
				Client = ReplicatedStorage:FindFirstChild("Shared")
				state = 6
			elseif state == 6 then
				state = 7
			elseif state == 7 then
				forIndex, forLimit, forStep = 2, #v492, 1

				if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
					v499 = forIndex
					state = 10
				else
					state = 9
				end
			elseif state == 8 then
				forIndex += forStep

				if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
					v499 = forIndex
					state = 10
				else
					state = 9
				end
			else
				if state == 9 then
					return Client
				end

				if state == 10 then
					v500 = Client

					if v500 then
						state = 12
					else
						state = 11
					end
				elseif state == 11 then
					Client = v500
					state = 8
				elseif state == 12 then
					v501 = Client:FindFirstChild(v492[v499])
					state = 13
				elseif state == 13 then
					Client = v501
					state = 14
				elseif state == 14 then
					forIndex2, forLimit2, forStep2 = 2, #v492, 1

					if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
						v499 = forIndex2
						state = 17
					else
						state = 16
					end
				elseif state == 15 then
					forIndex2 += forStep2

					if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
						v499 = forIndex2
						state = 17
					else
						state = 16
					end
				elseif state == 16 then
					return Client
				elseif state == 17 then
					v501 = Client

					if v501 then
						state = 12
					else
						state = 13
					end
				end
			end
		end
	end
	local function v505(p173, p174)
		for _, v in ipairs(p174) do
			if rawget(p173, v) == nil then
				return false
			end
		end

		return true
	end

	v481 = function()
		if t43.found then
			return true
		end

		if os.clock() - t43.triedAt < 3 then
			return false
		end

		t43.triedAt = os.clock()

		local v508, v509, v510 = pairs(t44)

		for k, v in v508, v509, v510 do
			if not t43[k] then
				local v513 = v484(v)

				if v513 and v513:IsA("ModuleScript") then
					local ok, result = pcall(require, v513)

					if ok then
						if type(result) == "table" then
							t43[k] = result
						end
					end
				end
			end
		end

		local v516 = false
		local v517, v518, v519 = pairs(t45)
		local v520 = geniter(v517, v518, v519)

		while true do
			local v521 = table.pack(v520())

			if v521[1] then
				if not t43[v521[2]] then
					v516 = true

					break
				end
			else
				break
			end
		end

		if v516 and type(getgc) == "function" then
			local ok, result = pcall(getgc, true)

			if ok and type(result) == "table" then
				local v524, v525, v526 = ipairs(result)

				for _, v in v524, v525, v526 do
					if type(v) == "table" then
						for k, v2 in pairs(t45) do
							if not t43[k] then
								local ok2, result2 = pcall(v505, v, v2)

								if ok2 and result2 then
									t43[k] = v

									break
								end
							end
						end
					end
				end
			end
		end

		if not t43.Fusion and t43.Root then
			t43.Fusion = rawget(t43.Root, "Fusion")
		end

		t43.found = t43.DummyBody ~= nil and t43.DummyManager ~= nil and t43.BodyKit ~= nil and t43.MapClient ~= nil and t43.WorldBus ~= nil and t43.Net ~= nil and t43.State ~= nil and t43.Fusion ~= nil

		return t43.found
	end
end

do
	task.spawn(function()
		for i = 1, 40 do
			if v481() then
				break
			end

			if not t38.alive then
				break
			end

			task.wait(3)
		end
	end)
end

local function v534(p175)
	if t43.Fusion then
		if p175 then
			return v461(t43.Fusion.peek, p175)
		end
	end

	return nil
end
local function v535()
	local State = t43.State and v534(t43.State.Profile)

	return State or nil
end
local function v537(p176, p177)
	if not t43.Net then
		return {
			ok = false,
			code = "NoNet"
		}
	end

	local ok, result = pcall(t43.Net.request, p176, p177)

	if not ok or type(result) ~= "table" then
		result = {
			ok = false,
			code = "NoReply"
		}
	end

	t38.lastReply = {
		name = p176,
		ok = result.ok,
		code = result.code,
		at = os.clock()
	}

	return result
end
local function v540()
	return LocalPlayer.Character
end
local function v541()
	local v542 = v540()

	return v542 and v542:FindFirstChildOfClass("Humanoid")
end
local function v543()
	local v544 = v540()

	return v544 and v544:FindFirstChild("HumanoidRootPart")
end
local function v545()
	if not t43.found then
		return false
	end

	local v546 = v541()
	local v547 = v546 ~= nil and v546.Health > 0

	return v547 and v461(t43.MapClient.current) ~= nil
end
local function v548()
	local v549 = v461(t43.DummyManager.list)

	return type(v549) == "table" and v549 or {}
end

local v550

do
	local function v551(p178)
		if not p178 then
			return nil
		end

		if not p178.body then
			pcall(t43.DummyBody.get, p178)
		end

		return p178.body
	end

	v550 = function(p179)
		if p179 then
			if p179.rig and not p179.rig.destroyed then
				if v551(p179) then
					return v461(t43.BodyKit.alive, p179) == true
				end

				return false
			end
		end

		return false
	end
end

local function v552(p180)
	local parts = p180 and p180.rig and p180.rig.parts
	local UpperTorso = parts and (parts.UpperTorso or parts.LowerTorso or parts.HumanoidRootPart)

	return UpperTorso and UpperTorso.Parent and UpperTorso.Position or nil
end
local function v555()
	local n8 = 0
	local n9 = 0

	for _, v in ipairs(v548()) do
		n9 += 1

		if v550(v) then
			n8 += 1
		end
	end

	return n8, n9
end
local function v560(p181)
	if not v550(p181) then
		return false
	end

	pcall(t43.DummyBody.credit, p181)

	return (pcall(t43.BodyKit.kill, p181, "fell"))
end
local function v561()
	v461(t43.DummyBody.creditWorld)

	local n10 = 0

	for _, v in ipairs(table.clone(v548())) do
		if v560(v) then
			n10 += 1
		end
	end

	return n10
end
local function v565(p182, p183)
	if not v550(p182) then
		return
	end

	pcall(t43.DummyBody.credit, p182)
	pcall(t43.WorldBus.hit, p182, {
		kind = "Knock",
		source = "Player",
		seconds = p183 or 4
	})
	pcall(t43.BodyKit.knock, p182, p183 or 4)
end
local function v566(p184, p185)
	if not v550(p184) then
		return
	end

	pcall(t43.DummyBody.credit, p184)
	pcall(t43.BodyKit.launch, p184, (p185 or Vector3.new(math.random() - 0.5, 1, math.random() - 0.5)).Unit * 170, 3)
end

local v567

do
	local function v568(p186)
		local raycastParams = RaycastParams.new()

		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local filterDescendantsInstances = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player.Character then
				filterDescendantsInstances[#filterDescendantsInstances + 1] = player.Character
			end
		end

		local Dummies = Workspace:FindFirstChild("Dummies")

		if Dummies then
			filterDescendantsInstances[#filterDescendantsInstances + 1] = Dummies
		end

		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		raycastParams.RespectCanCollide = true

		local hit = Workspace:Raycast(p186 + Vector3.new(0, 25, 0), Vector3.new(0, -80, 0), raycastParams)

		return hit and hit.Position or nil
	end

	v567 = function(p187)
		local v575 = v543()

		if not v575 or not t43.WorldBus then
			return 0
		end

		local CurrentCamera = Workspace.CurrentCamera
		local n11 = 0

		for i = 1, p187 do
			if #v548() >= 44 then
				break
			end

			local v579 = i / p187 * math.pi * 2 + math.random() * 0.4
			local v580 = 7 + math.random() * 9
			local v581 = v568(v575.Position + Vector3.new(math.cos(v579) * v580, 0, math.sin(v579) * v580))

			if v581 then
				local Position = CurrentCamera and CurrentCamera.CFrame.Position or v575.Position
				local cFrame = CFrame.lookAt(v581, Vector3.new(Position.X, v581.Y, Position.Z))

				if v461(t43.WorldBus.spawn, nil, cFrame) then
					n11 += 1
				end
			end

			task.wait()
		end

		return n11
	end
end

local function v584(p188, p189)
	if not t43.Explosion then
		return
	end

	pcall(t43.Explosion.blast, p188, {
		power = 90,
		radius = p189 or 14,
		impulse = 1500,
		sound = "Grenade_Blast",
		source = "Player",
		normal = Vector3.new(0, 1, 0)
	})
end

v465(function()
	return math.max(1, t39.farmDelay)
end, function()
	if t39.koFarm then
		if v545() then
			v461(t43.DummyBody.creditWorld)

			if t39.fillDummies and #v548() < 44 then
				v567(44 - #v548())
				task.wait(0.3)
			end

			t38.farmKills += v561()
			t38.farmCycles += 1
			task.wait(0.35)

			if not v461(t43.MapClient.busy) then
				v461(t43.MapClient.revive)
			end

			return
		end
	end
end)
v465(0.25, function()
	if t39.dummyAura then
		if v545() then
			local v585 = v543()

			if not v585 then
				return
			end

			for _, v in ipairs(table.clone(v548())) do
				local v588 = v552(v)

				if v588 and (v588 - v585.Position).Magnitude <= t39.auraRadius and v550(v) then
					if t39.auraAction == "Kill" then
						v461(t43.DummyBody.creditWorld)
						v560(v)
					elseif t39.auraAction == "Launch" then
						v566(v)
					elseif not v.neoxKnockAt or os.clock() - v.neoxKnockAt > 3 then
						v.neoxKnockAt = os.clock()
						v565(v, 4)
					end
				end
			end

			return
		end
	end
end)
v465(1, function()
	if t43.found then
		if t43.DummyManager then
			if t39.freezeDummies then
				v461(t43.DummyManager.setFrozen, true)
				t38.frozeDummies = true
			elseif t38.frozeDummies then
				t38.frozeDummies = false
				v461(t43.DummyManager.setFrozen, false)
			end

			if t39.customGravity then
				if t38.gravitySaved == nil then
					t38.gravitySaved = v461(t43.DummyManager.getGravity) or Workspace.Gravity
				end

				v461(t43.DummyManager.setGravity, t39.gravity)
			elseif t38.gravitySaved ~= nil then
				v461(t43.DummyManager.setGravity, t38.gravitySaved)
				t38.gravitySaved = nil
			end

			return
		end
	end
end)

local t46 = {
	"ZeroG",
	"FlashFreeze",
	"DummyRain",
	"FireStorm",
	"GiantDummy",
	"MeteorRain",
	"Tornado",
	"BlackHole",
	"Nuke",
	"ZombieOutbreak",
	"DiscoParty",
	"BeeSwarm",
	"SharkRain",
	"TRexAttack",
	"Airstrike",
	"Tsunami"
}
local t47 = {
	ZeroG = "Weightless",
	FlashFreeze = "Deep Freeze",
	DummyRain = "Falling Dummies",
	FireStorm = "Wildfire",
	GiantDummy = "Giant Dummy",
	MeteorRain = "Meteor Rain",
	Tornado = "Tornado",
	BlackHole = "Black Hole",
	Nuke = "Warhead",
	ZombieOutbreak = "Zombie Outbreak",
	DiscoParty = "Disco Party",
	BeeSwarm = "Bee Swarm",
	SharkRain = "Shark Rain",
	TRexAttack = "T-Rex Attack",
	Airstrike = "Airstrike",
	Tsunami = "Tsunami"
}
local t48 = {}
local t49 = {}

for _, v in ipairs(t46) do
	t48[t47[v]] = v
	t49[#t49 + 1] = t47[v]
end

local function v595(p190)
	if not p190 or not t43.found then
		return false
	end

	v461(t43.DummyBody.creditWorld)

	if t43.EventRunner then
		if v461(t43.EventRunner.hasRoom) == false then
			return false
		end

		local v596 = v461(t43.EventRunner.run, p190)

		if v596 ~= nil then
			t38.lastEvent = p190

			return v596
		end
	end

	v461(t43.WorldBus.event, p190)
	t38.lastEvent = p190

	return true
end
local function v597()
	if not t43.EventRunner then
		return false
	end

	local v598 = v461(t43.EventRunner.active) ~= nil

	if not v598 then
		v598 = (v461(t43.EventRunner.queued) or 0) > 0
	end

	return v598
end

v465(1, function()
	if t39.eventLoop then
		if v545() then
			if v597() then
				v461(t43.DummyBody.creditWorld)

				return
			end

			local t50 = {}

			for _, v in ipairs(t49) do
				if t39.loopEvents[v] then
					t50[#t50 + 1] = t48[v]
				end
			end

			if #t50 == 0 then
				t50 = t46
			end

			t38.eventIndex = t38.eventIndex % #t50 + 1
			v595(t50[t38.eventIndex])

			return
		end
	end
end)

local v602

do
	local function v603()
		if t38.dailyBusy then
			return
		end

		local v604 = v535()

		if not v604 or not v604.Daily or not t43.DailyRules then
			return
		end

		t38.dailyBusy = true

		local Ids = v604.Daily.Ids or {}

		for _, v in ipairs(Ids) do
			if not t39.autoDaily or not t38.alive then
				break
			end

			local Claimed = v604.Daily.Claimed and v604.Daily.Claimed[v]
			local v609 = v461(t43.DailyRules.row, v)

			if v609 and not Claimed then
				local P = v604.Daily.P and v604.Daily.P[v] or 0

				if P < v609.Target then
					v537("DailyProgress", {
						id = v,
						n = v609.Mode == "Max" and v609.Target or v609.Target - P
					})
					task.wait(1.2)
					v604 = v535() or v604
					P = v604.Daily and v604.Daily.P and v604.Daily.P[v] or P
				end

				if v609.Target <= P then
					v537("ClaimDaily", v)
					task.wait(1.2)
				end
			end
		end

		t38.dailyBusy = false
	end
	local function v611()
		if t38.giftsBusy then
			return
		end

		local v612 = v535()

		if not v612 then
			return
		end

		t38.giftsBusy = true

		if t39.autoCalendar and v612.Calendar and t43.CalendarRules and v461(t43.CalendarRules.nextClaim, v612.Calendar) then
			v537("ClaimCalendar")
			task.wait(1)
		end

		if t39.autoGifts and v612.Gifts and t43.Gifts and t43.GiftRules then
			local ipairs_ = ipairs
			local Rows = t43.Gifts.Rows or {}

			for _, Row in ipairs_(Rows) do
				if v461(t43.GiftRules.isReady, Row, v612.Gifts, v612.PlaySeconds or 0) then
					v537("ClaimGift", Row.Id)
					task.wait(1)
				end
			end
		end

		if t39.autoFreeEvent and v612.Events and t43.ServerNow and t43.EventRules then
			local v617 = v461(t43.ServerNow.utcDay)

			if v617 and v612.Events.FreeDay ~= v617 then
				local v618 = v461(t43.EventRules.freeKey, v617)

				if v618 then
					if v537("UseEventCharge", v618).ok then
						v595(v618)
					end

					task.wait(1)
				end
			end
		end

		t38.giftsBusy = false
	end
	local function v619()
		local t51 = {}

		if not t43.StuntBook or not t43.StuntBook.Pages then
			return t51
		end

		for _, page in ipairs(t43.StuntBook.Pages) do
			local ipairs_ = ipairs
			local Stickers = page.Stickers or {}

			for _, Sticker in ipairs_(Stickers) do
				if type(Sticker.Id) == "string" then
					t51[#t51 + 1] = Sticker.Id
				end
			end
		end

		return t51
	end

	v602 = function(p191)
		if t38.stickerBusy then
			return 0
		end

		local v627 = v535()
		local Stickers = v627 and v627.Book and v627.Book.Stickers or {}

		t38.stickerBusy = true

		local n12 = 0

		for _, v in ipairs(v619()) do
			if not t38.alive or not p191 and not t39.autoStickers then
				break
			end

			if not Stickers[v] and not t38.stickersSent[v] then
				t38.stickersSent[v] = true
				v537("StuntSticker", v)
				n12 += 1
				task.wait(0.7)
			end
		end

		t38.stickerBusy = false

		return n12
	end
	v465(5, function()
		if not t43.found then
			return
		end

		if t39.autoDaily then
			v603()
		end

		if t39.autoCalendar or t39.autoGifts or t39.autoFreeEvent then
			v611()
		end

		if t39.autoStickers then
			v602(false)
		end
	end)
end

local t52, t53, v634, v635, v636, v637

do
	local t54 = {
		"Fists",
		"Pistol",
		"FireAxe",
		"Grenade",
		"Bat",
		"HandCannon",
		"Molotov",
		"Bow",
		"ThrowingKnife",
		"Taser",
		"Defibrillator",
		"Medkit",
		"Shotgun",
		"Katana",
		"FreezeRay",
		"Sledgehammer",
		"AssaultRifle",
		"Sniper",
		"LightningStaff",
		"RocketLauncher",
		"Minigun",
		"ZombieDart",
		"BlackHoleGun",
		"PushGun",
		"Balloon",
		"PoisonDart",
		"GrowthRay",
		"Harpoon",
		"Flamethrower",
		"PortalGun",
		"GravityGun",
		"LaserCutter",
		"EnergyBlade",
		"Spear",
		"MedicineDart",
		"PoisonSplash",
		"Rock",
		"BoilingWater",
		"TNT",
		"C4"
	}
	local t55 = {
		FreezeRay = "Frost Gun",
		LightningStaff = "Storm Staff",
		BlackHoleGun = "Void Gun",
		GrowthRay = "Grow Gun",
		PortalGun = "Warp Gun",
		GravityGun = "Lift Gun",
		MedicineDart = "Heal Dart",
		PoisonSplash = "Toxic Flask",
		FireAxe = "Fire Axe",
		HandCannon = "Hand Cannon",
		ThrowingKnife = "Throwing Knife",
		AssaultRifle = "Assault Rifle",
		RocketLauncher = "Rocket Launcher",
		ZombieDart = "Zombie Dart",
		PushGun = "Push Gun",
		PoisonDart = "Poison Dart",
		LaserCutter = "Laser Cutter",
		EnergyBlade = "Energy Blade",
		BoilingWater = "Boiling Water"
	}

	t52 = {}
	t53 = {}

	for _, v in ipairs(t54) do
		local v642 = t55[v] or v

		t52[#t52 + 1] = v642
		t53[v642] = v
	end

	local function v643()
		return LocalPlayer:FindFirstChildOfClass("Backpack")
	end
	local function v644(p192)
		for _, v in ipairs({
			v643(),
			v540()
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Tool") and child:GetAttribute("ToolKey") == p192 then
						return child
					end
				end
			end
		end

		return nil
	end
	local function v649(p193)
		local v650 = v644(p193)

		if v650 then
			return v650
		end

		local v651 = v643()
		local Templates = ReplicatedStorage:FindFirstChild("Templates")
		local Tools = Templates and Templates:FindFirstChild("Tools")
		local v654 = Tools and Tools:FindFirstChild(p193)

		if not v651 or not v654 then
			return nil
		end

		local clone = v654:Clone()

		clone:SetAttribute("ToolKey", p193)
		clone:SetAttribute("NeoxLocal", true)
		clone.Parent = v651
		t38.madeTools[clone] = true

		return clone
	end

	v634 = function()
		for k in pairs(t38.madeTools) do
			pcall(function()
				k:Destroy()
			end)
		end

		table.clear(t38.madeTools)
	end
	v635 = function(p194)
		local v657 = v541()
		local v658 = p194 and v649(p194)

		if v657 and v658 then
			v657:UnequipTools()
			v657:EquipTool(v658)

			return true
		end

		return false
	end
	v636 = function(p195)
		if not t43.ToolGold then
			return
		end

		for _, v in ipairs({
			v643(),
			v540()
		}) do
			if v then
				for _, child in ipairs(v:GetChildren()) do
					local attribute = child:IsA("Tool") and child:GetAttribute("ToolKey")

					if attribute and child:GetAttribute("Gold") == true ~= p195 then
						pcall(t43.ToolGold.set, child, attribute, p195)
					end
				end
			end
		end
	end

	local function v664()
		local v665 = v535()

		if not v665 or not v665.Tools then
			return
		end

		local loadout = {}

		for _, v in ipairs(t52) do
			if t39.hotbarTools[v] and #loadout < 9 then
				local v669 = t53[v]

				if v669 and v649(v669) then
					loadout[#loadout + 1] = v669
				end
			end
		end

		if #loadout == 0 then
			return
		end

		local Loadout = v665.Tools.Loadout or {}
		local v671 = #Loadout == #loadout

		if v671 then
			for i, v in ipairs(loadout) do
				if Loadout[i] ~= v then
					v671 = false

					break
				end
			end
		end

		if not v671 then
			v665.Tools.Loadout = loadout
			pcall(function()
				t43.State.Profile:set(v665)
			end)
		end
	end

	v465(2, function()
		if not t43.found or not v541() then
			return
		end

		if t39.giveAll then
			for _, v in ipairs(t54) do
				v649(v)
			end
		end

		if next(t39.hotbarTools) then
			v664()
		end

		if t39.goldTools then
			v636(true)
			t38.goldOn = true
		elseif t38.goldOn then
			t38.goldOn = false
			v636(false)
		end
	end)

	local t56 = {
		"fireRate",
		"power",
		"range",
		"impulse",
		"blastRadius",
		"recoil",
		"cameraKick",
		"spread",
		"auto"
	}

	local function v677()
		if not t43.Tools then
			return
		end

		for _, v in ipairs(t54) do
			local v680 = t43.Tools[v]

			if type(v680) == "table" then
				local v681 = t38.toolOrig[v]

				if not v681 then
					v681 = {}

					for _, v2 in ipairs(t56) do
						v681[v2] = v680[v2]
					end

					t38.toolOrig[v] = v681
				end

				pcall(function()
					if v681.fireRate then
						v680.fireRate = v681.fireRate * t39.fireMult
					end

					if v681.power then
						v680.power = v681.power * t39.damageMult
					end

					if v681.range then
						v680.range = v681.range * t39.rangeMult
					end

					if v681.impulse then
						v680.impulse = v681.impulse * t39.impulseMult
					end

					if v681.blastRadius then
						v680.blastRadius = v681.blastRadius * t39.blastMult
					end

					v680.recoil = t39.noRecoil and 0 or v681.recoil
					v680.cameraKick = t39.noRecoil and 0 or v681.cameraKick

					if v681.spread ~= nil then
						v680.spread = t39.noSpread and 0 or v681.spread
					end

					v680.auto = t39.fullAuto and true or v681.auto
				end)
			end
		end
	end

	v637 = function()
		if not t43.Tools then
			return
		end

		for k, v in pairs(t38.toolOrig) do
			local v686 = t43.Tools[k]

			if type(v686) == "table" then
				pcall(function()
					for _, v2 in ipairs(t56) do
						v686[v2] = v[v2]
					end
				end)
			end
		end
	end

	local function v689()
		return t39.fireMult ~= 1 or t39.damageMult ~= 1 or t39.rangeMult ~= 1 or t39.impulseMult ~= 1 or t39.blastMult ~= 1 or t39.noRecoil or t39.noSpread or t39.fullAuto
	end

	v465(1, function()
		if not t43.Tools then
			return
		end

		if v689() then
			v677()

			return
		elseif next(t38.toolOrig) then
			v677()
		end
	end)
end

local t57 = {
	["Spawn Dummies"] = "SpawnMode",
	Launch = "LaunchMode",
	Explode = "ExplodeMode",
	Heal = "HealMode",
	Delete = "DeleteMode",
	["Place Barrels"] = "BarrelMode"
}
local t58 = {
	"Off",
	"Spawn Dummies",
	"Launch",
	"Explode",
	"Heal",
	"Delete",
	"Place Barrels"
}

local function v692(p196, p197)
	if t43.SandboxLink then
		pcall(t43.SandboxLink.set, p196, p197)
	end
end
local function v693(p198)
	if not t43.SandboxLink then
		return nil
	end

	local v694 = v461(t43.SandboxLink.value, p198)

	return v694 and v534(v694)
end
local function v695(p199)
	local v696 = p199 and t57[p199]

	v696 = v696 or nil

	for _, v in pairs(t57) do
		if v ~= v696 and v693(v) then
			v692(v, false)
		end
	end

	if v696 then
		v692(v696, true)
	end
end

local t59 = {
	freezeTime = "FreezeTime",
	slowMotion = "SlowMotion",
	freeCamera = "FreeCamera",
	grabMode = "GrabMode",
	fly = "Fly"
}

local function v700(p200)
	local function v701(p201)
		t39[p200] = p201
		v692(t59[p200], p201)
	end

	return v701
end

v465(0.5, function()
	if not t43.found then
		return
	end

	if t43.Untouchable then
		if t39.godMode then
			v461(t43.Untouchable.set, true)
			t38.godSet = true
		elseif t38.godSet then
			t38.godSet = false
			v461(t43.Untouchable.set, false)
		end
	end

	if t39.instantGetUp and t43.SelfRagdoll and v461(t43.SelfRagdoll.isDown) and not v461(t43.SelfRagdoll.isHeld) then
		v461(t43.SelfRagdoll.getUp)
	end

	if t43.CamShake then
		if t39.noShake then
			v461(t43.CamShake.setEnabled, false)
			t38.shakeOff = true
		elseif t38.shakeOff then
			t38.shakeOff = false
			v461(t43.CamShake.setEnabled, true)
		end
	end

	if t39.fly and v693("Fly") == false and v541() then
		v692("Fly", true)
	end
end)
v465(0.3, function()
	local v702 = v541()

	if not v702 then
		return
	end

	if t39.speedOn then
		if t43.Walk then
			v461(t43.Walk.setBase, t39.speed)
		elseif v702.WalkSpeed < t39.speed then
			v702.WalkSpeed = t39.speed
		end

		t38.walkSet = true
	elseif t38.walkSet then
		t38.walkSet = false

		local RunSpeed = v693("RunSpeed") or StarterPlayer.CharacterWalkSpeed

		if t43.Walk then
			v461(t43.Walk.setBase, RunSpeed)
		else
			v702.WalkSpeed = RunSpeed
		end
	end

	if t39.jumpOn then
		if not t38.jumpSaved then
			t38.jumpSaved = {
				use = v702.UseJumpPower,
				power = v702.JumpPower,
				height = v702.JumpHeight
			}
		end

		v702.UseJumpPower = true
		v702.JumpPower = t39.jump
	elseif t38.jumpSaved then
		local jumpSaved = t38.jumpSaved

		t38.jumpSaved = nil
		pcall(function()
			v702.UseJumpPower = jumpSaved.use
			v702.JumpPower = jumpSaved.power
			v702.JumpHeight = jumpSaved.height
		end)
	end
end)
v460(UserInputService.JumpRequest:Connect(function()
	if not t39.infiniteJump then
		return
	end

	local v705 = v541()

	if v705 and v705.Health > 0 then
		v705:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end))
v460(RunService.Stepped:Connect(function()
	local v706 = v540()

	if not v706 then
		return
	end

	if t39.noclip then
		for _, descendant in ipairs(v706:GetDescendants()) do
			if descendant:IsA("BasePart") and descendant.CanCollide then
				t38.noclipParts[descendant] = true
				descendant.CanCollide = false
			end
		end
	elseif next(t38.noclipParts) then
		for k in pairs(t38.noclipParts) do
			if k.Parent then
				k.CanCollide = true
			end
		end

		table.clear(t38.noclipParts)
	end
end))
v460(LocalPlayer.Idled:Connect(function()
	if not t38.antiAfk then
		return
	end

	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)
end))

local t60 = {
	TestGround = "Test Ground",
	Island = "Island",
	BuildingSite = "Building Site",
	CleanRoom = "Clean Room"
}
local t61 = {}
local t62 = {}

for _, v in ipairs({
	"TestGround",
	"Island",
	"BuildingSite",
	"CleanRoom"
}) do
	t61[t60[v]] = v
	t62[#t62 + 1] = t60[v]
end

local function v715()
	local MapClient = t43.MapClient and v461(t43.MapClient.current)
	local v717 = type(MapClient) == "table"

	return v717 and MapClient.key or nil
end

local t63 = {
	saved = nil
}

local function v719(p202)
	if p202 then
		if not t63.saved then
			t63.saved = {
				Brightness = Lighting.Brightness,
				ClockTime = Lighting.ClockTime,
				FogEnd = Lighting.FogEnd,
				GlobalShadows = Lighting.GlobalShadows,
				Ambient = Lighting.Ambient,
				OutdoorAmbient = Lighting.OutdoorAmbient
			}
		end

		Lighting.Brightness = 2
		Lighting.ClockTime = 14
		Lighting.FogEnd = 1000000
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(180, 180, 180)
		Lighting.OutdoorAmbient = Color3.fromRGB(180, 180, 180)
	elseif t63.saved then
		for k, v in pairs(t63.saved) do
			pcall(function()
				Lighting[k] = v
			end)
		end

		t63.saved = nil
	end
end

v465(1, function()
	if t39.fullBright then
		v719(true)
	end
end)

local v722, t64

do
	local function v724(p203)
		local parts = p203 and p203.rig and p203.rig.parts
		local UpperTorso = parts and (parts.UpperTorso or parts.LowerTorso)

		if UpperTorso and UpperTorso.Parent then
			return UpperTorso
		end

		return nil
	end
	local function v727(p204)
		local Tools = t43.Tools and t43.Tools[p204]

		return type(Tools) == "table" and Tools or nil
	end
	local function v729(p205, p206)
		if not v550(p205) then
			return
		end

		pcall(t43.DummyBody.credit, p205)
		t38.effectBusy = true
		pcall(t43.WorldBus.hit, p205, p206)
		t38.effectBusy = false
	end

	v722 = function(p207, p208)
		if not v550(p207) then
			return
		end

		local v730 = math.clamp(p208, 0.25, 4)

		v729(p207, {
			kind = "Scale",
			source = "Player",
			scale = v730,
			tool = v727("GrowthRay")
		})
		pcall(p207.rig.setSize, p207.rig, v730)
	end
	t64 = {
		Freeze = function(p209)
			v729(p209, {
				kind = "Frost",
				dt = 5,
				source = "Player",
				tool = v727("FreezeRay")
			})
		end,
		Shock = function(p210)
			local v731 = v724(p210)

			if not v731 then
				return
			end

			local LightningStaff = v727("LightningStaff") or v727("Taser")
			local v733 = v729
			local v734 = p210

			v733(v734, {
				kind = "Shock",
				source = "Player",
				noShove = true,
				power = LightningStaff and LightningStaff.power or 40,
				part = v731,
				pos = v731.Position,
				dir = Vector3.new(0, -1, 0),
				tool = LightningStaff
			})
		end,
		Burn = function(p211)
			local Flamethrower = v727("Flamethrower")

			for i = 1, 3 do
				v729(p211, {
					kind = "Burn",
					source = "Player",
					dt = 1,
					power = Flamethrower and Flamethrower.power or 20,
					tool = Flamethrower
				})
			end
		end,
		Infect = function(p212)
			local v737 = v724(p212)

			if not v737 then
				return
			end

			v729(p212, {
				power = 1,
				noShove = true,
				source = "Player",
				tool = v727("ZombieDart"),
				part = v737,
				pos = v737.Position,
				dir = -v737.CFrame.LookVector
			})
		end,
		Grow = function(p213)
			local v738 = v722

			v738(p213, (p213.rig.size or 1) * 1.6)
		end,
		Shrink = function(p214)
			v722(p214, (p214.rig.size or 1) * 0.6)
		end,
		Heal = function(p215)
			v729(p215, {
				kind = "Heal",
				amount = 100,
				source = "Player"
			})
		end,
		["Mend Bones"] = function(p216)
			v729(p216, {
				kind = "Mend",
				source = "Player",
				tool = v727("MedicineDart")
			})
		end,
		Explode = function(p217)
			local v739 = v724(p217)

			if v739 then
				pcall(t43.DummyBody.credit, p217)
				t38.effectBusy = true
				v584(v739.Position, 10)
				t38.effectBusy = false
			end
		end,
		Launch = function(p218)
			v566(p218)
		end,
		["Knock Out"] = function(p219)
			v461(t43.DummyBody.creditWorld)
			v560(p219)
		end
	}
end

local t65 = {
	"Freeze",
	"Shock",
	"Burn",
	"Infect",
	"Grow",
	"Shrink",
	"Heal",
	"Mend Bones"
}
local t66 = {
	"Explode",
	"Launch",
	"Knock Out",
	"Freeze",
	"Shock",
	"Burn",
	"Infect",
	"Grow",
	"Shrink"
}
local v742

do
	v742 = function(p220)
		local v743 = t64[p220]

		if not v743 then
			return 0
		end

		v461(t43.DummyBody.creditWorld)

		local n13 = 0

		for _, v in ipairs(table.clone(v548())) do
			if v550(v) then
				pcall(v743, v)
				n13 += 1
			end
		end

		return n13
	end
end

local function v747(p221)
	local v748 = v543()

	if not v748 then
		return
	end

	v461(t43.DummyBody.creditWorld)

	for _, v in ipairs(table.clone(v548())) do
		local v751 = v550(v) and v552(v)

		if v751 then
			local v752 = p221 and v748.Position - v751 or v751 - v748.Position
			local vector3 = Vector3.new(v752.X, 0, v752.Z)

			if vector3.Magnitude < 0.1 then
				vector3 = Vector3.new(0, 0, 1)
			end

			local v754 = p221 and 0.35 or 0.6
			local v755 = p221 and math.clamp(v752.Magnitude * 1.6, 40, 170) or 170

			pcall(t43.DummyBody.credit, v)
			pcall(t43.BodyKit.launch, v, (vector3.Unit + Vector3.new(0, v754, 0)).Unit * v755, 3)
		end
	end
end
local function v756()
	local v757 = v543()

	if not v757 or not t43.BodyKit then
		return
	end

	local t67 = {}

	for _, v in ipairs(table.clone(v548())) do
		if v550(v) and v.rig then
			pcall(t43.BodyKit.knock, v, 4)
			t67[#t67 + 1] = v
		end
	end

	for i, v in ipairs(t67) do
		local v763 = i / math.max(#t67, 1) * math.pi * 2

		pcall(t43.BodyKit.hold, v.rig, v757.Position + v757.CFrame.LookVector * 8 + Vector3.new(math.cos(v763) * 4, 2, math.sin(v763) * 4), 25, 80000)
	end

	task.delay(1.6, function()
		for _, v in ipairs(t67) do
			if v.rig and not t38.orbiting[v] then
				pcall(t43.BodyKit.stopHold, v.rig)
			end
		end
	end)
end

t38.orbiting = {}

local v766

do
	local n14 = 0

	v766 = function()
		for k in pairs(t38.orbiting) do
			if k.rig then
				pcall(t43.BodyKit.stopHold, k.rig)
			end
		end

		table.clear(t38.orbiting)
	end
	v460(RunService.Heartbeat:Connect(function(dt)
		if t39.orbit then
			if t43.found and t43.BodyKit then
				local v769 = v543()

				if not v769 then
					return
				end

				n14 += dt * t39.orbitSpeed * 0.1

				local t68 = {}

				for _, v in ipairs(v548()) do
					if v.rig and not v.rig.destroyed then
						t68[#t68 + 1] = v
					end
				end

				local now = os.clock()

				for i, v in ipairs(t68) do
					if not t38.orbiting[v] or now - t38.orbiting[v] > 6 then
						t38.orbiting[v] = now
						pcall(t43.DummyBody.credit, v)
						pcall(t43.BodyKit.knock, v, 8)
					end

					local v776 = n14 + i / #t68 * math.pi * 2

					pcall(t43.BodyKit.hold, v.rig, v769.Position + Vector3.new(math.cos(v776) * t39.orbitRadius, t39.orbitHeight, math.sin(v776) * t39.orbitRadius), 30, 90000)
				end

				for k in pairs(t38.orbiting) do
					if not table.find(t68, k) then
						t38.orbiting[k] = nil
					end
				end

				return
			end
		end

		if next(t38.orbiting) then
			v766()
		end
	end))
end

do
	local function v778(p222, p223)
		if not t38.effectBusy and t39.hitEffect then
			if type(p223) == "table" then
				if p223.source ~= "Player" then
					return
				end

				local kind = p223.kind or p223.tool and p223.tool.kind

				if kind == "Heal" or kind == "Mend" or kind == "Defib" or kind == "Scale" then
					return
				end

				local v780 = t64[t39.hitEffect]

				if not v780 then
					return
				end

				p222.neoxEffectAt = p222.neoxEffectAt or 0

				local now = os.clock()

				if now - p222.neoxEffectAt < 0.35 then
					return
				end

				if now - (t38.effectWindowAt or 0) > 0.5 then
					t38.effectWindowAt = now
					t38.effectCount = 0
				end

				if (t38.effectCount or 0) >= 6 then
					return
				end

				t38.effectCount = (t38.effectCount or 0) + 1
				p222.neoxEffectAt = now
				task.defer(function()
					t38.effectBusy = true
					pcall(v780, p222)
					t38.effectBusy = false
				end)

				return
			end
		end
	end
	local function v782()
		if t38.hitHooked or not t43.WorldBus or not t43.WorldBus.on then
			return
		end

		local ok, hitRemover = pcall(t43.WorldBus.on, "hit", v778)

		if ok then
			t38.hitHooked = true
			t38.hitRemover = hitRemover
		end
	end

	v465(1, function()
		if not t43.found then
			return
		end

		v782()

		if t39.autoRevive then
			if not t39.koFarm and v545() and not (v555() ~= 0 or v461(t43.MapClient.busy)) then
				v461(t43.MapClient.revive)
			end
		end
	end)
end

local t69 = {
	"Grey",
	"Blue",
	"Yellow",
	"Green",
	"White",
	"Black",
	"Purple",
	"Orange"
}
local t70 = {
	"Violet",
	"Indigo",
	"Teal",
	"Lime",
	"Amber",
	"Pink",
	"Ice",
	"Ink"
}
local t71 = {}
local t72, v789, v790, v791

do
	local t73 = {}

	for _, v in ipairs({
		"SandTan",
		"SteelBlue",
		"FrostWhite",
		"NightBlack",
		"DeepTeal",
		"MintGreen",
		"LavenderGray",
		"SkyBlue",
		"CopperBrown",
		"PlumPurple",
		"OceanBlue",
		"ChromeSilver",
		"AshGray",
		"SageGreen"
	}) do
		local v795 = v:gsub("(%l)(%u)", "%1 %2")

		t71[#t71 + 1] = v795
		t73[v795] = v
	end

	local t74 = {
		Realistic = "Man",
		Blocky = "Blocky",
		Robloxian = "Robloxian"
	}

	t72 = {
		"Realistic",
		"Blocky",
		"Robloxian"
	}
	v789 = function()
		if not t43.Looks or not t43.DummyBody then
			return
		end

		if not t39.outfit and not t39.skin then
			return
		end

		local v797, v798 = v461(t43.Looks.colors, t39.outfit or "Grey", t39.skin and t73[t39.skin] or nil)

		pcall(t43.Looks.set, v797, v798)
		pcall(t43.DummyBody.repaintAll)
		t38.looksKey = tostring(t39.outfit) .. "|" .. tostring(t39.skin)
	end
	v790 = function()
		if not t39.goo then
			return
		end

		if t43.FxMain then
			pcall(t43.FxMain.setGooColor, t39.goo)
		end

		if t43.Pool then
			pcall(t43.Pool.setGooColor)
		end

		t38.gooKey = t39.goo
	end
	v791 = function(p224)
		local bodyType = t39.bodyType and t74[t39.bodyType]

		if not bodyType or not t43.DummyManager then
			return
		end

		pcall(t43.DummyManager.setDefaultRig, bodyType)

		if p224 and t43.MapClient then
			v461(t43.MapClient.revive)
		end
	end
end

v465(3, function()
	if not t43.found then
		return
	end

	if t39.outfit or t39.skin then
		v789()
	end

	if t39.goo then
		v790()
	end

	if t39.bodyType then
		v791(false)
	end
end)

local t75 = {
	fighters = {
		mod = "Crowd",
		fn = "setFighter",
		setting = "Fighters"
	},
	brawl = {
		mod = "Crowd",
		fn = "setBrawl",
		setting = "Brawl"
	},
	armed = {
		mod = "Crowd",
		fn = "setArmed",
		setting = "Armed"
	},
	hurtsMe = {
		mod = "Crowd",
		fn = "setHurtsPlayer",
		setting = "HurtsMe"
	},
	spiderFree = {
		mod = "Animals",
		fn = "setSpiderFree",
		setting = "SpiderFree"
	},
	snakeFree = {
		mod = "Animals",
		fn = "setSnakeFree",
		setting = "SnakeFree"
	}
}
local v801

do
	local function v802(p225)
		local v803 = v535()

		return v803 and v803.Settings and v803.Settings[p225] == true or false
	end

	v801 = function(p226, p227)
		t39[p226] = p227

		local v804 = t75[p226]
		local v805 = v804 and t43[v804.mod]

		if not v805 or not v805[v804.fn] then
			return
		end

		pcall(v805[v804.fn], p227 or v802(v804.setting))
	end
end

do
	v465(3, function()
		if not t43.found then
			return
		end

		for k, v in pairs(t75) do
			local v808 = t43[v.mod]

			if t39[k] and v808 and v808[v.fn] then
				pcall(v808[v.fn], true)
			end
		end
	end)
end

local v809

do
	local t76 = {
		"DemolitionPack",
		"DummyWardrobe",
		"AllThrowables",
		"LabControls",
		"HeavyPack",
		"AllMelee",
		"AllGuns",
		"DoubleKOs",
		"AllPowers",
		"PlaguePack",
		"VIP",
		"MonsterTruck",
		"EndlessEvents",
		"BattleTank",
		"VehiclePack"
	}
	local t77 = {
		"Car",
		"MonsterTruck",
		"BattleTank",
		"LabControls",
		"Wardrobe",
		"DoubleKOs",
		"Endless",
		"Plague",
		"BarrelSpawn",
		"GoldTag"
	}

	t38.perksAdded = {
		Passes = {},
		Features = {}
	}
	v809 = function(p228)
		if not t43.State then
			return
		end

		local v812 = v534(t43.State.Session)

		if type(v812) ~= "table" then
			return
		end

		v812.Passes = v812.Passes or {}
		v812.Features = v812.Features or {}

		local v813 = false

		if p228 then
			for _, v in ipairs(t76) do
				if not v812.Passes[v] then
					v812.Passes[v] = true
					t38.perksAdded.Passes[v] = true
					v813 = true
				end
			end

			for _, v in ipairs(t77) do
				if not v812.Features[v] then
					v812.Features[v] = true
					t38.perksAdded.Features[v] = true
					v813 = true
				end
			end
		else
			for k in pairs(t38.perksAdded.Passes) do
				v812.Passes[k] = nil
				v813 = true
			end

			for k in pairs(t38.perksAdded.Features) do
				v812.Features[k] = nil
				v813 = true
			end

			table.clear(t38.perksAdded.Passes)
			table.clear(t38.perksAdded.Features)
		end

		if v813 then
			pcall(function()
				t43.State.Session:set(v812)
			end)
		end
	end
end

v465(3, function()
	if t39.freePerks and t43.found then
		v809(true)
	end
end)

local t78, v821

do
	local t79 = {
		Car = "Car",
		["Monster Truck"] = "MonsterTruck",
		["Battle Tank"] = "BattleTank"
	}

	t78 = {
		"Car",
		"Monster Truck",
		"Battle Tank"
	}
	v821 = function(p229)
		local v823 = p229 and t79[p229]

		if not v823 or not t43.Vehicles then
			return false, "Vehicles are not ready."
		end

		v809(true)

		if v461(t43.Vehicles.driving) then
			v461(t43.Vehicles.getOut)
			task.wait(0.4)
		end

		local v824 = v461(t43.Vehicles.getIn, v823)

		if not v824 and t43.Vehicles.backToPad then
			v461(t43.Vehicles.backToPad, v823, true)
			task.wait(0.6)
			v824 = v461(t43.Vehicles.getIn, v823)
		end

		if not t39.freePerks then
			task.delay(1, function()
				if not t39.freePerks then
					v809(false)
				end
			end)
		end

		if v824 then
			return true
		end

		return false, "That vehicle is not on this map."
	end
end

t38.ragdollOrig = nil

local v825

do
	v825 = function(p230)
		local SelfRagdoll = t43.SelfRagdoll

		if not SelfRagdoll then
			return
		end

		if p230 and not t38.ragdollOrig then
			t38.ragdollOrig = {
				knock = SelfRagdoll.knock,
				fall = SelfRagdoll.fall,
				throw = SelfRagdoll.throw
			}
			SelfRagdoll.knock = function()
				return "None"
			end
			SelfRagdoll.fall = function()
				return nil
			end
			SelfRagdoll.throw = function()
				return nil
			end
		elseif not p230 and t38.ragdollOrig then
			for k, v in pairs(t38.ragdollOrig) do
				SelfRagdoll[k] = v
			end

			t38.ragdollOrig = nil
		end
	end
end

do
	v465(0.2, function()
		if not t43.found then
			return
		end

		if t39.antiRagdoll and not t38.ragdollOrig then
			v825(true)
		end

		if not t39.antiRagdoll and t38.ragdollOrig then
			v825(false)
		end

		local v829 = v541()

		if not v829 then
			return
		end

		if t39.autoHeal and v829.Health > 0 and v829.Health < v829.MaxHealth then
			v829.Health = v829.MaxHealth

			if t43.Walk then
				v461(t43.Walk.setFactor, "Hurt", nil)
			end
		end

		if (t39.antiRagdoll or t39.instantGetUp) and t43.SelfRagdoll then
			if v461(t43.SelfRagdoll.isDown) and not v461(t43.SelfRagdoll.isHeld) then
				v461(t43.SelfRagdoll.getUp)
			end
		end
	end)
end

v460(RunService.Heartbeat:Connect(function()
	if not t39.antiFling then
		return
	end

	local v830 = v543()

	if not v830 or t39.fly or t43.Vehicles and v461(t43.Vehicles.driving) then
		return
	end

	local AssemblyLinearVelocity = v830.AssemblyLinearVelocity

	if Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude > 90 or AssemblyLinearVelocity.Y > 120 then
		v830.AssemblyLinearVelocity = Vector3.new(0, math.min(AssemblyLinearVelocity.Y, 0), 0)
		v830.AssemblyAngularVelocity = Vector3.zero
	end
end))

local t80 = {
	part = nil,
	back = nil
}
local v833

do
	v833 = function(p231)
		local v834 = v543()

		if p231 then
			if not v834 then
				return
			end

			t80.back = t80.back or v834.CFrame

			if not t80.part or not t80.part.Parent then
				local Part = Instance.new("Part")

				Part.Name = "NeoxSkyPlatform"
				Part.Anchored = true
				Part.Size = Vector3.new(60, 2, 60)
				Part.Material = Enum.Material.SmoothPlastic
				Part.Color = Color3.fromRGB(110, 80, 220)
				Part.Transparency = 0.35
				Part.Parent = Workspace
				t80.part = Part
			end

			local Position = t80.back.Position

			t80.part.CFrame = CFrame.new(Position.X, Position.Y + t39.skyHeight, Position.Z)

			local v837 = v540()

			if v837 then
				v837:PivotTo(CFrame.new(t80.part.Position + Vector3.new(0, 5, 0)))
			end
		else
			if t80.part then
				pcall(function()
					t80.part:Destroy()
				end)
			end

			t80.part = nil

			if t80.back and v834 then
				local v838 = v540()

				if v838 then
					v838:PivotTo(t80.back + Vector3.new(0, 3, 0))
				end
			end

			t80.back = nil
		end
	end
end

v465(0.5, function()
	local v839 = v541()

	if not v839 then
		return
	end

	if t39.hipOn then
		if t38.hipSaved == nil then
			t38.hipSaved = v839.HipHeight
		end

		v839.HipHeight = t39.hip
	elseif t38.hipSaved ~= nil then
		v839.HipHeight = t38.hipSaved
		t38.hipSaved = nil
	end
end)

local t81, v841, v842

do
	local t82 = {
		items = {}
	}
	local t83 = {
		Purple = Color3.fromRGB(150, 90, 255),
		Red = Color3.fromRGB(255, 60, 60),
		Blue = Color3.fromRGB(70, 150, 255),
		Green = Color3.fromRGB(80, 230, 120),
		Gold = Color3.fromRGB(255, 200, 60),
		White = Color3.fromRGB(240, 240, 255),
		Pink = Color3.fromRGB(255, 110, 200),
		Cyan = Color3.fromRGB(60, 230, 230)
	}

	t81 = {
		"Purple",
		"Red",
		"Blue",
		"Green",
		"Gold",
		"White",
		"Pink",
		"Cyan"
	}

	local function v845()
		local v846, v847, v848 = ipairs(t82.items)
		local v849 = geniter(v846, v847, v848)
		local v850 = table.pack(v849())

		if v850[1] then
			local v851 = v850[3]

			while true do
				pcall(function()
					v851:Destroy()
				end)

				local v852 = table.pack(v849())

				if v852[1] then
					v851 = v852[3]
				else
					break
				end
			end
		end

		table.clear(t82.items)
		t82.char = nil
	end

	v465(1, function()
		local v853 = v540()
		local v854 = v543()

		if not t39.aura or not v853 or not v854 then
			if #t82.items > 0 then
				v845()
			end

			return
		end

		local Purple = t83[t39.auraColor or "Purple"] or t83.Purple

		if t82.char ~= v853 or t82.color ~= Purple or #t82.items == 0 then
			v845()
			t82.char = v853
			t82.color = Purple

			local Highlight = Instance.new("Highlight")

			Highlight.FillColor = Purple
			Highlight.OutlineColor = Purple
			Highlight.FillTransparency = 0.75
			Highlight.OutlineTransparency = 0
			Highlight.Adornee = v853
			Highlight.Parent = v853

			local PointLight = Instance.new("PointLight")

			PointLight.Color = Purple
			PointLight.Range = 14
			PointLight.Brightness = 2.5
			PointLight.Parent = v854

			local Attachment = Instance.new("Attachment")

			Attachment.Parent = v854

			local ParticleEmitter = Instance.new("ParticleEmitter")

			ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			ParticleEmitter.Color = ColorSequence.new(Purple)
			ParticleEmitter.LightEmission = 1
			ParticleEmitter.Rate = 30
			ParticleEmitter.Lifetime = NumberRange.new(0.8, 1.4)
			ParticleEmitter.Speed = NumberRange.new(1.5, 3)
			ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
			ParticleEmitter.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.5),
				NumberSequenceKeypoint.new(1, 0)
			})
			ParticleEmitter.Parent = Attachment
			t82.items = {
				Highlight,
				PointLight,
				Attachment
			}
		end
	end)
	v841 = function(p232)
		local v860 = v540()

		if v860 then
			if p232 then
				v860:PivotTo(p232 + Vector3.new(0, 4, 0))

				local v861 = v543()

				if v861 then
					v861.AssemblyLinearVelocity = Vector3.zero
				end

				return true
			end
		end

		return false
	end

	local function v862(p233)
		local v863 = tostring(p233):gsub("^toy_", ""):gsub("_", " "):gsub("(%l)(%u)", "%1 %2")

		return (v863:gsub("(%a)([%w]*)", function(p234, p235)
			return p234:upper() .. p235
		end))
	end

	v842 = function()
		local t84 = {}
		local t85 = {}
		local v866 = v715()
		local Map = v866 and Workspace:FindFirstChild("Map")
		local v868 = Map and Map:FindFirstChild(v866)

		if t43.MapClient and v461(t43.MapClient.current) then
			t84[#t84 + 1] = "Spawn"
			t85.Spawn = "spawn"
		end

		if v868 then
			for _, v in ipairs({
				"Toys",
				"Hazards"
			}) do
				local v871 = v868:FindFirstChild(v)

				if v871 then
					for _, child in ipairs(v871:GetChildren()) do
						local v874 = v862(child.Name)

						if not t85[v874] then
							t84[#t84 + 1] = v874
							t85[v874] = child
						end
					end
				end
			end
		end

		return t84, t85
	end

	local function v875()
		local t86 = {}

		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer then
				t86[#t86 + 1] = player.DisplayName .. " (@" .. player.Name .. ")"
			end
		end

		table.sort(t86)

		return t86
	end
	local function v879(p236)
		if not p236 then
			return nil
		end

		local match = p236:match("%(@(.-)%)$")

		return match and Players:FindFirstChild(match) or nil
	end

	local mouse = LocalPlayer:GetMouse()

	v460(UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed or not t39.clickTp then
			return
		end

		if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end

		if not UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and not UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
			return
		end

		local Hit = mouse.Hit

		if Hit then
			v841(CFrame.new(Hit.Position))
		end
	end))
	t38.promptSaved = {}
	v465(2, function()
		if t39.instantInteract then
			for _, descendant in ipairs(Workspace:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") and descendant.HoldDuration > 0 then
					t38.promptSaved[descendant] = descendant.HoldDuration
					descendant.HoldDuration = 0
				end
			end
		elseif next(t38.promptSaved) then
			for k, v in pairs(t38.promptSaved) do
				if k.Parent then
					k.HoldDuration = v
				end
			end

			table.clear(t38.promptSaved)
		end
	end)

	local TeleportService = game:GetService("TeleportService")
	local HttpService = game:GetService("HttpService")

	local function v889(p237)
		local v890 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, p237)
		local ok, result = pcall(function()
			return game:HttpGet(v890)
		end)

		if not ok then
			return {}
		end

		local ok2, result2 = pcall(function()
			return HttpService:JSONDecode(result)
		end)

		if ok2 and type(result2) == "table" and type(result2.data) == "table" then
			return result2.data
		end

		return {}
	end
	local function v895(p238)
		pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, p238, LocalPlayer)
		end)
	end
	local function v896(p239)
		local v897 = v889(p239 and "Asc" or "Desc")
		local t87 = {}

		for _, v in ipairs(v897) do
			if v.id ~= game.JobId then
				if (v.playing or 0) < (v.maxPlayers or 0) then
					if p239 then
						if not ((v.playing or 0) > 0) then
							continue
						end
					end

					t87[#t87 + 1] = v
				end
			end
		end

		if #t87 == 0 then
			return false
		end

		v895((p239 and t87[1] or t87[math.random(1, #t87)]).id)

		return true
	end
	local function v901()
		if #Players:GetPlayers() <= 1 then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		else
			v895(game.JobId)
		end
	end
	local function v902(p240)
		pcall(function()
			RunService:Set3dRenderingEnabled(not p240)
		end)
	end
	local function v903(p241)
		local setfpscap_ = type(setfpscap) == "function" and setfpscap or nil

		if not setfpscap_ then
			return false
		end

		pcall(setfpscap_, p241)

		return true
	end
	local function v905()
		local v906 = v535()

		return v906 and tonumber(v906.KOs) or nil
	end

	v465(2, function()
		if t38.startKOs == nil and v905() then
			t38.startKOs = v905()
		end
	end)

	local function v907()
		if not t43.State then
			return nil
		end

		local v908 = v534(t43.State.Goal)

		if type(v908) == "table" then
			return v461(t43.State.stepName, v908) or v908.Name or v908.Key, v908.KOs
		end

		return nil
	end
	local function v909()
		local function v910()
			if t43.found then
				return v467("Engine", "Hooked", "good")
			end

			return v467("Engine", "Hooking game modules...", "warn")
		end
		local function v911()
			local v912 = v715()

			if v912 then
				return v467("Map", t60[v912] or v912, "info")
			end

			return nil
		end
		local function v913()
			if not t43.found then
				return nil
			end

			local v914, v915 = v555()

			return v467("Dummies", v914 .. " standing / " .. v915 .. " total", "muted")
		end
		local function v916()
			local v917 = v905()

			if not v917 then
				return nil
			end

			local v918 = t38.startKOs and v917 - t38.startKOs or 0

			return v467("Total KOs", v479(v917) .. "  (+" .. v479(v918) .. " this session)", "money")
		end
		local function v919()
			local v920, v921 = v907()

			if not v920 then
				return nil
			end

			local v922 = v905() or 0
			local v923 = v921 and math.max(0, v921 - v922) or nil

			return v467("Next Unlock", tostring(v920) .. (v923 and "  (" .. v479(v923) .. " KOs left)" or ""), "warn")
		end
		local function v924()
			if not t39.koFarm and t38.farmCycles == 0 then
				return nil
			end

			return v467("KO Farm", v479(t38.farmKills) .. " knocked out in " .. t38.farmCycles .. " rounds", t39.koFarm and "good" or "muted")
		end
		local function v925()
			if not t43.EventRunner then
				return nil
			end

			local v926 = v461(t43.EventRunner.active)
			local v927 = v461(t43.EventRunner.queued) or 0

			if not v926 and v927 == 0 then
				return nil
			end

			return v467("Event", (v926 and (t47[v926] or v926) or "Starting") .. (v927 > 0 and "  (+" .. v927 .. " queued)" or ""), "info")
		end
		local function v928()
			local lastReply = t38.lastReply

			if not lastReply or os.clock() - lastReply.at > 20 then
				return nil
			end

			local v930 = v467
			local s4 = "Server"
			local name = lastReply.name
			local v933 = lastReply.ok and "OK"

			if not v933 then
				v933 = tostring(lastReply.code or "Refused")
			end

			return v930(s4, name .. ": " .. v933, lastReply.ok and "good" or "bad")
		end

		return v470({
			v910,
			v911,
			v913,
			v916,
			v919,
			v924,
			v925,
			v928,
			function()
				return v467("Time", v477(os.clock() - t38.startAt), "muted")
			end
		})
	end
	local function v934()
		local Window = NX.Window

		return Window ~= nil and Window.Closed ~= true
	end
	local function v936(p242, p243)
		local t88 = {
			busy = false,
			at = 0,
			shown = nil,
			run = 0
		}

		local function v938()
			if t88.busy then
				if os.clock() - t88.at < 4 then
					return
				end
			end

			local now = os.clock()

			t88.busy = true
			t88.at = now
			t88.run += 1

			local run = t88.run

			task.spawn(function()
				local v941 = v461(p243)

				if run ~= t88.run then
					return
				end

				t88.busy = false

				if type(v941) == "string" and v941 ~= t88.shown then
					t88.shown = v941
					pcall(function()
						p242:SetText(v941)
					end)
				end
			end)
		end

		task.spawn(function()
			task.wait(0.2)
			v938()

			while t38.alive do
				task.wait(1)

				if v934() or not t88.shown then
					v938()
				end
			end
		end)
	end
	local function v942()
		t38.alive = false
		t39.koFarm = false
		t39.eventLoop = false
		t39.dummyAura = false
		t39.orbit = false
		t39.hitEffect = nil
		v637()

		if t38.goldOn then
			pcall(v636, false)
		end

		v634()

		if t38.godSet and t43.Untouchable then
			v461(t43.Untouchable.set, false)
		end

		if t38.shakeOff and t43.CamShake then
			v461(t43.CamShake.setEnabled, true)
		end

		if t38.frozeDummies and t43.DummyManager then
			v461(t43.DummyManager.setFrozen, false)
		end

		if t38.gravitySaved ~= nil and t43.DummyManager then
			v461(t43.DummyManager.setGravity, t38.gravitySaved)
		end

		if t43.SandboxLink then
			for k, v in pairs(t59) do
				if t39[k] then
					v692(v, false)
				end
			end

			if t39.clickMode then
				v695(nil)
			end
		end

		local v945 = v541()

		if v945 then
			if t38.walkSet then
				local RunSpeed = v693("RunSpeed") or StarterPlayer.CharacterWalkSpeed

				if t43.Walk then
					v461(t43.Walk.setBase, RunSpeed)
				else
					v945.WalkSpeed = RunSpeed
				end
			end

			if t38.jumpSaved then
				pcall(function()
					v945.UseJumpPower = t38.jumpSaved.use
					v945.JumpPower = t38.jumpSaved.power
					v945.JumpHeight = t38.jumpSaved.height
				end)
			end
		end

		for k in pairs(t38.noclipParts) do
			if k.Parent then
				k.CanCollide = true
			end
		end

		pcall(v719, false)
		pcall(v766)

		if t38.hitRemover then
			pcall(t38.hitRemover)
		end

		pcall(v825, false)

		if next(t38.perksAdded.Passes) or next(t38.perksAdded.Features) then
			pcall(v809, false)
		end

		if t80.part then
			pcall(function()
				t80.part:Destroy()
			end)
		end

		pcall(v845)

		for k, v in pairs(t38.promptSaved) do
			if k.Parent then
				pcall(function()
					k.HoldDuration = v
				end)
			end
		end

		if t39.noRender then
			v902(false)
		end

		for k in pairs(t75) do
			if t39[k] then
				pcall(v801, k, false)
			end
		end

		local v951 = v541()

		if v951 and t38.hipSaved ~= nil then
			v951.HipHeight = t38.hipSaved
		end

		for _, v in ipairs(t40) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(t40)
	end

	local v954 = v466("Updating...", "muted")

	local function v955(p244, p245, p246)
		local v956 = NX.card(p244, p245)
		local ok, result = pcall(p246, v956)

		if not ok then
			warn("[NEOX HUB] " .. p244 .. "/" .. p245 .. ": " .. tostring(result))
			pcall(function()
				v956:AddParagraph({
					Title = "This section hit an error",
					Content = tostring(result)
				})
			end)
		end
	end
	local function v959(p247)
		local function v960(p248)
			t39[p247] = p248
		end

		return v960
	end
	local function v961(p249)
		local function v962(p250)
			local v963 = p249

			t39[v963] = type(p250) == "table" and p250 or {}
		end

		return v962
	end
	local function v964()
		if t43.found then
			return true
		end

		NX.notify("Engine", "The game is still loading. Try again in a moment.", 3)

		return false
	end
	local function v965()
		v955("Farm", "Status", function(p251)
			v936(p251:AddParagraph({
				Title = "Live",
				Content = v954
			}), v909)
		end)
		v955("Farm", "KO Farm", function(p252)
			p252:AddToggle("KoFarm", {
				Text = "Auto KO Farm",
				Callback = v959("koFarm")
			})
			p252:AddSlider("FarmDelay", {
				Text = "Seconds Between Rounds",
				Min = 1,
				Max = 15,
				Default = 3,
				Callback = v959("farmDelay")
			})
			p252:AddToggle("FillDummies", {
				Text = "Fill The Map With Dummies Each Round",
				Callback = v959("fillDummies")
			})
			p252:AddToggle("AutoRevive", {
				Text = "Auto Revive When All Dummies Are Down",
				Callback = v959("autoRevive")
			})
		end)
		v955("Rewards", "Daily", function(p253)
			p253:AddToggle("AutoDaily", {
				Text = "Auto Complete And Claim Daily Tests",
				Callback = v959("autoDaily")
			})
			p253:AddToggle("AutoCalendar", {
				Text = "Auto Claim Calendar Reward",
				Callback = v959("autoCalendar")
			})
			p253:AddToggle("AutoGifts", {
				Text = "Auto Claim Playtime Gifts",
				Callback = v959("autoGifts")
			})
			p253:AddToggle("AutoFreeEvent", {
				Text = "Auto Use Free Daily Event",
				Callback = v959("autoFreeEvent")
			})
			p253:AddButton({
				Text = "Claim Group Reward",
				Func = function()
					if not v964() then
						return
					end

					task.spawn(function()
						local ClaimGroupReward = v537("ClaimGroupReward")
						local notify = NX.notify
						local s5 = "Group Reward"
						local v969 = ClaimGroupReward.ok and "Claimed."

						if not v969 then
							v969 = "Not claimed: " .. tostring(ClaimGroupReward.code or "join the group first")
						end

						notify(s5, v969, 3)
					end)
				end
			})
		end)
		v955("Rewards", "Stunt Book", function(p254)
			p254:AddToggle("AutoStickers", {
				Text = "Auto Collect All Stickers",
				Callback = v959("autoStickers")
			})
			p254:AddButton({
				Text = "Collect Missing Stickers Now",
				Func = function()
					if not v964() then
						return
					end

					task.spawn(function()
						table.clear(t38.stickersSent)

						local v970 = v602(true)

						NX.notify("Stunt Book", v970 > 0 and "Sent " .. v970 .. " stickers." or "No missing stickers.", 3)
					end)
				end
			})
		end)
		v955("Events", "Events", function(p255)
			p255:AddDropdown("EventPick", {
				Text = "Event",
				Values = t49,
				Callback = function(p256)
					t39.eventPick = p256
				end
			})
			p255:AddButton({
				Text = "Start Event",
				Func = function()
					if not v964() then
						return
					end

					local eventPick = t39.eventPick and t48[t39.eventPick]

					if not eventPick then
						NX.notify("Events", "Pick an event first.", 3)

						return
					end

					if not v595(eventPick) then
						NX.notify("Events", "Too many events waiting.", 3)
					end
				end
			})
			p255:AddButton({
				Text = "Start Random Event",
				Func = function()
					if not v964() then
						return
					end

					v595(t46[math.random(1, #t46)])
				end
			})
			p255:AddButton({
				Text = "Start Every Event",
				Func = function()
					if not v964() then
						return
					end

					for _, v in ipairs(t46) do
						v595(v)
					end
				end
			})
			p255:AddButton({
				Text = "Stop Current Event",
				Func = function()
					if t43.EventRunner then
						v461(t43.EventRunner.stop)
					end
				end
			})
		end)
		v955("Events", "Event Loop", function(p257)
			p257:AddToggle("EventLoop", {
				Text = "Auto Event Loop",
				Callback = v959("eventLoop")
			})
			p257:AddDropdown("LoopEvents", {
				Text = "Loop These Events (Empty = All)",
				Values = t49,
				Multi = true,
				Callback = v961("loopEvents")
			})
		end)
		v955("Tools", "Arsenal", function(p258)
			p258:AddToggle("GiveAll", {
				Text = "Unlock All Tools",
				Callback = function(p259)
					t39.giveAll = p259

					if not p259 then
						v634()
					end
				end
			})
			p258:AddDropdown("ToolPick", {
				Text = "Tool",
				Values = t52,
				Callback = function(p260)
					t39.toolPick = p260
				end
			})

			local function v974()
				if not v964() then
					return
				end

				local toolPick = t39.toolPick and t53[t39.toolPick]

				if not toolPick then
					NX.notify("Tools", "Pick a tool first.", 3)

					return
				end

				if not v635(toolPick) then
					NX.notify("Tools", "Could not equip that tool right now.", 3)
				end
			end

			p258:AddButton({
				Text = "Hold Selected Tool",
				Func = v974
			})
			p258:AddDropdown("HotbarTools", {
				Text = "Hotbar Tools (Up To 9)",
				Values = t52,
				Multi = true,
				Callback = v961("hotbarTools")
			})
			p258:AddToggle("GoldTools", {
				Text = "Gold Tools",
				Callback = v959("goldTools")
			})
		end)
		v955("Tool Mods", "Tool Mods", function(p261)
			p261:AddSlider("DamageMult", {
				Text = "Tool Power Multiplier",
				Min = 1,
				Max = 10,
				Default = 1,
				Rounding = 1,
				Callback = v959("damageMult")
			})
			p261:AddSlider("FireMult", {
				Text = "Fire Rate Multiplier",
				Min = 1,
				Max = 10,
				Default = 1,
				Rounding = 1,
				Callback = v959("fireMult")
			})
			p261:AddSlider("RangeMult", {
				Text = "Range Multiplier",
				Min = 1,
				Max = 5,
				Default = 1,
				Rounding = 1,
				Callback = v959("rangeMult")
			})
			p261:AddSlider("ImpulseMult", {
				Text = "Knockback Multiplier",
				Min = 1,
				Max = 10,
				Default = 1,
				Rounding = 1,
				Callback = v959("impulseMult")
			})
			p261:AddSlider("BlastMult", {
				Text = "Blast Size Multiplier",
				Min = 1,
				Max = 5,
				Default = 1,
				Rounding = 1,
				Callback = v959("blastMult")
			})
			p261:AddToggle("NoRecoil", {
				Text = "No Recoil",
				Callback = v959("noRecoil")
			})
			p261:AddToggle("NoSpread", {
				Text = "No Spread",
				Callback = v959("noSpread")
			})
			p261:AddToggle("FullAuto", {
				Text = "Full Auto (Hold To Fire)",
				Callback = v959("fullAuto")
			})
		end)
		v955("Hit Effects", "On Hit Effects", function(p262)
			local t89 = { "Off" }

			for _, v in ipairs(t66) do
				t89[#t89 + 1] = v
			end

			p262:AddDropdown("HitEffect", {
				Text = "Every Hit Also Does",
				Values = t89,
				Callback = function(p263)
					if p263 == "Off" then
						p263 = nil
					end

					t39.hitEffect = p263
				end
			})
		end)
		v955("Dummies", "Dummy Actions", function(p264)
			p264:AddButton({
				Text = "Knock Out All",
				Func = function()
					if not v964() then
						return
					end

					NX.notify("Dummies", v561() .. " dummies knocked out.", 3)
				end
			})
			p264:AddButton({
				Text = "Revive All",
				Func = function()
					if not v964() then
						return
					end

					v461(t43.MapClient.revive)
				end
			})
			p264:AddButton({
				Text = "Launch All",
				Func = function()
					if not v964() then
						return
					end

					v461(t43.DummyBody.creditWorld)

					for _, v in ipairs(table.clone(v548())) do
						v566(v)
					end
				end
			})
			p264:AddButton({
				Text = "Push All Away",
				Func = function()
					if v964() then
						v747(false)
					end
				end
			})
			p264:AddButton({
				Text = "Pull All To Me",
				Func = function()
					if v964() then
						v747(true)
					end
				end
			})
			p264:AddButton({
				Text = "Bring All To Me",
				Func = function()
					if v964() then
						v756()
					end
				end
			})
			p264:AddButton({
				Text = "Blast All",
				Func = function()
					if not v964() then
						return
					end

					task.spawn(function()
						for _, v in ipairs(table.clone(v548())) do
							if v550(v) then
								pcall(t64.Explode, v)
								task.wait(0.05)
							end
						end
					end)
				end
			})
			p264:AddButton({
				Text = "Ragdoll All",
				Func = function()
					if not v964() then
						return
					end

					for _, v in ipairs(table.clone(v548())) do
						v565(v, 6)
					end
				end
			})
			p264:AddButton({
				Text = "Delete All",
				Func = function()
					if not v964() then
						return
					end

					for _, v in ipairs(table.clone(v548())) do
						pcall(t43.BodyKit.remove, v)
					end
				end
			})
		end)
		v955("Dummies", "Spawn", function(p265)
			p265:AddSlider("SpawnCount", {
				Text = "Dummies To Spawn",
				Min = 1,
				Max = 44,
				Default = 10,
				Callback = v959("spawnCount")
			})
			p265:AddButton({
				Text = "Spawn Dummies Around Me",
				Func = function()
					if not v964() then
						return
					end

					task.spawn(function()
						local v987 = v567(t39.spawnCount)

						NX.notify("Dummies", v987 > 0 and "Spawned " .. v987 .. " dummies." or "No room for more dummies.", 3)
					end)
				end
			})
			p265:AddToggle("FreezeDummies", {
				Text = "Freeze All In Place",
				Callback = v959("freezeDummies")
			})
		end)
		v955("Dummies", "Behaviour", function(p266)
			p266:AddToggle("Fighters", {
				Text = "Dummies Come At You",
				Callback = function(p267)
					v801("fighters", p267)
				end
			})
			p266:AddToggle("Brawl", {
				Text = "Dummies Fight Each Other",
				Callback = function(p268)
					v801("brawl", p268)
				end
			})
			p266:AddToggle("Armed", {
				Text = "Armed Dummies",
				Callback = function(p269)
					v801("armed", p269)
				end
			})
			p266:AddToggle("HurtsMe", {
				Text = "Dummies Can Hurt Me",
				Callback = function(p270)
					v801("hurtsMe", p270)
				end
			})
			p266:AddToggle("SpiderFree", {
				Text = "Release The Spider",
				Callback = function(p271)
					v801("spiderFree", p271)
				end
			})
			p266:AddToggle("SnakeFree", {
				Text = "Release The Snake",
				Callback = function(p272)
					v801("snakeFree", p272)
				end
			})
		end)
		v955("Powers", "Powers", function(p273)
			p273:AddDropdown("PowerPick", {
				Text = "Power",
				Values = t65,
				Callback = function(p274)
					t39.powerPick = p274
				end
			})
			p273:AddButton({
				Text = "Use On All Dummies",
				Func = function()
					if not v964() then
						return
					end

					if not t39.powerPick then
						NX.notify("Powers", "Pick a power first.", 3)

						return
					end

					NX.notify("Powers", t39.powerPick .. " used on " .. v742(t39.powerPick) .. " dummies.", 3)
				end
			})
			p273:AddButton({
				Text = "Freeze All",
				Func = function()
					if v964() then
						v742("Freeze")
					end
				end
			})
			p273:AddButton({
				Text = "Shock All",
				Func = function()
					if v964() then
						v742("Shock")
					end
				end
			})
			p273:AddButton({
				Text = "Burn All",
				Func = function()
					if v964() then
						v742("Burn")
					end
				end
			})
			p273:AddButton({
				Text = "Infect All",
				Func = function()
					if v964() then
						v742("Infect")
					end
				end
			})

			local function v988()
				if v964() then
					v742("Heal")
				end
			end

			p273:AddButton({
				Text = "Heal All",
				Func = v988
			})
			p273:AddButton({
				Text = "Mend All Bones",
				Func = function()
					if v964() then
						v742("Mend Bones")
					end
				end
			})
		end)
		v955("Powers", "Size", function(p275)
			p275:AddButton({
				Text = "Grow All",
				Func = function()
					if v964() then
						v742("Grow")
					end
				end
			})
			p275:AddButton({
				Text = "Shrink All",
				Func = function()
					if v964() then
						v742("Shrink")
					end
				end
			})
			p275:AddSlider("SizeValue", {
				Text = "Exact Size",
				Min = 0.25,
				Max = 4,
				Default = 2,
				Rounding = 2,
				Callback = v959("sizeValue")
			})
			p275:AddButton({
				Text = "Set All To Exact Size",
				Func = function()
					if not v964() then
						return
					end

					for _, v in ipairs(table.clone(v548())) do
						v722(v, t39.sizeValue)
					end
				end
			})
		end)
		v955("Aura", "Dummy Aura", function(p276)
			p276:AddToggle("DummyAura", {
				Text = "Dummy Aura",
				Callback = v959("dummyAura")
			})
			p276:AddDropdown("AuraAction", {
				Text = "Aura Does",
				Values = {
					"Knock Out",
					"Kill",
					"Launch"
				},
				Callback = function(p277)
					local v991 = p277

					t39.auraAction = v991 or "Knock Out"
				end
			})
			p276:AddSlider("AuraRadius", {
				Text = "Aura Radius (studs)",
				Min = 5,
				Max = 120,
				Default = 25,
				Callback = v959("auraRadius")
			})
		end)
		v955("Aura", "Orbit Me", function(p278)
			p278:AddToggle("Orbit", {
				Text = "Dummies Orbit Me",
				Callback = v959("orbit")
			})
			p278:AddSlider("OrbitRadius", {
				Text = "Orbit Radius",
				Min = 4,
				Max = 60,
				Default = 12,
				Callback = v959("orbitRadius")
			})
			p278:AddSlider("OrbitHeight", {
				Text = "Orbit Height",
				Min = -5,
				Max = 40,
				Default = 4,
				Callback = v959("orbitHeight")
			})
			p278:AddSlider("OrbitSpeed", {
				Text = "Orbit Speed",
				Min = 1,
				Max = 100,
				Default = 20,
				Callback = v959("orbitSpeed")
			})
		end)
		v955("Wardrobe", "Dummy Looks", function(p279)
			p279:AddDropdown("BodyType", {
				Text = "Body Type (New Dummies)",
				Values = t72,
				Callback = function(p280)
					t39.bodyType = p280

					if p280 and t43.found then
						v791(true)
					end
				end
			})
			p279:AddDropdown("Outfit", {
				Text = "Outfit",
				Values = t69,
				Callback = function(p281)
					t39.outfit = p281

					if t43.found then
						v789()
					end
				end
			})
			p279:AddDropdown("Skin", {
				Text = "Skin",
				Values = t71,
				Callback = function(p282)
					t39.skin = p282

					if t43.found then
						v789()
					end
				end
			})
			p279:AddDropdown("Goo", {
				Text = "Goo Color",
				Values = t70,
				Callback = function(p283)
					t39.goo = p283

					if t43.found then
						v790()
					end
				end
			})
		end)
		v955("Lab", "Lab Controls", function(p284)
			p284:AddDropdown("ClickMode", {
				Text = "Click Mode",
				Values = t58,
				Callback = function(p285)
					if p285 == "Off" then
						p285 = nil
					end

					t39.clickMode = p285

					if t43.found then
						v695(p285)
					end
				end
			})
			p284:AddToggle("FreezeTime", {
				Text = "Stop Time",
				Callback = v700("freezeTime")
			})
			p284:AddToggle("SlowMotion", {
				Text = "Slow Motion",
				Callback = v700("slowMotion")
			})
			p284:AddToggle("FreeCamera", {
				Text = "Free Camera",
				Callback = v700("freeCamera")
			})
			p284:AddToggle("GrabMode", {
				Text = "Grab With Tool Out",
				Callback = v700("grabMode")
			})
		end)
		v955("Lab", "Gravity", function(p286)
			p286:AddToggle("CustomGravity", {
				Text = "Custom Gravity",
				Callback = v959("customGravity")
			})
			p286:AddSlider("Gravity", {
				Text = "Gravity",
				Min = 5,
				Max = 300,
				Default = 60,
				Callback = v959("gravity")
			})
		end)
		v955("Perks", "Free Pass Perks", function(p287)
			p287:AddToggle("FreePerks", {
				Text = "Unlock All Gamepass Perks",
				Callback = function(p288)
					t39.freePerks = p288

					if t43.found then
						v809(p288)
					end
				end
			})
		end)
		v955("Perks", "Vehicles", function(p289)
			p289:AddDropdown("VehiclePick", {
				Text = "Vehicle",
				Values = t78,
				Callback = function(p290)
					t39.vehiclePick = p290
				end
			})
			p289:AddButton({
				Text = "Drive Vehicle",
				Func = function()
					if not v964() then
						return
					end

					if not t39.vehiclePick then
						NX.notify("Vehicles", "Pick a vehicle first.", 3)

						return
					end

					task.spawn(function()
						local v992, v993 = v821(t39.vehiclePick)

						if not v992 then
							NX.notify("Vehicles", v993 or "Could not get in.", 3)
						end
					end)
				end
			})
			p289:AddButton({
				Text = "Get Out",
				Func = function()
					if t43.Vehicles then
						v461(t43.Vehicles.getOut)
					end
				end
			})
		end)
		v955("Player", "Movement", function(p291)
			p291:AddToggle("SpeedOn", {
				Text = "Walk Speed",
				Callback = v959("speedOn")
			})
			p291:AddSlider("Speed", {
				Text = "Speed",
				Min = 16,
				Max = 200,
				Default = 40,
				Callback = v959("speed")
			})
			p291:AddToggle("JumpOn", {
				Text = "Jump Power",
				Callback = v959("jumpOn")
			})
			p291:AddSlider("Jump", {
				Text = "Power",
				Min = 50,
				Max = 300,
				Default = 80,
				Callback = v959("jump")
			})
			p291:AddToggle("HipOn", {
				Text = "Hip Height",
				Callback = v959("hipOn")
			})
			p291:AddSlider("Hip", {
				Text = "Height",
				Min = 0,
				Max = 30,
				Default = 4,
				Rounding = 1,
				Callback = v959("hip")
			})
			p291:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Callback = v959("infiniteJump")
			})
			p291:AddToggle("Fly", {
				Text = "Fly (E Up, Q Down)",
				Callback = v700("fly")
			})
			p291:AddToggle("Noclip", {
				Text = "Noclip",
				Callback = v959("noclip")
			})
		end)
		v955("Protection", "Protection", function(p292)
			p292:AddToggle("GodMode", {
				Text = "God Mode (Untouchable)",
				Callback = v959("godMode")
			})
			p292:AddToggle("AntiRagdoll", {
				Text = "Anti Ragdoll",
				Callback = v959("antiRagdoll")
			})
			p292:AddToggle("AntiFling", {
				Text = "Anti Fling And Knockback Shield",
				Callback = v959("antiFling")
			})
			p292:AddToggle("AutoHeal", {
				Text = "Auto Heal And No Limp",
				Callback = v959("autoHeal")
			})
			p292:AddToggle("InstantGetUp", {
				Text = "Instant Get Up",
				Callback = v959("instantGetUp")
			})
		end)
		v955("Protection", "Sky Platform", function(p293)
			p293:AddToggle("SkyOn", {
				Text = "Safe Sky Platform",
				Callback = function(p294)
					t39.skyOn = p294
					v833(p294)
				end
			})
			p293:AddSlider("SkyHeight", {
				Text = "Platform Height",
				Min = 50,
				Max = 2000,
				Default = 300,
				Callback = function(p295)
					t39.skyHeight = p295

					if t39.skyOn then
						v833(true)
					end
				end
			})
		end)
		v955("Teleport", "Places", function(p296)
			local PlacePick = p296:AddDropdown("PlacePick", {
				Text = "Place",
				Values = v842(),
				Callback = function(p297)
					t39.placePick = p297
				end
			})

			p296:AddButton({
				Text = "Teleport To Place",
				Func = function()
					if not v964() then
						return
					end

					local _, v996 = v842()
					local placePick = t39.placePick and v996[t39.placePick]

					if not placePick then
						NX.notify("Teleport", "Pick a place first.", 3)

						return
					end

					if placePick == "spawn" then
						v461(t43.MapClient.toSpawn)
					else
						local ok, result = pcall(function()
							return placePick:GetPivot()
						end)

						if ok then
							v841(result)
						end
					end
				end
			})
			p296:AddButton({
				Text = "Refresh Places",
				Func = function()
					local v1000 = v842()

					if PlacePick and PlacePick.SetValues then
						pcall(PlacePick.SetValues, PlacePick, v1000)
					end
				end
			})
			p296:AddToggle("ClickTp", {
				Text = "Ctrl + Click To Teleport",
				Callback = v959("clickTp")
			})
		end)
		v955("Teleport", "Players", function(p298)
			local PlayerPick = p298:AddDropdown("PlayerPick", {
				Text = "Player",
				Values = v875(),
				Callback = function(p299)
					t39.playerPick = p299
				end
			})

			local function v1002()
				if PlayerPick and PlayerPick.SetValues then
					pcall(PlayerPick.SetValues, PlayerPick, v875())
				end
			end

			v460(Players.PlayerAdded:Connect(v1002))
			v460(Players.PlayerRemoving:Connect(function()
				task.defer(v1002)
			end))
			p298:AddButton({
				Text = "Teleport To Player",
				Func = function()
					local v1003 = v879(t39.playerPick)
					local Character = v1003 and v1003.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						v841(HumanoidRootPart.CFrame)
					else
						NX.notify("Teleport", "Pick a player who is spawned.", 3)
					end
				end
			})
		end)
		v955("World", "Maps", function(p300)
			p300:AddDropdown("MapPick", {
				Text = "Map",
				Values = t62,
				Callback = function(p301)
					t39.mapPick = p301
				end
			})
			p300:AddButton({
				Text = "Go To Map",
				Func = function()
					if not v964() then
						return
					end

					local mapPick = t39.mapPick and t61[t39.mapPick]

					if not mapPick then
						NX.notify("Maps", "Pick a map first.", 3)

						return
					end

					if mapPick == v715() then
						NX.notify("Maps", "You are already on that map.", 3)

						return
					end

					if t43.UIActions then
						v461(t43.UIActions.fire, "MapHop", mapPick)
					else
						NX.notify("Maps", "Map travel is not ready yet.", 3)
					end
				end
			})
			p300:AddButton({
				Text = "Back To Spawn",
				Func = function()
					if not v964() then
						return
					end

					v461(t43.MapClient.toSpawn)
				end
			})
			p300:AddToggle("InstantInteract", {
				Text = "Instant Interact",
				Callback = v959("instantInteract")
			})
		end)
		v955("Visuals", "Visuals", function(p302)
			p302:AddToggle("Aura", {
				Text = "Player Aura",
				Callback = v959("aura")
			})
			p302:AddDropdown("AuraColor", {
				Text = "Aura Color",
				Values = t81,
				Callback = function(p303)
					t39.auraColor = p303
				end
			})
			p302:AddToggle("FullBright", {
				Text = "Full Bright",
				Callback = function(p304)
					t39.fullBright = p304
					v719(p304)
				end
			})
			p302:AddToggle("NoShake", {
				Text = "No Camera Shake",
				Callback = v959("noShake")
			})
		end)
		v955("Performance", "Performance", function(p305)
			p305:AddToggle("NoRender", {
				Text = "No Rendering",
				Callback = function(p306)
					t39.noRender = p306
					v902(p306)
				end
			})
			p305:AddToggle("FpsOn", {
				Text = "FPS Cap",
				Callback = function(p307)
					t39.fpsOn = p307

					local v1007 = v903
					local fps = p307 and t39.fps

					if not v1007(fps or 0) and p307 then
						NX.notify("Performance", "Your executor does not support FPS cap.", 3)
					end
				end
			})
			p305:AddSlider("Fps", {
				Text = "Max FPS",
				Min = 10,
				Max = 360,
				Default = 60,
				Callback = function(p308)
					t39.fps = p308

					if t39.fpsOn then
						v903(p308)
					end
				end
			})
		end)
		v955("Server", "Server", function(p309)
			p309:AddButton({
				Text = "Rejoin",
				Func = v901
			})
			p309:AddButton({
				Text = "Server Hop",
				Func = function()
					task.spawn(function()
						if not v896(false) then
							NX.notify("Server", "No other server found.", 3)
						end
					end)
				end
			})
			p309:AddButton({
				Text = "Join Smallest Server",
				Func = function()
					task.spawn(function()
						if not v896(true) then
							NX.notify("Server", "No other server found.", 3)
						end
					end)
				end
			})
		end)
		v955("Misc", "Utility", function(p310)
			p310:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Callback = function(p311)
					t38.antiAfk = p311
				end
			})
			p310:AddButton({
				Text = "Load Infinite Yield",
				Func = function()
					task.spawn(function()
						local ok, result = pcall(function()
							return game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")
						end)
						local chunk = ok and type(loadstring) == "function" and loadstring(result)

						if chunk then
							pcall(chunk)
						else
							NX.notify("Utility", "Could not load Infinite Yield.", 3)
						end
					end)
				end
			})
			p310:AddButton({
				Text = "Re-Hook Game",
				Func = function()
					t43.found = false
					t43.triedAt = 0

					local v1012 = v481()

					NX.notify("Engine", v1012 and "Game modules hooked." or "Could not find the game modules yet.", 3)
				end
			})
		end)
	end

	table.insert(NX.unloadHooks, v942)
	v4:CreateWindow({
		OnUnlocked = v965
	})
end