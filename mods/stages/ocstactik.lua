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
local camWee = false

function onCreatePost()
	makeLuaSprite("dummy", "sky night", -1600, -900)
	scaleObject("dummy", 5, 5)
	addLuaSprite("dummy")

	makeLuaSprite("bg", "diastatikos", -1600, -1600)
	scaleObject("bg", 8, 10)
	addLuaSprite("bg")

	util.flash('other', "000000", util.getTimeBySection(16))

	makeLuaSprite("camZoomin", '', 4, 0)
	makeLuaSprite("fishy", '', 0, 0)
	doTweenX("zoomer", "camZoomin", 0.4, util.getTimeBySection(16), "linear")

	util.allowCamZooming(true)

	makeAnimatedLuaSprite("beefydie", "bfdi", 0, 0)
	addAnimationByPrefix("beefydie", "speak", "opened", 16, true)
	addAnimationByPrefix("beefydie", "hapy", "closed", 16, true)
	playAnim("beefydie", "speak")
	scaleObject("beefydie", 0.25, 0.25)
	setProperty("beefydie.alpha", 0)
	addLuaSprite("beefydie", true)

	if not shadersEnabled then return end
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	initLuaShader('wavy')
	initLuaShader('fisheye')
	initLuaShader("chrom")
	initLuaShader("space")
	setSpriteShader("bg", "wavy")
	setSpriteShader("dummy", "space")
	setShaderFloat("bg", "waveAmount", 0.07)
	setShaderFloat("bg", "speed", 2)
	addShadersOnCamera('camGame', {'fisheye', 'chrom', 'skew', 'wavy'})
	addShadersOnCamera('camHUD',  {'fisheye', 'chrom', 'skew', 'wavy'})
	setShaderValue('wavy', 'waveAmount', 0.008)
	setShaderValue('wavy', 'speed', 0.7)
end

function onUpdate()
	local t = getSongPosition()/1000

	setProperty("boyfriend.y", (math.sin(t*1.2)*180)  + 120)
	setProperty("dad.y",       (math.sin(t*1.35)*210) - 900)
	setProperty("boyfriend.angle", (math.sin(t*0.9)*16))
	setProperty("dad.angle",       (math.sin(t*1.1)*14))
	setProperty("bg.alpha", (math.sin(t) / 16) + 0.8)
	setProperty("defaultCamZoom", getProperty("camZoomin.x"))

	setProperty("beefydie.x", getProperty("dad.x") + 990)
	setProperty("beefydie.y", getProperty("dad.y") + 1020)

	cameraSetTarget(mustHitSection and "boyfriend" or "dad")

	if shadersEnabled then
		setShaderFloat("bg", "iTime", t)
		setShaderFloat("dummy", "iTime", t * 4)
		setShaderValue('fisheye', 'strength', getProperty("fishy.x"))

		setShaderValue('skew', 'skewAmount', 0)
		if camWee then
			setShaderValue('skew', 'skewAmount', math.sin(t)/16)
		end
	else
		setProperty("bg.angle", math.sin(t*1.3) * 7.5)
	end

	doTweenAngle("d", "camHUD", 0, 0.5, "linear")
	if camWee then
		doTweenAngle("d", "camHUD", math.sin(t*1.4) * 6, 0.5, "linear")
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		value1 = tonumber(value1)

		if value1 == 1 then
			util.flash('game', "FFFFFF", util.getTimeBySection(1))
		end

		if value1 == 2 then
			doTweenX("zoomer", "camZoomin", value2 == '1' and 2 or 0.4, util.getTimeBySection(1)/1.05, "linear")
		end

		if value1 == 3 then
			setProperty("camZoomin.x", tonumber(value2))
		end

		if value1 == 4 then
			util.cinematic(value2)
		end

		if value1 == 5 then
			doTweenX("fish", "fishy", 2, util.getTimeBySection(1), "cubeIn")

			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, 'FFFFFF')
			setProperty("black.alpha", 0)
			doTweenAlpha('del', 'black', 1, util.getTimeBySection(1), 'linear')
			setObjectCamera('black', 'other')
			addLuaSprite('black')
		end

		if value1 == 6 then
			camWee = value2 == '1'
		end

		if value1 == 7 then
			setProperty("beefydie.alpha", 1)
			playAnim("beefydie", value2)

			if value2 == 'hide' then
				setProperty("beefydie.alpha", 0)
			end
		end

		if value1 == 8 then
			local shitass = util.getTimeBySection(32)
			
			makeLuaSprite('ass', '', 0, 0)
			makeGraphic('ass', 1920, 1080, '000000')
			setProperty("ass.alpha", 0)
			doTweenAlpha('ass', 'ass', 1, shitass, 'linear')
			setObjectCamera('ass', 'other')
			addLuaSprite('ass')

			doTweenAlpha("fuck1", "camHUD", 0, shitass, "linear")
			doTweenZoom("fuck2", "camHUD", 0.3, shitass, "sineIn")
		end
	end
end

function onTweenCompleted(tag)
	if tag == 'fish' then
		setProperty("fish.x", -2)
		doTweenX("bye", "fishy", 0, util.getTimeBySection(1), "sineOut")
	elseif tag == 'del' then
		removeLuaSprite("black")
	end
end