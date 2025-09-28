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
local boing = false
local allowSkew = false
local chromyShake = {false, {}}
local stuff = {"glowSt", "chromAbr", "skewStr"}

function onCreatePost()
	makeLuaSprite("bg", "insanebg", -1400, -800)
	setScrollFactor("bg", 0.4, 0.4)
	scaleObject("bg", 1.8, 1.8)
	addLuaSprite("bg")

	makeLuaSprite("things", "bgshit", -850, -300)
	setScrollFactor("things", 0.75, 0.75)
	scaleObject("things", 2.2, 1.65)
	addLuaSprite("things")

	makeLuaSprite("pillar", "pillar", 800, 800)
	scaleObject("pillar", 2, 1.5)
	addLuaSprite("pillar")

	makeLuaSprite('black', '', 0, 0)
	makeGraphic('black', 1920, 1080, '000000')
	setProperty("black.alpha", 0 + (shadersEnabled and 0.32))
	doTweenAlpha('black', 'black', 0, util.getTimeBySection(16))
	setObjectCamera('black', 'other')
	addLuaSprite('black')

	makeLuaSprite("glowSt", "", 0.9)
	makeLuaSprite("blurStr", "", 2)
	makeLuaSprite("chromAbr", "", 0.0014)
	makeLuaSprite("fishStr", "", 0)
	makeLuaSprite("skewStr", "", 0)
	doTweenX("blory", "blurStr", 0, util.getTimeBySection(12), "linear")

	util.allowCamZooming(false)

	if not shadersEnabled then return end
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	initLuaShader('glow')
	initLuaShader("blur4vessel")
	initLuaShader("wavy")
	initLuaShader("chrom")
	initLuaShader("fisheye")
	addShadersOnCamera('camGame',  {'glow', 'blur4vessel', 'chrom', 'fisheye', 'skew', 'wavy'})
	addShadersOnCamera('camHUD',   {'glow', 'blur4vessel', 'chrom', 'fisheye', 'skew', 'wavy'})
	addShadersOnCamera('camOther', {'glow', 'blur4vessel', 'chrom', 'skew'})
	setShaderValue('wavy', 'waveAmount', 0.0025)
	setShaderValue('wavy', 'speed', 1)
	setSpriteShader("bg", "wavy")
	setSpriteShader("things", "wavy")
	setShaderFloat("things", "waveAmount", 0.015)
	setShaderFloat("things", "speed", 2.4)
	setShaderBool("bg", "allowRGB", true)
	setShaderBool("things", "allowRGB", true)
	setShaderFloat("bg", "waveAmount", 0.02)
	setShaderFloat("bg", "speed", 2)
end

function onUpdate(elapsed)
	local t = getSongPosition()/1000
	if not shadersEnabled then return end
	setShaderValue('glow', 'glowIntensity', getProperty("glowSt.x"))
	setShaderValue('blur4vessel', 'focusPower', getProperty("blurStr.x"))
	setShaderValue('blur4vessel', 'focusDetail', (getProperty("blurStr.x")*25)+2)
	setShaderValue('chrom', 'aberration', getProperty("chromAbr.x") + 0.0025)
	setShaderValue('fisheye', 'strength', boing and (math.sin(t*4)*(getProperty("fishStr.x")/2)) or getProperty("fishStr.x"))
	setShaderValue('skew', 'skewAmount', getProperty("skewStr.x"))
	setShaderFloat("things", "iTime", t)
	setShaderFloat("bg", "iTime", t*1.1)

	if chromyShake[1] then
		for i=1, #stuff do
			setProperty(stuff[i] .. ".x", getRandomFloat(-0.05, 0.05))
		end
	end

	doTweenX("okskew", "skewStr", 0, 0.5, "linear")
	if allowSkew then
		doTweenX("okskew", "skewStr", (math.sin(t)/10), 0.33, "linear")
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			local t = util.getTimeBySection(1)
			doTweenX("r", "glowSt", 0.05, t, "cubeIn")
			doTweenX("s", "blurStr", 5, t/1.05, "cubeIn")
			doTweenX("tch", "chromAbr", 0.1, t/1.1, "cubeIn")
			doTweenX("boingFE", "fishStr", 0.8, t, "cubeIn")

			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, 'FFFFFF')
			setProperty("black.alpha", 0)
			doTweenAlpha('black', 'black', shadersEnabled and 0.33 or 1, t, 'linear')
			setObjectCamera('black', 'other')
			addLuaSprite('black')

			util.allowCamZooming(false)
		elseif value1 == '2' then
			local col = 'FFFFFF'

			if value2 ~= "" and #value2 == 6 then
				col = value2
			end

			util.flash('hud', col, 0.66)
		elseif value1 == '3' then
			util.circle('FFFFFF', 0.3)
		elseif value1 == '4' then
			util.cinematic(value2)
		elseif value1 == '5' then
			allowSkew = false
			if value2 == '1' then
				allowSkew = true
			end
		elseif value1 == '6' then
			setProperty("defaultCamZoom", tonumber(value2))
		elseif value1 == '7' then
			if value2 == '1' then
				doTweenAlpha("he", "dad", 1, 0.25, "linear")
				doTweenAlpha("hego", "boyfriend", 0.15, 0.25, "linear")

				for i=4, 7 do
					noteTweenAlpha("haha" .. i, i, 0.2, 0.25, "linear")
				end
				return
			elseif value2 == '2' then
				doTweenAlpha("him", "boyfriend", 1, 0.25, "linear")
				doTweenAlpha("himgo", "dad", 0.15, 0.25, "linear")

				for i=0, 7 do
					noteTweenAlpha("haha" .. i, i, i < 4 and 0.2 or 1, 0.25, "linear")
				end
				return
			end

			for i=0, 7 do
				noteTweenAlpha("haha" .. i, i, 1, 0.25, "linear")
			end

			doTweenAlpha("him", "boyfriend", 1, 0.25, "linear")
			doTweenAlpha("he", "dad", 1, 0.25, "linear")
		elseif value1 == '8' then
			if value2 == '1' then
				chromyShake[2] = {}
				for i=1, #stuff do
					table.insert(chromyShake[2], getProperty(stuff[i] .. ".x"))
				end
				chromyShake[1] = true
			else
				chromyShake[1] = false
				for i=1, #stuff do
					doTweenX("bs" .. i, stuff[i], chromyShake[2][i], 0.5, "cubeOut")
				end
			end
		elseif value1 == '9' then
			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, '000000')
			setProperty("black.alpha", 0)
			doTweenAlpha('byeybye', 'black', 1, util.getTimeBySection(4), 'linear')
			setObjectCamera('black', 'other')
			addLuaSprite('black')

			if not shadersEnabled then return end
			doTweenShaderValue('ye1', 'wavy', 'waveAmount', 0.001, util.getTimeBySection(4), "cubeIn")
			doTweenShaderValue('ye2', 'wavy', 'speed', 1.5, util.getTimeBySection(4), "cubeIn")
			doTweenX("ssss", "blurStr", 8, util.getTimeBySection(4), "sineIn")
			doTweenX("xd", "fishStr", 1, util.getTimeBySection(4), "cubeIn")
		end
	end
end

function onTweenCompleted(tag)
	if tag == 'black' then
		removeLuaSprite("black")
	elseif tag == 'tch' then
		doTweenX("resetted", "chromAbr", 0, util.getTimeBySection(1)/4, "cubeOut")
		doTweenX("resetter", "blurStr", 0,  util.getTimeBySection(1)/4, "cubeIn")
	elseif tag == 'boingFE' then
		boing = true
		doTweenX("okok", "fishStr", 0, util.getTimeBySection(1), "linear")
	elseif tag == 'okok' then
		boing = false
	end
end