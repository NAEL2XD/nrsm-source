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
local lengths = {
	sect1 = 0
}

local zoomedIn = false
local allowBopping, leftBop = false, false

function onCreatePost()
	lengths.sect1 = utils.getTimeBySection(1)

	makeLuaSprite("bg", "larry background", -665, -250)
	scaleObject("bg", 2.7, 2.5)
	setScrollFactor("bg", 0.3, 0.3)
	addLuaSprite("bg")

	for i=1, 32 do
		local e = "hexa" .. i
		makeLuaSprite(e, "hexagone", -50, -200)
		setProperty(e .. ".color", getColorFromHex("00FF00"))
		setScrollFactor(e, 0.55, 0.55)
		addLuaSprite(e)
	end

	for i=1, 128 do
		local e = "bullshit" .. i
		makeLuaSprite(e, "", 1400 - (i * 16), 0)
		makeGraphic(e, 18, 1200, utils.getRandomColor())
		setProperty(e .. ".alpha", 0)
		setScrollFactor(e, 0.66, 0.66)
		addLuaSprite(e)
	end

	makeLuaSprite("platyformy", "thefuckingfloor", -400, 600)
	scaleObject("platyformy", 1.8, 1.8)
	addLuaSprite("platyformy")

	makeLuaSprite('black', '', 0, 0)
	makeGraphic('black', 1920, 1080, '000000')
	doTweenAlpha('black', 'black', 0, utils.getTimeBySection(32))
	setObjectCamera('black', 'other')
	addLuaSprite('black')

	makeLuaSprite("sprint", "", 0, 1)

	if not shadersEnabled then return end
	require("mods.scripts.ShaderHandler")
	initShaderHandler()
	initLuaShader("fastatic")
	initLuaShader("chrom")
	addShadersOnCamera("camGame", {"fastatic", "chrom"})
	addShadersOnCamera("camHUD", {"fastatic", "chrom"})
	addShadersOnCamera("camOther", {"fastatic", "chrom"})
	setShaderValue("chrom", "aberration", 0.008)
	setShaderValue("fastatic", "strength", 0.01)
end

function onUpdate(elapsed)
	local t = getSongPosition() / 1000
	setProperty("bg.angle", math.sin(t * 2) * 2)

	t = (t + getProperty("sprint.x")) / 4 -- speed
	for i=1, 32 do
		local s = ((t - (i / 4)) * 1) % 4 -- close to hexrays
		local e = "hexa" .. i
		scaleObject(e, s / 1.75, s / 1.75)
		setProperty(e .. ".x", 500 - (603 * (s / 1.75)))
		setProperty(e .. ".y", 300 - (695.5 * (s / 1.75)))
	end

	if getProperty("sprint.y") ~= 1 then
		triggerEvent("Set Camera Zoom", getProperty("sprint.y"), nil)
		setProperty("camGame.angle", (getProperty("sprint.y") - 1) * 40)
		setProperty("camHUD.angle", (getProperty("sprint.y") - 1) * 70)
		setProperty("black.alpha", math.abs(getProperty("sprint.y") - 1) * 1.25)
	end
end

function onBeatHit()
	if curBeat % 2 == 0 then
		if allowBopping then
    	    setProperty('camGame.angle', 2.5 - (leftBop and 5 or 0))
    	    setProperty('camHUD.angle', 4 - (leftBop and 8 or 0))
    	    doTweenAngle('ok1', 'camGame', 0, 220 / curBpm, 'cubeOut')
    	    doTweenAngle('ok2', 'camHUD', 0, 220 / curBpm, 'cubeOut')
    	    triggerEvent('Add Camera Zoom', "", "")
    	    leftBop = not leftBop

			doTweenX("spirn", "sprint", getProperty("sprint.x") + 1, lengths.sect1 / 2, "sineOut")
    	end
	end
end

function onEvent(eventName, value1, value2, strumTime)
	if eventName == 'Trigger' then
		-- Boppy mc bop
		if value1 == '1' then
			for i=1, 128 do
				if getRandomBool(10) then
					local e = "bullshit" .. i
					local tw = e .. "YAY"
					
					for j=1, 2 do
						cancelTween(tw .. j)
					end

					setProperty(e .. ".alpha", 1)
					setProperty(e .. ".y", getRandomInt(250, 600))
					
					doTweenAlpha(tw .. 1, e, 0, lengths.sect1, "sineIn")
					doTweenY(tw .. 2, e, 700, lengths.sect1, "sineIn")
				end
			end
		end

		if value1 == '2' then
			zoomedIn = not zoomedIn
			setProperty("defaultCamZoom", zoomedIn and 1 or 0.65)
			doTweenAlpha('black', 'black', zoomedIn and 0.15 or 0, lengths.sect1)
		end

		if value1 == '3' then
			utils.cinematic(value2)
		end

		if value1 == '5' then
			allowBopping = not allowBopping
		end

		if value1 == '6' then
			makeLuaText("toil", "This outro is loooooong.", 1280, 0.0, 560)
			setTextSize("toil", 28)
			setObjectCamera("toil", "other")
			setProperty("toil.alpha", 0)
			doTweenAlpha("dfhdjhf", "toil", 0.6, utils.getTimeBySection(31.5), "linear")
			addLuaText("toil")
		end

		if value1 == '7' then
			removeLuaText("toil")

			doTweenY("itft", "sprint", 0.2, utils.getTimeBySection(32), "linear")
		end
	end
end