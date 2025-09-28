--[[
    THIS FILE HERE ORIGINATES AND BELONGS TO ONE OF THE DEV OF

         ________   ________  ________  _____ ______      
        |\   ___  \|\   __  \|\   ____\|\   _ \  _   \    
        \ \  \\ \  \ \  \|\  \ \  \___|\ \  \\\__\ \  \   
         \ \  \\ \  \ \   _  _\ \_____  \ \  \\|__| \  \  
          \ \  \\ \  \ \  \\  \\|____|\  \ \  \    \ \  \ 
           \ \__\\ \__\ \__\\ _\ ____\_\  \ \__\    \ \__\
            \|__| \|__|\|__|\|__|\_________\|__|     \|__|
                                \|_________|      
                                
             https://gamejolt.com/games/nrsm/983614
    
    YOU ARE STRICTLY NOT ALLOWED TO USE THIS SCRIPT TO ONE OF YOUR MOD
    EVEN THO IT'S LAYING THERE IN THE STAGES FOLDER, YOU SHOULDN'T BE DOING IT.

    HOWEVER ONE OF THE SPECIAL SCRIPT BUILT INTO THIS SCRIPT AND YOU WANT TO TAKE IT IS ALLOWED.
    AS LONG AS YOU GIVE CREDIT TO THE ORIGINAL DEVELOPER (@nael2xd on youtube)
]]

local allowSkew = false
local allowBopping = false
local letterSpawn = 0
local lettersDied = 0

local u = require("mods.scripts.Utils")

function onCreate()
	-- for old style
	if getPropertyFromClass("ClientPrefs", "noteSplashes") then
		setPropertyFromClass("ClientPrefs", "noteColorStyle", "Normal")
		setPropertyFromClass("ClientPrefs", "scoreStyle", 'Kade Engine')
		setPropertyFromClass("ClientPrefs", "timeBarStyle", 'Kade Engine')
		setPropertyFromClass("ClientPrefs", "healthBarStyle", 'Vanilla')
		setPropertyFromClass("ClientPrefs", "watermarkStyle", 'Vanilla')
		setPropertyFromClass("ClientPrefs", "botTxtStyle", 'Vanilla')
		setPropertyFromClass("ClientPrefs", "healthBarAlpha", 1)
		setPropertyFromClass("ClientPrefs", "hideHud", false)
		setPropertyFromClass("ClientPrefs", "missRating", false)
		setPropertyFromClass("ClientPrefs", "scoreTxtSize", 0)
		setPropertyFromClass("ClientPrefs", "showNPS", false)
		setPropertyFromClass("ClientPrefs", "smoothHealth", false)
		setPropertyFromClass("ClientPrefs", "smoothHPBug", false)
		setPropertyFromClass("ClientPrefs", "ogHPColor", true)
		setPropertyFromClass("ClientPrefs", "iconBopWhen", 'Every Beat')
		setPropertyFromClass("ClientPrefs", "iconBounceType", 'Old Psych')
		setPropertyFromClass("ClientPrefs", "timeBarType", 'Disabled')
		setPropertyFromClass("ClientPrefs", "healthBarAlpha", 1)
		setPropertyFromClass("ClientPrefs", "noteSplashes", false)
		restartSong(true)
	end
end

function onCreatePost()
	precacheImage("sky_night")

	makeLuaSprite("sky", "davehouseback", -700, 0)
	setScrollFactor("sky", 0.33, 0.33)
	setProperty("sky.color", getColorFromHex("e6a55a"))
	addLuaSprite("sky")

	makeLuaSprite("sky_night", "sky_night", -700, 0.0)
	setScrollFactor("sky_night", 0.33, 0.33)
	setProperty("sky_night.alpha", 0)
	addLuaSprite("sky_night")

	makeLuaSprite("nicefloor", "davehousefloor", -700, 750)
	addLuaSprite("nicefloor")

	makeLuaSprite("niceceiling", "davehouseceiling", -800, 50)
	addLuaSprite("niceceiling")

	for i=0, 7 do
		local x = getPropertyFromGroup(i < 4 and 'opponentStrums' or 'playerStrums', i < 4 and i or i - 4, 'x')
		setPropertyFromGroup(i < 4 and 'opponentStrums' or 'playerStrums', i < 4 and i or i - 4, 'x', x-60)
	end

	makeLuaSprite("skewshit", '', 0, 0)
	makeLuaSprite("chromLol", '', 0.003, 0)

	setProperty("EngineWatermark.text", "Unnamed Dave Song " .. string.upper(difficultyName) .. " | KE 1.2")
	setProperty("EngineWatermark.y", 670)
	setProperty("EngineWatermark.x", 35)

	luaDebugMode = true

	if not shadersEnabled then return end
	initLuaShader("chrom")
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	addShadersOnCamera('camGame', {'skew', 'chrom'})
	addShadersOnCamera('camHUD',  {'skew', 'chrom'})
end

function onUpdate()
	local time = getSongPosition()
	if not shadersEnabled then return end

	if allowSkew then
		doTweenX("lol", "skewshit", math.sin(time / 750) / 16, 1, "linear")
	else
		doTweenX("lol", "skewshit", 0, 1, "linear")
	end

	setShaderValue('skew', 'skewAmount', getProperty("skewshit.x"))
	setShaderValue("chrom", "aberration", getProperty("chromLol.x"))

	setTextString("scoreTxt", "Score: " .. getProperty("songScore"))
end

function onBeatHit()
	if allowBopping then
		setProperty("chromLol.x", 0.01)
		doTweenX("hey1", "chromLol", 0.003, 60 / curBeat, "cubeOut")
		triggerEvent("Add Camera Zoom", nil, nil)
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			allowSkew = value2 == '1'
		end

		if value1 == '2' then
			local allow = value2 == '1'
			allowBopping = allow
			setProperty("camZoomingMult", allow and 0 or 1)
		end

		if value1 == '3' then
			setProperty("defaultCamZoom", value2 == '1' and 1 or 0.8)
		end

		if value1 == '4' then
			if value2 == '0' then
				setProperty("camBopIntensity", 0)
				makeLuaSprite("bar1", "", 0, -96)
				makeGraphic("bar1", 1920, 96, "000000")
				setObjectCamera("bar1", "other")
				doTweenY("hellobar", "bar1", 0, 0.7, "cubeOut")
				addLuaSprite("bar1")

				makeLuaSprite("bar2", "", 0, 720)
				makeGraphic("bar2", 1920, 96, "000000")
				setObjectCamera("bar2", "other")
				doTweenY("welcomebar", "bar2", 624, 0.7, "cubeOut")
				addLuaSprite("bar2")

				doTweenAlpha("murder", "camHUD", 0.75, 0.7, "")
				doTweenAlpha("skybye", "sky_night", 1, u.getTimeBySection(36))
			elseif luaSpriteExists("bar1") then
				if value2 == '' then
					setProperty("bar1.y", -25)
					doTweenY("hellobar", "bar1", 0, 0.8, "cubeOut")

					setProperty("bar2.y", 649)
					doTweenY("welcomebar", "bar2", 624, 0.8, "cubeOut")

					return
				end

				setProperty("camBopIntensity", 1)
				doTweenY("hellobar", "bar1", -96, 0.8, "cubeIn")
				doTweenY("welcomebar", "bar2", 720, 0.8, "cubeIn")
				doTweenAlpha("murder", "camHUD", 1, 0.8, "")
			end
		end

		if value1 == '5' then
			-- FUCK PSYCH ENGINE
			-- actually nevermind js engine doesn't load events when testing at a specific time
			if value2 ~= "del" then
				for i=1, #value2 do
					local e = "letter" .. i
					makeLuaText(e, string.sub(value2, i, i), 1280, -(#value2 * 12) + (i * 24), 780)
					setTextSize(e, 40)
					setProperty(e .. ".angle", 360)
					setProperty(e .. ".alpha", 0)
					runTimer("beginShowing"..i, 0.02*i)
					addLuaText(e)
				end

				return
			end

			for i=1, letterSpawn do
				local e = "letter" .. i
				doTweenY("byeBig1" .. i, e, getRandomFloat(730, 760), 1.5, "cubeIn")
				doTweenAngle("byeBig2" .. i, e, getRandomFloat(-180, 180), 1.5, "cubeIn")
				doTweenAlpha("byeBig3" .. i, e, getRandomFloat(0, 0.3), 1.5, "cubeIn")
				doTweenX("byeBig4" .. i, e, getProperty(e .. ".x") + getRandomFloat(-64, 64), 1.5, "cubeIn")
			end
		end

		if value1 == '6' then
			cameraFlash("game", "FFFFFF", 0.8, nil)
		end

		if value1 == '7' then
			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, '000000')
			setProperty("black.alpha", 0)
			setObjectCamera('black', 'other')
			doTweenAlpha("black", "black", 1, 8.72, "linear")
			addLuaSprite('black')
		end
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if stringStartsWith(tag, "beginShowing") then
		letterSpawn = letterSpawn + 1
		local e = "letter" .. letterSpawn
		local x = getProperty(e .. ".x")
		setProperty(e .. ".x", x + getRandomFloat(-64, 64))
		doTweenY("lol1" .. tag, e, 550, 0.65, "cubeOut")
		doTweenAngle("lol2" .. tag, e, 0, 0.65, "cubeOut")
		doTweenAlpha("lol3" .. tag, e, 0.9, 0.65, "cubeOut")
		doTweenX("lol4" .. tag, e, x, 0.65, "cubeOut")
	end
end

function onTweenCompleted(tag)
	if stringStartsWith(tag, "byeBig4") then
		lettersDied = lettersDied + 1
		if lettersDied == letterSpawn then
			for i = 1, lettersDied do
				removeLuaText("letter" .. i)
			end
			lettersDied = 0
			letterSpawn = 0
		end
	end
end

function opponentNoteHit(_, noteData)
	u.instantStrumStatic(false, noteData)
end