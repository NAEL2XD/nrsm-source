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

local shakeIntensity = 0
local bpms = {590, 37760, 45312, 50347, 75520, 90624, 100693, 151040, 302080}

function onCreatePost()
	makeLuaSprite("bg", "myrworld", -2600, -1600)
	setScrollFactor("bg", 0.3, 0.3)
	scaleObject("bg", 4, 4)
	if not shadersEnabled then
		doTweenAngle("lol", "bg", 100000, 8000, "linear")
	end
	addLuaSprite("bg")

	makeLuaSprite("shading", "", 0, 0)
	makeGraphic("shading", 1920, 1080, "343c38")
	setProperty("shading.alpha", 0.33)
	setObjectCamera("shading", "other")
	addLuaSprite("shading")

	makeLuaSprite('black', '', 0, 0)
	makeGraphic('black', 1920, 1080, '000000')
	doTweenAlpha('black', 'black', 0, 6.50)
	setObjectCamera('black', 'other')
	addLuaSprite('black')

	setProperty("dad.alpha", 0)
	setProperty("camHUD.alpha", 0)

	if not shadersEnabled then return end
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	initLuaShader('myriad')
	initLuaShader("chrom")
	initLuaShader("gray")
	addShadersOnCamera("camHUD",  {"gray", "chrom"})
	addShadersOnCamera("camGame", {"gray", "chrom"})
	addShaderOnSprite("bg", "myriad")
	setShaderValue('chrom', 'aberration', 0.004)
end

function onUpdate(elapsed)
	setProperty("defaultCamZoom", (mustHitSection and curBeat < 2624) and 0.8 or 0.2)
	triggerEvent("Screen Shake", "0.1, " .. shakeIntensity, "0.1, " .. shakeIntensity)
	shakeIntensity = 0
end

function opponentNoteHit()
	shakeIntensity = shakeIntensity + 0.0008
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			if value2 == '1' then
				makeLuaSprite("dummyBA", "", -6000, -4000)
				makeGraphic("dummyBA", 2800, 1600, "FFFFFF")
				scaleObject("dummyBA", 12, 12)
				addLuaSprite('dummyBA')

				makeLuaSprite("dummy2", "", 0, 0)
				makeGraphic("dummy2", 1920, 1080, "FFFFFF")
				setObjectCamera("dummy2", "other")
				doTweenAlpha("ow", "dummy2", 0, 1, "linear")
				addLuaSprite('dummy2')

				setProperty("boyfriend.color", getColorFromHex("000000"))
				setProperty("dad.color", getColorFromHex("000000"))
				--setProperty("camHUD.color", getColorFromHex("000000"))
				setProperty("camHUD.alpha", 1)
				setProperty("camZooming", false)
			elseif value2 == '2' then
				doTweenAlpha("hidad", "dad", 1, 13.01, "linear")
			elseif value2 == '3' then
				setProperty("dummy2.alpha", 0)
				removeLuaSprite("dummyBA")
				doTweenAlpha("ow", "dummy2", 0, 1, "linear")

				setProperty("boyfriend.color", getColorFromHex("FFFFFF"))
				setProperty("dad.color", getColorFromHex("FFFFFF"))
				setProperty("camZooming", true)
			end
		end

		if value1 == '2' then
			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, 'FFFFFF')
			doTweenAlpha('black', 'black', 0, 1)
			setObjectCamera('black', 'other')
			addLuaSprite('black')
		end

		if value1 == '3' then
			if value2 == 'make' then
				for i=1, #bpms do
					local e = "bpmShown" .. i
					makeLuaText(e, bpms[i], 1280, -45-(#bpms * 50) + ((i-1) * 120), 850)
					setTextColor(e, i == 1 and "FFFFFF" or "676767")
					setTextSize(e, 29)
					doTweenY("wee" .. e, e, 670, 0.5, "cubeOut")
					setObjectCamera(e, "other")
					addLuaText(e)
				end

				makeLuaText("bpmLol", "BPM:", 1280, 0, 800)
				setTextSize("bpmLol", 70)
				setTextBorder("bpmLol", 4, "000000")
				setObjectCamera("bpmLol", "other")
				doTweenY("wepew", "bpmLol", 600, 0.5, "cubeOut")
				addLuaText("bpmLol")
				return
			elseif value2 == 'del' then
				for i = 1, #bpms do
					doTweenY("bye" .. i, "bpmShown" .. i, 850, 1, "sineIn")
				end
				doTweenY("beeb", "bpmLol", 800, 1, "sineIn")

				if not shadersEnabled then return end
				setShaderValue('chrom', 'aberration', 0.004)
				return
			end

			local num = tonumber(value2)
			if (num > 0 and num < 10) then
				for i = 1, #bpms do
					setTextColor("bpmShown" .. i, i == num and "FFFFFF" or "676767")
				end

				if not shadersEnabled then return end
				doTweenShaderValue('bitch', 'chrom', 'aberration', 0.008 * num, 0.2, "sineOut")
			end
		end

		if value1 == '4' then
			setProperty("dad.alpha", 0)

			if value2 == '1' then
				makeLuaSprite('black', '', 0, 0)
				makeGraphic('black', 1920, 1080, '000000')
				setProperty("black.alpha", 0)
				doTweenAlpha('black', 'black', 0.5, 0.5)
				setObjectCamera('black', 'other')
				addLuaSprite('black')
			elseif value2 == '2' or value2 == '3' then
				makeLuaSprite("lyr", "myrtext" .. tonumber(value2)-1, 0, 0)
				setObjectCamera("lyr", "other")
				scaleObject("lyr", 0.66, 0.66)
				screenCenter("lyr")
				addLuaSprite("lyr")
			elseif value2 == '4' then
				doTweenAlpha("byebye1", "black", 0, 0.5, "linear")
				doTweenAlpha("byebye2", "lyr", 0, 0.5, "linear")

				makeLuaSprite('black2', '', 0, 0)
				makeGraphic('black2', 1920, 1080, '000000')
				setProperty("black2.alpha", 0)
				doTweenAlpha('black2', 'black2', 1, 13.01, 'linear')
				setObjectCamera('black2', 'other')
				addLuaSprite('black2')
			end
		end
	end
end