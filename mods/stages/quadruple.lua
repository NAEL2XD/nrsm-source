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
local moveCam = false
local leftBop = false
local allowBopping = false
local yesShown = false
local particleRan = false
local intensity = 0

local listsOfBPMS = {588, 1176, 2352, 4704, 9408, 18816, 301056}
local curNum = 1

function updateIntensity(intense)
    intensity = intense

    setProperty("vig.alpha", 0)
    if shadersEnabled then setShaderValue("wavy", "allowRGB", 0) end
    utils.switch(intensity, {
        {
            case = 0,
            func = function ()
                if difficultyName == "Normal" then triggerEvent("Change Scroll Speed", "1", 1) end

                if shadersEnabled then
                    setShaderValue("wavy", "waveAmount", 0.005)
                    setShaderValue("wavy", "speed", 1)
                    setShaderValue("glow", "glowIntensity", 0.1)
                    setShaderValue("chrom", "aberration", 0.01)
                end
            end
        },
        {
            case = 1,
            func = function ()
                if shadersEnabled then
                    setShaderValue("wavy", "waveAmount", 0.01)
                    setShaderValue("wavy", "speed", 2)
                    setShaderValue("glow", "glowIntensity", 0.6)
                    setShaderValue("chrom", "aberration", 0.02)
                end
            end
        },
        {
            case = 2,
            func = function ()
                if shadersEnabled then setShaderValue("glow", "glowIntensity", 0.9) end
            end
        },
        {
            case = 3,
            func = function ()
                setProperty("vig.alpha", 0.15)

                if difficultyName == "Normal" then triggerEvent("Change Scroll Speed", "2", utils.getTimeBySection(4)) end

                if shadersEnabled then
                    setShaderValue("glow", "glowIntensity", 1.5)
                    setShaderValue("wavy", "waveAmount", 0.02)
                    setShaderValue("wavy", "speed", 4)
                    setShaderValue("wavy", "allowRGB", 1)
                    setShaderValue("chrom", "aberration", 0.08)
                end
            end
        },
        {
            case = 4,
            func = function ()
                setProperty("vig.alpha", 0.05)

                particleRan = false
                moveCam = false
                allowBopping = false
                yesShown = false

                if difficultyName == "Normal" then triggerEvent("Change Scroll Speed", "4", utils.getTimeBySection(4)) end

                if shadersEnabled then
                    setShaderValue("glow", "glowIntensity", 2.2)
                    setShaderValue("wavy", "waveAmount", 0.1)
                    setShaderValue("wavy", "speed", 24)
                    setShaderValue("chrom", "aberration", 0.24)
                end
            end
        }
    })

    if moveCam then triggerEvent("Trigger", "5", "") end
    triggerEvent("Trigger", "4", "")
end

function onCreatePost()
    makeLuaSprite("quads", "quads", -600, -250)
    scaleObject("quads", 1.7, 1.7)
    addLuaSprite("quads")

    makeLuaSprite("dumbass", "tetrathallus", -600, -200)
    setProperty("dumbass.visible", false)
    addLuaSprite("dumbass")

    makeLuaSprite('black', '', 0, 0)
    makeGraphic('black', 1920, 1080, '000000')
    doTweenAlpha('black', 'black', 0, utils.getTimeBySection(64))
    setObjectCamera('black', 'other')
    addLuaSprite('black')

    makeLuaSprite("dialog")
    makeGraphic("dialog", 1920, 1080, "000000")
    setProperty("dialog.alpha", 0)
    setObjectCamera("dialog", "other")
    addLuaSprite("dialog")

    makeLuaText("dialogText", "", 1280, 0.0, 0.0)
    setTextSize("dialogText", 32)
    setTextFont("dialogText", "PressStart2P.ttf")
    setObjectCamera("dialogText", "other")
    screenCenter("dialogText")
    addLuaText("dialogText")

    makeLuaText("bpmShit", "BPM: 588", 1280, 0.0, 0.0)
    setTextSize("bpmShit", 46)
    setTextFont("bpmShit", "PressStart2P.ttf")
    setObjectCamera("bpmShit", "other")
    scaleObject("bpmShit", 1, 1.1)
    screenCenter("bpmShit")
    setProperty("bpmShit.alpha", 0)
    addLuaText("bpmShit")

    makeLuaSprite("vig", "vignetteButWhite", 0.0, 0.0)
    setProperty("vig.alpha", 0)
    setObjectCamera("vig", "hud")
    addLuaSprite("vig")

    makeLuaText("WARN", "SEIZURE WARNING!! If you have seizure please click off.", 1280, 0.0, 0.0)
    setTextColor("WARN", "ff00000")
    setTextSize("WARN", 26)
    setTextFont("WARN", "PressStart2P.ttf")
    setObjectCamera("WARN", "other")
    setProperty("WARN.y", 120)
    runTimer("gogobyest", shadersEnabled and utils.getTimeBySection(80) or utils.getTimeBySection(32), 1)
    addLuaText("WARN")

    setTextFont('info', 'PressStart2P.ttf')
    setTextFont('scoreTxt', 'PressStart2P.ttf')
    setTextFont('EngineWatermark', 'PressStart2P.ttf')
    setTextFont('timeTxt', 'PressStart2P.ttf')
    setTextFont('botplayTxt', 'PressStart2P.ttf')

    runTimer("spawnParticles", 0.05, 0)

    if not shadersEnabled then return end
    require("mods.scripts.ShaderHandler")
    initShaderHandler()
    initLuaShader("glow")
    initLuaShader("pixel")
    initLuaShader("wavy")
    initLuaShader("quadruple")
    initLuaShader("chrom")
    initLuaShader("hotlineVHS")
    addShadersOnCamera("camGame",  {"glow", "pixel", "wavy", "chrom", "hotlineVHS"})
    addShadersOnCamera("camHUD",   {"glow", "pixel", "wavy", "chrom"})
    addShadersOnCamera("camOther", {"glow", "pixel", "wavy", "chrom"})
    addShaderOnSprite("quads", "quadruple")
    setShaderValue("pixel", "PIXEL_SIZE", 128)
    setShaderValue("wavy", "waveAmount", 0.005)
    setShaderValue("wavy", "speed", 1)
    setShaderValue("wavy", "allowRGB", 0)
    setShaderValue("glow", "glowIntensity", 0.1)
    setShaderValue("chrom", "aberration", 0.01)
    doTweenShaderValue("shading", "pixel", "PIXEL_SIZE", 4, utils.getTimeBySection(64), "easeOut")
end

function onSectionHit()
    if allowBopping then
        setProperty('camGame.angle', 2.5 - (leftBop and 5 or 0))
        setProperty('camHUD.angle', 4 - (leftBop and 8 or 0))
        doTweenAngle('ok1', 'camGame', 0, 220 / curBpm, 'cubeOut')
        doTweenAngle('ok2', 'camHUD', 0, 220 / curBpm, 'cubeOut')
        triggerEvent('Add Camera Zoom', 0.5, 0.2)
        leftBop = not leftBop
    end
end

function onUpdate()
    local t = getSongPosition() / 1000
    local a, b, c, d = 3, 5, 16, 180

    if intensity >= 2 then
        a = a * 6
        c = 320
        if intensity == 4 then
            a = a * 6
            c = 520

            local AAAA = intensity * intensity
            triggerEvent("Screen Shake", AAAA, AAAA / 2)
            triggerEvent('Add Camera Zoom', 0.001, 0.001)
        end
    end

    setProperty("dumbass.x", (math.sin(t * a) * c) + 240)
    setProperty("dumbass.y", (math.sin(t * b) * d) + 90)

    setProperty("defaultCamZoom", moveCam and 1 or 0.8)
    if not moveCam then
        setProperty("cameraSpeed", 10000)
        triggerEvent("Camera Follow Pos", 710, 480)
    else
        setProperty("cameraSpeed", 2)
        if mustHitSection then
            triggerEvent("Camera Follow Pos", 710, 600)
        else
            triggerEvent("Camera Follow Pos", 710, 390)
        end
    end

    screenCenter("bpmShit")
    setTextSize("bpmShit", 46)
    if curNum ~= 1 then
        local n = ((curNum * curNum) * 2) * (intensity == 4 and 3 or 1)
        setProperty("bpmShit.x", getProperty("bpmShit.x") + getRandomFloat(-n, n))
        setProperty("bpmShit.y", getProperty("bpmShit.y") + getRandomFloat(-n, n))

        if intensity == 4 then
            setTextSize("bpmShit", math.abs(getRandomInt(-n, n)))
        end
    end
end

function onEvent(eventName, value1, value2)
    if eventName == "Trigger" then
        -- Text shit
        if value1 == "1" then
            if value2 == "remAll" then
                setTextString("dialogText", "")
                return
            end

            setProperty("dialogText.alpha", 1)
            setProperty("dialogText.text", getProperty("dialogText.text") .. string.upper(value2))
        end

        -- Dialog bullshit
        if value1 == "2" then
            local val = 0.6 / (intensity + 1)
            yesShown = not yesShown
            doTweenAlpha("haheho", "dialog", yesShown and val or 0, utils.getTimeBySection(1), "linear")
        end

        -- Camera stupid flash b
        if value1 == "3" then
            if value2 == "" then value2 = "FFFFFF" end
            cameraFlash("other", value2, 1)
            if curBeat <= 66 * 4 then
                setProperty("dumbass.visible", true)
                setProperty("dialogText.alpha", 0)
                setProperty("bpmShit.alpha", 0.15)
            end
        end

        -- Pixels tween
        if value1 == "4" then
            if not shadersEnabled then
                triggerEvent("Trigger", "3", "")
                return
            end
            setShaderValue("pixel", "PIXEL_SIZE", 512)
            doTweenShaderValue("shading", "pixel", "PIXEL_SIZE", 4, utils.getTimeBySection(0.66), "easeOut")
        end

        -- Move cam focus thing
        if value1 == "5" then
            moveCam = not moveCam
            doTweenAlpha("hithere", "black", moveCam and 0.15 or 0, 0.33, "linear")
        end

        -- Move cam focus thing
        if value1 == "6" then
            updateIntensity(tonumber(value2))
        end

        -- BPM Updater
        if value1 == "7" then
            curNum = tonumber(value2)
            setTextString("bpmShit", "BPM: "..listsOfBPMS[curNum])
        end

        -- Bopping simulator
        if value1 == "8" then
            allowBopping = not allowBopping
        end

        if value1 == "9" then
            setProperty("black.alpha", 0.66)
            doTweenAlpha('black', 'black', 0, utils.getTimeBySection(32))
        end

        if value1 == "10" then
            particleRan = not particleRan
        end

        if value1 == "11" then
            doTweenX("byyye1", "dumbass.scale", 0, utils.getTimeBySection(8), "easeIn")
            doTweenY("byyye2", "dumbass.scale", 0, utils.getTimeBySection(8), "easeIn")
        end

        if value1 == "12" then
            doTweenAlpha("byethere", "black", 1, utils.getTimeBySection(8), "linear")

            if not shadersEnabled then return end
            doTweenShaderValue("byeeyeey", "pixel", "PIXEL_SIZE", 128, utils.getTimeBySection(8), "easeIn")
        end
    end
end

local particle = 0
function onTimerCompleted(tag, loops, loopsLeft)
	if tag == "spawnParticles" then
        if not particleRan then return end
		particle = particle + 1
		local time = getRandomFloat(2, 4)
		local e = "party" .. particle
		makeLuaSprite(e, "", getRandomFloat(-960, 960) + 600, 1300)
		makeGraphic(e, 64, 64, utils.getRandomColor())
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
	elseif tag == "gogobyest" then
        doTweenY("mt", "WARN.scale", 0, 2, "linear")
    end
end

function onTweenCompleted(tag)
    if tag == "mt" then
        removeLuaText("WARN")
    end
end