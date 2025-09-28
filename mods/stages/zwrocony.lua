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

local camZoom = false
local allowBopping, leftBop = false, false
local isCustomShader = false
local isSpriteCam = false
local x, y = -85, 800
local allowCoolCam = true
local lastStraw = false

function onCreatePost()
	makeLuaSprite('greeny', 'greeny', -2500, -1000)
	setScrollFactor('greeny', 0.5, 0.5)
	scaleObject('greeny', 3, 3)
	addLuaSprite('greeny', false)
	if not shadersEnabled then
		doTweenAngle("spinny", "greeny", 50000, 600, "linear")
	end

	makeLuaSprite('greenyLand', 'greenyLand', -1100, 450)
	scaleObject('greenyLand', 2.5, 2.5)
	addLuaSprite('greenyLand', false)

	makeLuaSprite("black", "", 0, 0)
	makeGraphic("black", 1920, 1080,"000000")
	doTweenAlpha("black","black",0,32,"")
	setObjectCamera("black","other")
	addLuaSprite("black")

	makeLuaSprite('camZoomMover', '', 0.81, 0)
	makeLuaSprite('camSkew', '', 0, 0)
	makeLuaSprite('camPos', '', -85, 800)
	setProperty("cameraSpeed", 10000)
	setProperty("camHUD.y", 720)

	if not shadersEnabled then return end
	addGlitchEffect('greeny', 1.5, 2, 0.1)
	initLuaShader("galaxy green")
	initLuaShader("chrom")
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	addShadersOnCamera('camGame', {'skew', 'chrom'})
	addShadersOnCamera('camHUD',  {'skew', 'chrom'})
	setShaderValue('chrom', 'aberration', 0.004)
end

function onUpdate()
	if isSpriteCam then
		setProperty("camPos.x", mustHitSection and 275 or -450)
		setProperty("camPos.y", 825)
	else setProperty("camZoomingDecay", 1) end

	x = getProperty("camPos.x")
	y = getProperty("camPos.y")

	triggerEvent("Camera Follow Pos", x, y)
	setProperty("camZooming", camZoom)
	triggerEvent("Set Camera Zoom", getProperty("camZoomMover.x"), nil)

	if lastStraw then
		setProperty("camZoomMover.x", 0.81)
	end

	if not shadersEnabled then return end
	setShaderValue("skew", "skewAmount", getProperty("camSkew.x"))
	if isCustomShader then
		setShaderFloat("greeny", "iTime", getSongPosition() / 900)
	end
end

function onTweenCompleted(tag)
	if tag == "hi1" then
		setProperty("camGame.angle", 0)
		setProperty("camHUD.angle", 0)
	elseif tag == "lollollol" or tag == "cancel" then
		doTweenAlpha("b", "black", 0, 0.25, "linear")

		if not isCustomShader and tag == "lollollol" then
			isCustomShader = true
			if allowCoolCam then
				isSpriteCam = true
				setProperty("camZoomMover.x", 1.5)
				setProperty("camZoomingDecay", 100000)
			end

			if not shadersEnabled then return end
			clearEffects('greeny')
			setSpriteShader("greeny", "galaxy green")
			removeShadersOnCamera('camGame', { 'skew', 'chrom' })
			removeShadersOnCamera('camHUD', { 'skew', 'chrom' })
			addShadersOnCamera('camGame', { 'skew', 'chrom' })
			addShadersOnCamera('camHUD', { 'skew', 'chrom' })
		end
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			doTweenY("lol", "camHUD", 0, 16, "sineOut")
		end

		if value1 == '2' then
			triggerEvent("Camera Bopping", 2, 1)

			if value2 == "0" then
				makeLuaSprite("black", "", 0, 0)
				makeGraphic("black", 1920, 1080, "FFFFFF")
				setObjectCamera("black", "other")
				setProperty("black.alpha", 0)
				doTweenAlpha("cancel", "black", 1, 1, "linear")
				addLuaSprite("black")
			else
				cameraFlash("other", "FFFFFF", 1)
			end

			setProperty("camZoomMover.x", 0.81)
		end

		if value1 == '3' then
			camZoom = (value2 == '1' and true or false)
		end

		if value1 == '4' then
			local e = (value2 == '1' and true or false)
			setProperty("usingBopIntervalEvent", not e)
			allowBopping = e
		end

		if value1 == "5" then
			allowBopping = false

			if value2 == "1" then
				doTweenX("move", "camZoomMover", 2, 0.5, "cubeOut")
				makeLuaSprite("black", "", 0, 0)
				makeGraphic("black", 1920, 1080, "FFFFFF")
				setObjectCamera("black", "other")
				setProperty("black.alpha", 0)
				doTweenAlpha("lollollol", "black", 1, 0.5, "linear")
				addLuaSprite("black")
			end

			if value2 == "2" then
				doTweenX("fggf", "camPos", -85, 1, "cubeOut")
				doTweenY("fg1gf", "camPos", 800, 1, "cubeOut")
				doTweenX("qsfdfsdq", "camZoomMover", 0.81, 1, "")
			end
		end

		if value1 == "6" then
			isSpriteCam = false
			setProperty("camZoomMover.x", getProperty("camZoomMover.x") - 0.16)
		end

		if value1 == "7" then
			if not shadersEnabled then return end
			removeSpriteShader("greeny")
			addGlitchEffect('greeny', 1.5, 2, 0.1)
		end

		if value1 == "8" then
			doTweenX("qsfdfsdq", "camZoomMover", 1.8 - (value2 == "1" and 0.3 or 0), 0.25, "")
		end

		if value1 == "9" then
			if value2 == "0" then
				isCustomShader = false
				lastStraw = true
				makeLuaSprite("black", "", 0, 0)
				makeGraphic("black", 1920, 1080, "FFFFFF")
				setObjectCamera("black", "other")
				setProperty("black.alpha", 0)
				doTweenAlpha("lollollol", "black", 1, 1, "linear")
				addLuaSprite("black")
				doTweenAngle("dfjhgj", "camHUD", 360, 1, "cubeIn")
			else
				allowCoolCam = false
				doTweenX("qsfdfsdq", "camZoomMover", 1.4, 2, "cubeIn")
			end
		end

		if value1 == "10" then
			makeLuaSprite("black", "", 0, 0)
			makeGraphic("black", 1920, 1080, "000000")
			setObjectCamera("black", "other")
			setProperty("black.alpha", 0)
			doTweenAlpha("byegame", "black", 1, 16, "linear")
			addLuaSprite("black")
		end
	end
end

function onBeatHit()
	if (curBeat % 2 == 0) and allowBopping then
		setProperty("camSkew.x", 0.1 - (leftBop and 0.2 or 0))
		doTweenX("ok3", "camSkew", 0, 120 / curBpm, "cubeOut")
		triggerEvent("Add Camera Zoom", nil, nil)
		leftBop = not leftBop
	end
end