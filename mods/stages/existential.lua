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

local leftBop = false
local allowShake = false
local fuckUNowDie = false
local shakeAmount = 0

function onCreatePost()
	makeLuaSprite("heat", "heat", -1000, -720)
	scaleObject("heat", 2, 2)
	addLuaSprite("heat")

	makeLuaSprite("bg", "", -1000, -720)
	makeGraphic("bg", 2400, 1280, "491F1F")
	setProperty("bg.alpha", 0.5)
	addLuaSprite("bg")

	makeLuaSprite("posMid", "", 0, 0)
	makeGraphic("posMid", 16, 16, "FFFFFF")
	addLuaSprite("posMid")

	for i=1, 200 do
		local e = "thing" .. i
		makeLuaSprite(e, "", -i*2.8, i * 1.8)
		makeGraphic(e, 1280, 96, rgbToHex({i, 0, 0}))
		setScrollFactor(e, (0.5 + (i / 400))*1.1, (0.5 + (i / 400))*0.9)
		scaleObject(e, (0.25 + (i / 400)) + 0.2, 0.25 + (i / 600))
		addLuaSprite(e)
	end

	makeLuaSprite('black', '', 0, 0)
	makeGraphic('black', 1920, 1080, '000000')
	doTweenAlpha('black', 'black', 0, 9.14, '')
	setObjectCamera('black', 'other')
	addLuaSprite('black')

	makeLuaText("loud", "THIS SONG IS REALLY LOUD, TURN OFF YOUR VOLUME.", 1920, 0.0, 0.0)
	setTextSize("loud", 24)
	setTextColor("loud", "FF0000")
	setTextAlignment("loud", "center")
	setObjectCamera("loud", "other")
	setProperty("loud.scale.y", 0)
	screenCenter("loud")
	setProperty("loud.y", 50)
	doTweenY("b", "loud.scale", 1, 2, "linear")
	addLuaText("loud")

	runTimer("spawnParticles", 0.005, 0)

	if not shadersEnabled then return end
	initLuaShader("glow")
	initLuaShader("blur")
	initLuaShader("chrom")
	initLuaShader("existential")
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	addShadersOnCamera('camGame', { 'skew', 'glow', 'blur', 'chrom' })
	addShadersOnCamera('camHUD',  { 'skew', 'glow', 'blur', 'chrom' })
	setShaderValue("blur", "blurSize", 32)
	setShaderValue("chrom", "aberration", 0.004)
	setShaderValue("glow", "glowIntensity", 0.4)
	doTweenShaderValue('thinhg', 'blur', 'blurSize', 1, 9.14, 'linear')
	setSpriteShader("bg", "existential")
	addGlitchEffect("heat")
	setSpriteShader("heat", "glow")
	setShaderFloat("heat", "glowIntensity", 0.45)
end

function onUpdate()
	if allowShake then
		if fuckUNowDie then
			shakeAmount = 100
		end

		local s = "1, " .. shakeAmount
		triggerEvent("Camera Shake", s, s)
		shakeAmount = 0
	end

	if not shadersEnabled then return end
	setShaderFloat("bg", "iTime", getSongPosition() / 250)
end

function opponentNoteHit()
	if not allowShake then return end
	shakeAmount = shakeAmount + 0.00025
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			cameraFlash("camHUD", "FFFFFF", 1)

			if luaTextExists("loud") then doTweenY("rfdie", "loud.scale", 0, 1, "linear") end
		end

		if value1 == '2' then
			if value2 == '0' then
				setProperty("camBopIntensity", 0)
				makeLuaSprite("bar1", "", 0, -96)
				makeGraphic("bar1", 1920, 96, "000000")
				setObjectCamera("bar1", "other")
				doTweenY("hellobar", "bar1", -55, 0.4, "cubeOut")
				addLuaSprite("bar1")

				makeLuaSprite("bar2", "", 0, 720)
				makeGraphic("bar2", 1920, 96, "000000")
				setObjectCamera("bar2", "other")
				doTweenY("welcomebar", "bar2", 654, 0.4, "cubeOut")
				addLuaSprite("bar2")

				doTweenAlpha("murder", "camHUD", 0.85, 0.4, "")
			elseif luaSpriteExists("bar1") then
				if value2 == '' then
					setProperty("bar1.y", -55)
					doTweenY("hellobar", "bar1", -30, 0.4, "cubeOut")

					setProperty("bar2.y", 679)
					doTweenY("welcomebar", "bar2", 654, 0.4, "cubeOut")

					leftBop = not leftBop
					local cams = {"Game", "HUD", "Other"}
					for i=1, #cams do
						setProperty("cam" .. cams[i] .. ".angle", getRandomFloat(-5, 5))
						doTweenAngle("thinger" .. i, "cam" .. cams[i], 0, 0.4, "cubeOut")
					end

					if not shadersEnabled then return end
					setShaderValue("glow", "glowIntensity", 0.65)
					setShaderValue("blur", "blurSize", 6)
					setShaderValue("chrom", "aberration", 0.012)
					setShaderValue("skew", "skewAmount", getRandomFloat(-0.25, 0.25))
					for i=1, 4 do cancelTween("thinhg" .. i) end
					doTweenShaderValue('thinhg1', 'blur', 'blurSize', 1, 0.4, 'cubeOut')
					doTweenShaderValue('thinhg2', 'glow', 'glowIntensity', 0.4, 0.4, 'cubeOut')
					doTweenShaderValue('thinhg3', 'chrom', 'aberration', 0.004, 0.4, 'cubeOut')
					doTweenShaderValue('thinhg4', 'skew', 'skewAmount', 0, 0.4, 'cubeOut')

					return
				end

				setProperty("camBopIntensity", 1)
				doTweenY("hellobar", "bar1", -96, 0.55, "cubeIn")
				doTweenY("welcomebar", "bar2", 720, 0.55, "cubeIn")
				doTweenAlpha("murder", "camHUD", 1, 0.55, "")
			end
		end

		if value1 == '3' then
			makeLuaSprite("bitchAssTween", "", 0, 0)
			makeGraphic("bitchAssTween", 1920, 1080, "FFFFFF")
			setProperty("bitchAssTween.alpha", 0)
			setObjectCamera("bitchAssTween", "hud")
			doTweenAlpha("killthing", "bitchAssTween", 1, 2.28, "linear")
			addLuaSprite("bitchAssTween")
		end

		if value1 == '4' then
			allowShake = value2 == '1'
		end

		if value1 == '5' then
			makeLuaSprite("die", "", 0, 0)
			makeGraphic("die", 1920, 1080, "000000")
			setProperty("die.alpha", 0)
			setObjectCamera("die", "hud")
			doTweenAlpha("ihateu", "die", 1, 8.9, "linear")
			doTweenAlpha("pff", "camHUD", 0, 8.9, "linear")
			setProperty("defaultCamZoom", 0.8)
			addLuaSprite("die")
		end

		if value1 == '6' then
			setProperty("camHUD.alpha", value2 == '1' and 1 or 0)
			fuckUNowDie = value2 == '1'

			if value2 == '0' then
				makeLuaSprite('black', '', 0, 0)
				makeGraphic('black', 1920, 1080, '000000')
				setObjectCamera('black', 'other')
				addLuaSprite('black')
			end
		end

		if value1 == '7' then
			setProperty("defaultCamZoom", 1.05)
		end
	end
end

function onTweenCompleted(tag)
	if tag == "killthing" then
		removeLuaSprite("bitchAssTween")
		triggerEvent("Trigger", 1, nil)
	elseif stringStartsWith(tag, "party") and stringEndsWith(tag, "6") then
		runTimer("remove" .. tag, 1)
	elseif tag == "rfdie" then
		removeLuaText("rfdie")
	end
end

local particle = 0
function onTimerCompleted(tag)
	if tag == "spawnParticles" then
		local stupidColors = {"ff5b18", "ffd31f", "714f0b", "ff6417", "ff651c", "ff4c30", "d22422", "ff451b"}
		particle = particle + 1
		local time = getRandomFloat(2, 4)
		local e = "party" .. particle
		makeLuaSprite(e, "", getRandomFloat(-960, 960), 600)
		makeGraphic(e, 64, 64, stupidColors[getRandomInt(1, #stupidColors)])
		setProperty(e  .. ".alpha", getRandomFloat(0.7, 0.9))
		doTweenAlpha(e .. "1", e, 0, time, 'linear')
		doTweenX(e .. "2", e, getProperty(e .. ".x") + getRandomFloat(-100, 100), time, "linear")
		doTweenY(e .. "3", e, getRandomFloat(100, -100), time, "linear")
		doTweenAngle(e .. "4", e, getRandomFloat(-40, 40), time, "linear")
		doTweenX(e .. "5", e .. ".scale", getRandomFloat(0.1, 0.4), time, "linear")
		doTweenY(e .. "6", e .. ".scale", getRandomFloat(0.1, 0.4), time, "linear")
		addLuaSprite(e)
	elseif stringStartsWith(tag, "remove") then
		local r = string.sub(tag, 7, #tag-1)
		if luaSpriteExists(r) then
			for i=1, 4 do
				cancelTween(r .. i)
			end
			removeLuaSprite(r)
		end
	end
end

function rgbToHex(rgb) -- https://gist.github.com/marceloCodget/3862929
	local hexadecimal = ''
	for key, value in pairs(rgb) do
		local hex = ''
		while (value > 0) do
			local index = math.fmod(value, 16) + 1
			value = math.floor(value / 16)
			hex = string.sub('0123456789ABCDEF', index, index) .. hex
		end
		if (string.len(hex) == 0) then
			hex = '00'
		elseif (string.len(hex) == 1) then
			hex = '0' .. hex
		end
		hexadecimal = hexadecimal .. hex
	end
	return hexadecimal
end