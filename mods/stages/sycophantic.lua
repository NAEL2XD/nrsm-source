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

local allowJam = false
local leftBop = false
local twoOnly = true

function onCreatePost()
	makeLuaSprite('black', '', -1280, -1000)
	makeGraphic('black', 3840, 2160, '000000')
	addLuaSprite('black')

	makeLuaSprite("bg", "Coolbg", -1280, -600)
	setScrollFactor("bg", 0.3, 0.3)

	makeLuaSprite("ground", "coolground", -3050, -100)
	scaleObject("ground", 2.5, 1)

	makeLuaSprite("camZoom", '', 0.7, 0)
	makeLuaSprite("chromLol", '', 0.003, 0)
	makeLuaSprite("camSkew", '', 0, 0)
	if not shadersEnabled then return end
	initLuaShader("chrom")
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	addShadersOnCamera('camGame', {"chrom", "skew"})
	addShadersOnCamera('camHUD' , {"chrom", "skew"})
end

function onUpdate(elapsed)
	setProperty("defaultCamZoom", getProperty("camZoom.x"))
	if not shadersEnabled then return end
	setShaderValue("chrom", "aberration", getProperty("chromLol.x"))
	setShaderValue("skew",  "skewAmount", getProperty("camSkew.x"))
end

function onBeatHit()
	if allowJam and ((twoOnly and curBeat % 2 == 1) or (not twoOnly)) then
		leftBop = not leftBop
		local time = (120 / curBpm) / (twoOnly and 1 or 2)
		setProperty("chromLol.x", 0.02)
		setProperty("camSkew.x", 0.05 - (leftBop and 0.1 or 0))
		doTweenX("hey1", "chromLol", 0.003, time, "cubeOut")
		doTweenX("hey2", "camSkew", 0, time, "cubeOut")
		triggerEvent("Add Camera Zoom", nil, nil)
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			cameraFlash("game", "FFFFFF", 1)

			if value2 ~= '0' then return end
			addLuaSprite("bg")
			addLuaSprite("ground")
		end

		if value1 == '2' then
			local yes = (value2 == '1' and true or false)
			allowJam = yes
			setProperty("camZoomingMult", yes and 0 or 1)
		end

		if value1 == '3' then
			local yes = value2 == '1'
			setProperty("camZoom.x", (yes and 0.925 or 0.7))

			if yes then
				makeLuaSprite('dummy', '', -1800, -800)
				makeGraphic("dummy", 4096, 3000, "000000")
				setProperty("dummy.alpha", 0.33)
				addLuaSprite("dummy")
			elseif luaSpriteExists("dummy") then
				removeLuaSprite("dummy")
			end
		end

		if value1 == '4' then
			makeLuaText("newBpm", "BPM changed to 213", 1280, 0.0, 150)
			setTextSize("newBpm", 32)
			setTextAlignment("newBpm", "left")
			setObjectCamera("newBpm", "other")
			addLuaText("newBpm")

			runTimer("gone", 4, 1)
		end

		if value1 == '5' then
			if value2 == '1' then
				makeLuaSprite("lolOk", '', 0, 0)
				makeGraphic("lolOk", 1920, 1080, "FFFFFF")
				setObjectCamera('lolOk', 'other')
				addLuaSprite("lolOk")

				makeLuaSprite("lolOk2", '', 0, 0)
				makeGraphic("lolOk2", 1920, 1080, "000000")
				setObjectCamera('lolOk2', 'other')
				setProperty("lolOk2.alpha", 0)
				doTweenAlpha("ok", "lolOk2", 1, 2, "linear")
				addLuaSprite("lolOk2")
			end

			setProperty("camZoom.x", 2)
		end

		if value1 == '6' then
			twoOnly = (value2 == '1' and true or false)
		end
	end
end

function onTimerCompleted(tag)
	if tag == "gone" then
		doTweenX("byebyebpm", "newBpm", -600, 2, "sineIn")
	end
end