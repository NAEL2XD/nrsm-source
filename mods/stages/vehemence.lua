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

local util = require('mods.scripts.Utils')
local bye = false
local isCoolState = false

function onCreatePost()
	makeLuaSprite("dummy", "", -2800, -2800)
	makeGraphic("dummy", 1920, 1080, "777777")
	scaleObject("dummy", 8, 8)
	addLuaSprite("dummy")

	makeLuaSprite("dummy2", "", -200, -200)
	makeGraphic("dummy2", 3840, 2160, "FFFFFF")
	setProperty("dummy2.alpha", 0.05)
	setObjectCamera("dummy2", 'other')
	addLuaSprite("dummy2")

	makeLuaSprite("bg", "vehemence", -1550, -900)
	setBlendMode("bg", "DARKEN")
	scaleObject("bg", 2, 2)
	setScrollFactor("bg", 0.35, 0.35)
	addLuaSprite("bg")

	makeLuaSprite("ground", "veheground", 860, 700)
	addLuaSprite("ground")

	makeLuaSprite("fishy", "", 0, 0)
	makeLuaSprite("gay", "", 1, 0)
	cameraFlash("hud", "000000", util.getTimeBySection(8), nil)
	runTimer("fallDebris", 0.05, 0)

	if not shadersEnabled then return end
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	initLuaShader('red')
	initLuaShader('glow')
	initLuaShader("wavy")
	initLuaShader("hell")
	initLuaShader("chrom")
	initLuaShader('fisheye')
	addShadersOnCamera('camGame',  {'red', 'glow', 'hell', 'chrom', 'fisheye'})
	addShadersOnCamera('camHUD',   {'red', 'glow', 'hell', 'chrom', 'fisheye'})
	addShadersOnCamera('camOther', {'red'})
	setSpriteShader("bg", "wavy")
	setSpriteShader("ground", "wavy")
	setShaderValue('glow', 'glowIntensity', 0.25)
	setShaderFloat("bg", "waveAmount", 0.05)
	setShaderFloat("bg", "speed", 2.5)
	setShaderFloat("ground", "waveAmount", 0.025)
	setShaderFloat("ground", "speed", 3)
end

function onUpdate(elapsed)
	local t = getSongPosition()/1000

	util.allowCamZooming(not bye)

	if bye then
		setProperty("camHUD.zoom",  getProperty("gay.x"))
		setProperty("camHUD.alpha", getProperty("gay.x") - 0.1)
	end

	if not shadersEnabled then return end
	setShaderFloat("bg", "iTime", t/4.8)
	setShaderFloat("bg", "wavy", t/4.8)
	setShaderValue('chrom', 'aberration', math.sin(t)/160)
	setShaderValue('fisheye', 'strength', getProperty("fishy.x"))
end

local assBoob = 0
function onTimerCompleted(tag)
	if tag == 'fallDebris' then
		assBoob = assBoob + 1
		if isCoolState then return end
		local e = "party" .. assBoob
		local time = getRandomFloat(5, 9)
		local size = getRandomFloat(0.4, 0.85)
		makeLuaSprite(e, "vehemence/debris" .. getRandomInt(1, 4), getRandomFloat(-1280, 2400), -600)
		setObjectOrder(e, getObjectOrder("dad")-2)
		setProperty(e  .. ".alpha", getRandomFloat(0.7, 0.9))
		doTweenAlpha(e .. "1", e, 0, time, 'linear')
		doTweenX(e .. "2", e, getProperty(e .. ".x") + getRandomFloat(-100, 100), time, "linear")
		doTweenY(e .. "3", e, 1200, time, "linear")
		doTweenAngle(e .. "4", e, getRandomFloat(-720, 720), time, "linear")
		setScrollFactor(e, size, size)
		scaleObject(e, size, size)
		addLuaSprite(e)
	elseif stringStartsWith(tag, "remove") then
		local r = string.sub(tag, 7, #tag-1)
		if luaSpriteExists(r) then
			for i=1, 4 do
				cancelTween(r .. i)
			end
			removeLuaSprite(r)
		end
	elseif tag == 'fish' then
		setProperty("fish.x", -2)
		doTweenX("bye", "fishy", 0, util.getTimeBySection(1), "sineOut")
	end
end

function onTweenCompleted(tag)
	if stringStartsWith(tag, "party") and stringEndsWith(tag, "4") then
		runTimer("remove" .. tag, 1)
	elseif tag == 'removeblack' or tag == 'removeblack2' then
		if stringEndsWith(tag, "2") then
			removeLuaSprite("black2")
		else
			setProperty("fish.x", -2)
			doTweenX("bye", "fishy", 0, util.getTimeBySection(1), "sineOut")
			if 170000 > getSongPosition() then
				removeLuaSprite("black")
			end
		end
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			util.circle('FF0000', 1)
			triggerEvent("Add Camera Zoom", nil, nil)
			triggerEvent("Trigger", '2', nil)
		end

		if value1 == '2' then
			util.cinematic(value2)
		end

		if value1 == '3' then
			makeLuaSprite('black2', '', 0, 0)
			makeGraphic('black2', 1920, 1080, 'FFFFFF')
			doTweenAlpha('removeblack2', 'black2', 0, util.getTimeBySection(1))
			setObjectCamera('black2', 'other')
			addLuaSprite('black2')
		end

		if value1 == '4' then
			doTweenX("fish", "fishy", 2, util.getTimeBySection(1), "cubeIn")

			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, 'FFFFFF')
			setProperty("black.alpha", 0)
			doTweenAlpha('removeblack', 'black', 1, util.getTimeBySection(1), 'linear')
			setObjectCamera('black', 'other')
			addLuaSprite('black')
		end

		if value1 == '5' then
			setProperty("defaultCamZoom", tonumber(value2))
		end

		if value1 == '6' then
			local t = util.getTimeBySection(1)
			if value2 == '0' then
				isCoolState = true

				makeLuaSprite("ass2", "", 0, -300)
				makeGraphic("ass2", 3840, 2160, "000000")
				setObjectOrder("ass2", getObjectOrder("boyfriend"))
				addLuaSprite("ass2")
				setProperty("dad.alpha", 0)

				for i=0, 3 do
					setPropertyFromGroup("opponentStrums", i, "alpha", 0)
				end

				triggerEvent("Trigger", "3", nil)
				return
			end

			for i=0, 3 do
				noteTweenAlpha("as" .. i, i, 1, t, "linear")
			end

			isCoolState = false
			doTweenAlpha('fuck1', 'dad',  1, t, 'linear')
			doTweenAlpha('fuck2', 'ass2', 0, t, 'linear')
		end

		if value1 == '7' then
			bye = true

			doTweenX("c", "gay", 0.2, util.getTimeBySection(16), "sineOut")
			doTweenAlpha("fthd", "camHUD", 0, util.getTimeBySection(16), "linear")
		end

		if value1 == '8' then
			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 3840, 2160, '000000')
			setObjectCamera("black", 'other')
			setProperty("black.alpha", 0)
			doTweenAlpha("qsdfsdqf", "black", 1, util.getTimeBySection(1), "linear")
			addLuaSprite('black')
		end
	end
end