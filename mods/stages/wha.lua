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

local partyMode = false
local utils = require("mods.scripts.Utils")

function onCreatePost()
	makeLuaSprite('DtheBg','sky',-680,-130)
	addLuaSprite('DtheBg',false)
	setScrollFactor('DtheBg', 0.1, 0.1)

	makeLuaSprite('Dgrasshill','gm_flatgrass', 100, 95)
	addLuaSprite('Dgrasshill',false)
	setScrollFactor('Dgrasshill', 0.3, 0.3)

	makeLuaSprite('Dhills','orangey hills', -380, 120)
	addLuaSprite('Dhills',false)
	setScrollFactor('Dhills', 0.3, 0.3)

	makeLuaSprite('Dfarm','funfarmhouse', -20, 160)
	addLuaSprite('Dfarm',false)
	setScrollFactor('Dfarm', 0.6, 0.6)

	makeLuaSprite('Dground','grass lands', -680, 550)
	addLuaSprite('Dground',false)
	setScrollFactor('Dground', 1, 1)

	makeLuaSprite('Dcorn1','CornFence', -440, 275)
	addLuaSprite('Dcorn1',false)
	setScrollFactor('Dcorn1', 1, 1)

	makeLuaSprite('Dcorn2','CornFence2', 1080, 275)
	addLuaSprite('Dcorn2',false)
	setScrollFactor('Dcorn2', 1, 1)

	makeLuaSprite('Dthecornbag','cornbag', 1180, 605)
	addLuaSprite('Dthecornbag',false)
	setScrollFactor('Dthecornbag', 1, 1)

	makeLuaSprite('Dsign','Sign', -40, 415)
	addLuaSprite('Dsign',false)
	setScrollFactor('Dsign', 1, 1)

	makeLuaSprite('blacktrue', '', 0, 0)
	makeGraphic('blacktrue', 1920, 1080, '000000')
	doTweenAlpha('blacktrue', 'blacktrue', 0.1, 27.42)
	setObjectCamera('blacktrue', 'other')
	addLuaSprite('blacktrue')

	makeLuaSprite("skewStength")

	if not shadersEnabled then return end
	initLuaShader("wha")
	initLuaShader("chrom")
	initLuaShader("glow")
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	setSpriteShader("DtheBg", "wha")
	addShadersOnCamera('camGame', {'chrom', 'skew', 'glow'})
	addShadersOnCamera('camHUD',  {'chrom', 'skew', 'glow'})
	setShaderValue('glow',  'glowIntensity', 0.1)
	setShaderValue('chrom', 'aberration', 0.007)
end

function onUpdate(elapsed)
	local time = getSongPosition()/800

	if luaSpriteExists("bar1") and partyMode then
		for i=1, 2 do
			doTweenY("bario" .. i, "bar" .. i, (math.sin(time/1.2) * 20) + (i == 1 and -40 or 639), 1, "linear")
		end

		doTweenX("skewer", "skewStength", math.sin(time/1.2) / 14, 0.5, "linear")
	else
		doTweenX("skewer", "skewStength", 0, 0.5, "linear")
	end

	if not shadersEnabled then
		setProperty("DtheBg.angle", math.sin(time) * 6)
		return
	end

	setShaderValue('skew', 'skewAmount', getProperty("skewStength.x"))
	setShaderFloat("DtheBg", "iTime", time)
end

local sts = 0
function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			cameraFlash("other", "FFFFFF", 1, nil)
		end

		if value1 == '2' then
			if value2 == '1' then
				setProperty("defaultCamZoom", 1.1)

				setProperty("camBopIntensity", 0)
				makeLuaSprite("bar1", "", 0, -96)
				makeGraphic("bar1", 1920, 96, "000000")
				setObjectCamera("bar1", "other")
				doTweenY("hellobar", "bar1", -60, 0.8, "cubeOut")
				addLuaSprite("bar1")

				makeLuaSprite("bar2", "", 0, 720)
				makeGraphic("bar2", 1920, 96, "000000")
				setObjectCamera("bar2", "other")
				doTweenY("welcomebar", "bar2", 659, 0.8, "cubeOut")
				addLuaSprite("bar2")
			else
				partyMode = value2 == ''

				if value2 == '' then
					runTimer("partyTime", 0.05, 0)
					return
				end

				setProperty("defaultCamZoom", 0.85)

				doTweenY("fally fall fall1", "bar1", 1800, 4, "backIn")
				doTweenY("fally fall fall2", "bar2", 1800, 4, "backIn")

				doTweenAngle("rotate1", "bar1", getRandomFloat(-90, 90), 4, "linear")
				doTweenAngle("rotate2", "bar2", getRandomFloat(-90, 90), 4, "linear")

				cancelTimer("partyTime")
			end
		end

		if value1 == '3' then
			sts = sts + 1
			local e = "osu" .. sts
			local time = getRandomFloat(4, 8)
			makeLuaText(e, value2, 0, 0, getRandomFloat(32, 688))
			setTextSize(e, 32)
			setTextAlignment(e, 'right')
			setProperty(e .. ".x", 1280)
			doTweenX(e .. '0', e, -32 * #value2, time, "linear")
			runTimer('remove' .. e .. '0', time + 1)
			setObjectCamera(e, "other")
			addLuaText(e)
		end

		if value1 == '4' then
			doTweenAlpha("hui", "blacktrue", 1, 27.42, "linear")
		end
	end
end

local partyCount = 0
function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'partyTime' and partyMode then
		partyCount = partyCount + 1
		local e = "partyCube" .. partyCount
		local time = getRandomFloat(2, 5)
		makeLuaSprite(e, "", getRandomInt(-36, 1280), -36)
		makeGraphic(e, 36, 36, utils.getRandomColor())
		setObjectCamera(e, 'other')
		doTweenX(e .. "1", e, getProperty(e .. ".x") + getRandomFloat(-25, 25), time, "linear")
		doTweenY(e .. "2", e, 744, time, "linear")
		doTweenAngle(e .. "3", e, getRandomFloat(-90, 90), time, "linear")
		doTweenAlpha(e .. "4", e, -0.1, time, "linear")
		addLuaSprite(e)
	elseif stringStartsWith(tag, "remove") then
		local r = string.sub(tag, 7, #tag-1)
		if luaSpriteExists(r) or luaTextExists(r) then
			for i=1, 4 do cancelTween(r .. i) end
			removeLuaSprite(r)
			removeLuaText(r)
		end
	end
end

function onTweenCompleted(tag)
	if stringStartsWith(tag, "partyCube") and stringEndsWith(tag, "4") then
		runTimer("remove" .. tag, 1)
	elseif tag == 'rotate2' then
		removeLuaSprite("bar1")
		removeLuaSprite("bar2")
	end
end