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

local blackAppear = false
local skewLeft    = false
local canBop      = false
local nextBeat    = 0
local shouldBe1   = false
local skewBop     = false

function onCreatePost()
	setProperty("camBopIntensity", 128)

	makeLuaSprite("bg", "weave", 400, 220)
	setScrollFactor("bg", 0, 0)
	scaleObject("bg", .25, .25)
	addLuaSprite("bg")

	makeLuaSprite('halo', 'fuckeral', 0, 0)
	setProperty("halo.antialiasing", false)
	setProperty("halo.color", getColorFromHex("990000"))
	setProperty("halo.alpha", 0.75)
	scaleObject("halo", 2, 2)
	setScrollFactor("halo", 0, 0)
	addLuaSprite('halo')

	makeLuaSprite('hell', 'myearsburn')
	setProperty("hell.antialiasing", false)
	setScrollFactor("hell", 0, 0)
	screenCenter("hell")
	addLuaSprite('hell')

	makeLuaSprite("323232", "", -40, -40)
	makeGraphic("323232", 1400, 80, "242424")
	setObjectCamera("323232", "hud")
	addLuaSprite("323232")

	setScrollFactor("boyfriend", 0, 0)
	setScrollFactor("gf", 0, 0)
	setScrollFactor("dad", 0, 0)

	local swap = {}
	for i=0, 7 do
		if i == 0 then
			for j=0, 7 do
				table.insert(swap, getPropertyFromGroup(j < 4 and "playerStrums" or "opponentStrums", j % 4, "x"))
			end

			local t = utils.getTimeBySection(1)

			makeLuaText("player", "You play on\nthis side!", 1280, -316, 0)
			setTextSize("player", 48)
			setTextFont("player", "mom.ttf")
			setProperty("player.alpha", 0)
			doTweenAlpha("play", "player", 1, t, "linear")
			setObjectCamera("player", "other")
			screenCenter("player", "y")
			addLuaText("player")

			makeLuaSprite("greb", "", 82)
			makeGraphic("greb", 480, 720, "00FF00")
			setProperty("greb.alpha", 0)
			setObjectCamera("greb", "other")
			doTweenAlpha("e", "greb", 0.5, t, "linear")
			addLuaSprite("greb")

			runTimer("escapeHelp", 5)
		end

		setPropertyFromGroup(i < 4 and "opponentStrums" or "playerStrums", i % 4, "x", swap[i+1])
	end

	utils.addHaxeLibs()
	utils.flash("other", "000000", utils.getTimeBySection(8))
	utils.allowCamZooming(false)
	utils.cinematic("0")

	runHaxeCode([[
		var scroll:Int = 0;
		
		var background:FlxBackdrop = new FlxBackdrop(FlxGridOverlay.createGrid(16, 16, 160, 160, true, 0x99e45d5a, 0x0));
        background.cameras = [game.camGame];
        new FlxTimer().start(0.01, e -> {
            background.x = background.x + 0.4;
            background.y = background.y + 0.4;
        }, 0);
		background.scrollFactor.set(0, 0);

		game.insert(game.members.indexOf(game.gfGroup) - 7, background);
	]])

	makeLuaSprite('black', '', 0, 0)
	makeGraphic('black', 1920, 1080, 'FFFFFF')
	setProperty('black.alpha', 0)
	setObjectCamera('black', 'other')
	addLuaSprite('black')

	makeLuaSprite('black2', '', 0, 0)
	makeGraphic('black2', 1920, 1080, '000000')
	setProperty('black2.alpha', 0)
	setObjectCamera('black2', 'other')
	setObjectOrder("black2", 100000)
	addLuaSprite('black2')

	makeLuaSprite("px", "",  8)
	makeLuaSprite("b4v", "", 1)
	makeLuaSprite("sk",  "", 0)

	--[[makeLuaText("d", "d", 1280, 0, 0)
	setTextAlignment("d", "left")
	setTextSize("d", 32)
	setObjectCamera("d", "other")
	addLuaText("d")]]

	setTextFont('info', 'mom.ttf')
	setTextFont('scoreTxt', 'mom.ttf')
	setTextFont('EngineWatermark', 'mom.ttf')
	setTextFont('timeTxt', 'mom.ttf')
	setTextFont('botplayTxt', 'mom.ttf')

	if not shadersEnabled then return end
	require("mods.scripts.ShaderHandler")
	initShaderHandler()
	initLuaShader("blur4vessel")
	initLuaShader("pixel")
	initLuaShader("chrom")
	initLuaShader("hotlineVHS")
	initLuaShader("mwred")
	addShadersToAllCameras({"skew", "chrom"})
	addShadersOnCamera("camGame", {"blur4vessel", "hotlineVHS", "pixel"})
	addShadersOnCamera("camHUD",  {"blur4vessel", "pixel"})
	addShaderOnSprite("bg", "mwred")
	setShaderValue("chrom", "aberration", 0.0025)
	setShaderValue("blur4vessel", "focusPower", 8)
	addGlitchEffect('halo', 1, 10)
end

function onUpdate()
	local t = getSongPosition() / 1000

	setProperty("gf.x", 460 + (math.sin(t * 1.33) * 11))
	setProperty("gf.y", 290 + (math.sin(t * 1.8)  * 24))

	--[[setTextString("d",
		"\nskewLeft: " ..    tostring(skewLeft) ..
		"\nblackAppear: " .. tostring(blackAppear) ..
		"\ncanBop: " ..      tostring(canBop) ..
		"\nnextBeat: " ..    tostring(nextBeat) ..
		"\nshouldBe1: " ..   tostring(shouldBe1) ..
		"\nskewBop: " ..     tostring(skewBop)
	)]]

	if not shadersEnabled then
		screenCenter("halo")

		local x, y = getProperty("halo.x"), getProperty("halo.y")

		setProperty("halo.x", x + math.sin(t / 2) * 200)
		setProperty("halo.y", y + math.sin(t / 2.5)  * 128)
		return
	end

	setShaderValue("blur4vessel", "focusDetail", getProperty("b4v.x") + getProperty("camHUD.zoom") - 1)
	setShaderValue("skew",        "skewAmount",  getProperty("sk.x"))
	setShaderValue("pixel",       "PIXEL_SIZE",  (getProperty("px.x") / 2) * runHaxeCode("return Application.current.window.width/1280;"))
end

local sings = {"LEFT", "DOWN", "UP", "RIGHT"}
function goodNoteHit(_, noteData)
	playAnim("gf", "sing" .. sings[noteData + 1], true)
end

function noteMiss(_, noteData)
	playAnim("gf", "sing" .. sings[noteData + 1] .. "miss", true)
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			utils.allowCamZooming(true)

			setProperty("b4v.x", getProperty("b4v.x") + 9)
			doTweenX("move", "b4v", 1, utils.getTimeBySection(1), "sineOut")
			triggerEvent("Add Camera Zoom", "0.5", "")

			if value2 == '' or skewBop then
				skewLeft = not skewLeft
				setProperty("sk.x", skewLeft and .1 or -.1)
				doTweenX("sss", "sk", 0, utils.getTimeBySection(0.5), "sineOut")
			end
		end

		if value1 == '2' then
			doTweenAlpha("revert", "black", 1, utils.getTimeBySection(1), "linear")
		end

		if value1 == '3' then
			blackAppear = not blackAppear
			setProperty('black2.alpha', blackAppear and 1 or 0)
		end

		if value1 == '4' then
			setProperty("black.alpha", 1)
			setProperty("px.x", 8)
			doTweenAlpha("z", "black", 0, utils.getTimeBySection(1), "linear")
		end

		if value1 == '5' then
			canBop = not canBop
		end

		if value1 == '6' then
			shouldBe1 = not shouldBe1
		end

		if value1 == '7' then
			skewBop = not skewBop
		end

		if value1 == '8' then
			utils.cinematic(value2)
		end

		if value1 == '9' then
			doTweenX("moxepx", "px", tonumber(value2), utils.getTimeBySection(.95), "linear")
		end

		if value1 == '10' then
			doTweenX("d", "b4v",  24, utils.getTimeBySection(8), "linear")
			doTweenAlpha("z", "black", 1, utils.getTimeBySection(8), "linear")
			setProperty("black.color", 0xFF000000)
		end
	end

	if eventName == 'Camera Bopping' then
		nextBeat = tonumber(value1)
	end
end

function onBeatHit()
	if canBop and curBeat % nextBeat == (shouldBe1 and 1 or 0) then
		triggerEvent("Trigger", "1", " ")

		if not shadersEnabled then return end
		setShaderValue("chrom", "aberration", 0.005)
		doTweenShaderValue("ch", "chrom", "aberration", 0.0025, utils.getTimeBySection(nextBeat / 4), "sineOut")
	end
end

function onTimerCompleted(tag)
	if tag == "escapeHelp" then
		local hurbs = {"player", "greb"}

		for k, v in pairs(hurbs) do
			doTweenAlpha("hurb" .. k, v, 0, utils.getTimeBySection(1), "linear")
		end
	end
end

function onTweenCompleted(tag)
	if tag == "revert" then
		doTweenAlpha("p", "black", 0, utils.getTimeBySection(0.25), "linear")
		triggerEvent("Trigger", "1", " ")
	end
end