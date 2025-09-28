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

local utils = require("mods.scripts.Utils")

local back = false
local make = 0
local allowAngular = false

function onCreatePost()
	local w = utils.getTimeBySection(8)

	makeLuaSprite("blurStr", "", 1)
	makeLuaSprite('mirror', '', 4, 1)
	doTweenX("mlory", "mirror", 1, w, "cubeOut")

	makeLuaSprite("bg", "vul", -140, -120)
	setProperty("bg.flipY", true)
	scaleObject("bg", 1.33, 1.33)
	addLuaSprite("bg")

	utils.addHaxeLibs()
	runHaxeCode([[
		var timeTHing:Float = ]] .. w .. [[;
		for (i in 0...4) {
			var myAss:FlxBackdrop = new FlxBackdrop(Paths.image("vulClones"));
			myAss.scale.set(0.2, 0.2);
			myAss.alpha = 0;
			game.gfGroup.add(myAss);

			new FlxTimer().start(0.01, e -> {
				var tyme:Float = Conductor.songPosition - (i * 40);
				myAss.y += ((Math.sin(tyme / 240) / 4) + 1) * 11;
				myAss.x = Math.sin(tyme / 720) * 360;
				myAss.angle++;
			}, 0);

			new FlxTimer().start(timeTHing + (0.2 * i), e -> {
				FlxTween.tween(myAss, {alpha: .14}, timeTHing);
			});
		}

		for (i in 0...2) {
			var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(2440, 840, [0, 0xFF5bdd72], 1);
        	gradSprite.x = -90;
        	gradSprite.y = i == 0 ? 76 : -328;
			gradSprite.angle = i == 0 ? 0 : 180;
        	game.gfGroup.add(gradSprite);

			new FlxTimer().start(0.01, e -> {
				gradSprite.alpha = (Math.sin(Conductor.songPosition / (Conductor.stepCrochet * 4)) / 8) + 0.5;
			}, 0);
		}
	]])

	for i=1, 2 do
		local shock = "gTrans" .. (i == 2 and "Bye" or "")
		makeLuaSprite(shock, "", -140, -120)
		makeGraphic(shock, 1920, 1080, "000000")
		scaleObject(shock, 1.33, 1.33)
		addLuaSprite(shock)

		if i == 2 then
			doTweenX("hrrr", "blurStr", 0, w)
			doTweenAlpha("del" .. shock, shock, 0, w)
			utils.flash("other", "000000", w)
		end
	end

	makeLuaSprite("vigb", "vignetteButWhite", 0.0, 0.0)
	setObjectCamera("vigb", "other")
	setProperty("vigb.alpha", 0)
	addLuaSprite("vigb", true)

	setProperty("cameraSpeed", 100000)

	if not shadersEnabled then return end
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	initLuaShader("vulg")
	initLuaShader("blur4vessel")
	initLuaShader("mirror")
	initLuaShader("gray")
	initLuaShader("wavy")
	initLuaShader("hotlineVHS")
	initLuaShader("pixel")
	addShadersToAllCameras({"blur4vessel", "mirror", "pixel"})
	setSpriteShader("bg", "vulg")
	setShaderFloat("bg", "SPEED", 0.25)
	for k, v in pairs({"x", "y", "angle"}) do
		local r = 6
		local t = 'cubeInOut'

		if v == "angle" then
			r = 90
			t = 'sineInOut'
		end

		setShaderValue('mirror', v, getRandomFloat(-r, r))
		doTweenShaderValue('bruh' .. k, 'mirror', v, 0, w, t)
	end
	setProperty("blurStr.x", 16)
	doTweenX("mrr", "blurStr", 0, w)
end

function onUpdate()
	local t = getSongPosition()/1000
	triggerEvent("Camera Follow Pos", 964, 549)

	setProperty("gTrans.alpha", (math.sin(t) / 4) + 0.5)
	setProperty("boyfriend.x", 1288 + (math.sin(t * 1.25) * 22))
	setProperty("boyfriend.y", 310 + (math.sin(t * 1.4) * 140))
	setProperty("boyfriend.angle", math.sin(t * .9) * 2.5)
	setProperty("dad.x", -300 + (math.sin(t * 1.33) * 18))
	setProperty("dad.y", -200 + (math.sin(t * 1.1) * 240))
	setProperty("dad.angle", math.sin(t * 1.1) * 3.33)

	if not shadersEnabled then
		setProperty("bg.angle", math.sin(t) * 2.5)
		return
	end
	local power = getProperty("blurStr.x") + ((getProperty("camHUD.zoom") * 32) - 32)
	setShaderFloat("bg", "iTime", (math.sin(t) * 4) + 24)
	setShaderFloat("bg", "SPEED", (getProperty("camHUD.zoom") * 2) - 1.75)
	setShaderValue('blur4vessel', 'focusPower', power)
	setShaderValue('blur4vessel', 'focusDetail', (power*25)+2)
	setShaderValue('mirror', 'zoom', getProperty('mirror.x'))
	if allowAngular then setShaderValue('mirror', 'angle', (getProperty('mirror.x')*8)-8) end
	setShaderValue("pixel", "PIXEL_SIZE", getProperty("mirror.y"))
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			allowAngular = true
			utils.flash("other", "FFFFFF", 1)
			set_blurStr(2)
		end

		if value1 == '2' then
			local v = tonumber(value2) == nil and 1 or tonumber(value2)
			if v == 1 then
				local add = getProperty("dad.scale.x") + 1.1

				scaleObject("dad", add, add)

				doTweenX("ds1", "dad.scale", 1, 0.8, "sineOut")
				doTweenY("ds2", "dad.scale", 1, 0.8, "sineOut")
			else
				scaleObject("dad", v, v)
			end
		end

		if value1 == '3' then
			utils.fade("other", "000000", utils.getTimeBySection(0.25))

			doTweenX("wooooooo", "blurStr", 4, utils.getTimeBySection(0.25), "sineIn")
		end

		if value1 == '4' then
			if value2 == '' then
				setProperty("mirror.x", .2)
				doTweenX("mlory", "mirror", 1, utils.getTimeBySection(8), "sineOut")

				local ease = {
				    {"back", "circ", "cube", "elastic", "expo"},
				    {"In", "InOut", "Out"}
				}

				function rd()
					return ease[1][getRandomInt(1, #ease[1])] .. ease[2][getRandomInt(1, #ease[2])]
				end

				for i = 1, 640 do
					local e = "ballin" .. i
					local t = getRandomFloat(utils.getTimeBySection(6), utils.getTimeBySection(8))
					makeLuaSprite(e, "sparkly", getRandomInt(-650, 1700), getRandomInt(-200, 800))
					setProperty(e .. ".alpha", 0.33)
					doTweenX("urg1" .. e, e, getRandomInt(-650, 1700), t, rd())
					doTweenY("urg2" .. e, e, getRandomInt(-480, 880), t, rd())
					doTweenAlpha("del" .. e, e, 0, t, rd())
					addLuaSprite(e, true)
				end

				utils.flash("other", "000000", utils.getTimeBySection(8))
			end

			if shadersEnabled then
				addShadersOnCamera("camGame",  {"gray", "wavy", "hotlineVHS"})
				addShadersOnCamera("camHUD",   {"gray", "wavy"})
				addShadersOnCamera("camOther", {"gray", "wavy"})

				setShaderValue("wavy", "speed", 0.8)
				setShaderValue("wavy", "waveAmount", 0.005)
			end

			setProperty("camZoomingDecay", 0.4)

		end

		if value1 == '5' then
			setProperty("camZoomingDecay", 1)

			if shadersEnabled then
				removeShadersOnCamera("camGame",  {"gray", "wavy", "hotlineVHS"})
				removeShadersOnCamera("camHUD",   {"gray", "wavy"})
				removeShadersOnCamera("camOther", {"gray", "wavy"})
			end

			triggerEvent("Trigger", "1", "")
		end

		if value1 == '6' then
			setProperty("vigb.color", getColorFromHex(value2))
			setProperty("vigb.alpha", 0.5)

			cancelTween("vvv")
			doTweenAlpha("vvv", "vigb", 0, utils.getTimeBySection(.5), "sineOut")
		end

		if value1 == '7' then
			doTweenX("trigger2", "mirror", .2, utils.getTimeBySection(2), "sineIn")
			utils.fade("other", "000000", utils.getTimeBySection(2))
		end

		if value1 == '8' then
			doTweenY("gggg", "mirror", 8, utils.getTimeBySection(1.5))

			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, '000000')
			setProperty("black.alpha", 0)
			doTweenAlpha('black_', 'black', 1, 0.8, '')
			setObjectCamera('black', 'other')
			addLuaSprite('black')

			if luaTextExists("info") then
				doTweenAlpha("fdfdf", "info", 0, 0.8)
    		end
		end

		if value1 == '9' then
			make = make + 1

			local t = utils.getTimeBySection(0.8)
			local e = "beepboop" .. make
			makeLuaSprite(e, "", 0.0, 720)
			makeGraphic(e, 1280, 16, "FFFFFF")
			setObjectCamera(e, "other")
			doTweenY("1" .. e, e, 520, t, "backOut")
			doTweenY("2" .. e, e .. ".scale", 0, t, "easeOut")
			doTweenAlpha("3" .. e, e, 0, t, "")
			addLuaSprite(e, true)
		end

		if value1 == '10' then
			doTweenX("mmmmm", "mirror", 8, utils.getTimeBySection(2), "sineIn")
		end

		if value1 == '11' then
			cancelTween("mmmmm")
			setProperty("mirror.x", 1)
		end
	end

	if eventName == 'Add Camera Zoom' then
		back = not back
		setProperty("blurStr.y", back and 8 or -8)
		doTweenY("ddddd", "blurStr", 0, 0.4, "sineOut")
	end
end

function onTweenCompleted(tag)
	if stringStartsWith(tag, "del") then
		removeLuaSprite(string.sub(tag, 4, #tag))
	elseif tag == "wooooooo" then
		triggerEvent("Trigger", "1")
		set_blurStr(1)
	elseif tag == "trigger2" then
		triggerEvent("Trigger", "4", "")
	end
end

function set_blurStr(value)
	setProperty("blurStr.x", value)
	cancelTween("zzzz")
	doTweenX("zzzz", "blurStr", 0, 2, "linear")
end