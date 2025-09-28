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

local shakeIntensity = 0
local allowSkew, leftBop = false, false
local oldPos = {}
local fuckPsychEngine = false

local utils = require("mods.scripts.Utils")

function onCreatePost()
	oldPos = {getProperty("boyfriend.x"), getProperty("boyfriend.y")}

	makeLuaSprite("bg", "forsakenbg", -2400, -1500)
	setScrollFactor("bg", 0.4, 0.4)
	scaleObject("bg", 6, 6)
	if not shadersEnabled then
		doTweenAngle("bg", "bg", 80000, 1500, "linear")
	end
	addLuaSprite("bg")

	makeLuaSprite('dummy', '', -1800, -800)
	makeGraphic("dummy", 4096, 3000, "000000")
	addLuaSprite("dummy")

	makeLuaSprite('dummy3', '', 0, 0)
	makeGraphic("dummy3", 1920, 1080, "000000")
	setProperty("dummy3.alpha", 0)
	setObjectCamera("dummy3", "other")
	addLuaSprite("dummy3")

	makeLuaSprite('dummy2', '', 0, 0)
	makeGraphic("dummy2", 1280, 720, "000000")
	setObjectCamera("dummy2", "other")
	doTweenAlpha("byedummy", "dummy2", 0, 13.35, "linear")
	addLuaSprite("dummy2")

	makeLuaSprite("land", "cool pink land", 1080, 575)
	setProperty("land.alpha", 0)
	addLuaSprite("land")

	makeLuaSprite("blurSize", "", 0, 0)
	makeLuaSprite("camSkew", "", 0, 0)
	doTweenX("lol", "blurSize", 0, 13.35, "linear")
	if not shadersEnabled then return end
	addGlitchEffect("bg", 2, 2)
	initLuaShader("glow")
	initLuaShader("blur")
	initLuaShader("chrom")
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	addShadersOnCamera('camGame', {"glow", "blur", "chrom", "skew"})
	addShadersOnCamera('camHUD',  {"glow", "blur", "chrom", "skew"})
	setShaderValue("glow", "glowIntensity", 0.25)
end

function onUpdate()
	local time = getSongPosition()
	setProperty("dummy.alpha", (math.sin(time / 1000) / 1.7))
	triggerEvent("Screen Shake", "0.02, " .. shakeIntensity, "0.02, " .. shakeIntensity)
	shakeIntensity = 0

	if fuckPsychEngine then
		triggerEvent("Camera Follow Pos", 700, 300)
	else
		cameraSetTarget(mustHitSection and "boyfriend" or "dad")
	end

	if not shadersEnabled then return end
	setShaderValue("chrom", "aberration", math.sin(time / 800) / 75)
	setShaderValue("blur", "blurSize", getProperty("blurSize.x"))
	setShaderValue("skew", "skewAmount", getProperty("camSkew.x"))
end

function opponentNoteHit()
	shakeIntensity = shakeIntensity + 0.005
end

function onBeatHit()
	if (curBeat % 2 == 0) and allowSkew then
		setProperty("camSkew.x", 0.05 - (leftBop and 0.1 or 0))
		doTweenX("ok3", "camSkew", 0, 120 / curBpm, "cubeOut")
		triggerEvent("Add Camera Zoom", nil, nil)
		leftBop = not leftBop
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			setProperty("defaultCamZoom", 0.5)
		end

		if value1 == '2' then
			cameraFlash("other", "FFFFFF", 0.5, nil)
		end

		if value1 == '3' then
			makeLuaSprite('dummy2', '', -1800, -800)
			makeGraphic("dummy2", 4096, 3000, "FFFFFF")
			setProperty("dummy2.alpha", 0)
			doTweenAlpha("tweenie", "dummy2", 1, 3.38, "linear")
			setObjectCamera("dummy2", "hud")
			addLuaSprite("dummy2")
		end

		if value1 == '4' then
			fuckPsychEngine = (value2 == '1' and true or false)
			coolLeftThing()
		end

		if value1 == '5' then
			allowSkew = (value2 == '1' and true or false)
		end

		if value1 == '6' then
			utils.cinematic(value2)
		end

		if value1 == '7' then
			setProperty("camBopIntensity", 0)

			doTweenAlpha("opponentGone", "dad", 0, 6.67, "linear")
			doTweenAlpha("hudGone", "camHUD", 0, 13.34, "linear")

			for i=0, 3 do
				noteTweenAlpha("arrowGone" .. i, i, 0, 6.67, "linear")
			end
		end

		if value1 == '8' then
			setProperty("dummy3.alpha", getProperty("dummy3.alpha") + 0.0625)
		end
	end
end

function onTweenCompleted(tag)
	if tag == "tweenie" then
		doTweenAlpha("byelolf", "dummy2", 0, 0.5, "linear")
	end
end

function coolLeftThing()
	cameraFlash("other", "FFFFFF", 1, nil)

	-- what the fuck is psych engine doing, they're doing fucking nothing and i have to use this to make it work
	if fuckPsychEngine then
		triggerEvent("Change Character", "BF", "bf-back")
		setProperty("boyfriend.x", 1100)
		setProperty("boyfriend.y", 300)
		setProperty("defaultCamZoom", 0.7)
		setProperty("land.alpha", 1)
	else
		triggerEvent("Change Character", "BF", "bf_behind")
		setProperty("boyfriend.x", oldPos[1])
		setProperty("boyfriend.y", oldPos[2])
		setProperty("defaultCamZoom", 0.5)
		setProperty("land.alpha", 0)
	end
end