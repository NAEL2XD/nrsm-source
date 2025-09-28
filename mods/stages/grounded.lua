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

local allowBopping = false
local leftBop = true
local oldB = false
local PURPLE = "411fda"
local inSpace = false
local spriteLolw = {}
local badShake = false
local shakeStrength = 0
local zoomOut = false

function onCreatePost()
    initLuaShader("nightSky")
    initLuaShader("space")

    makeLuaSprite('intro', '', -1100, -700)
    makeGraphic("intro", 4096, 2304, "000000")
    setObjectCamera("intro", "other")
    doTweenAlpha("fsqdmljk", "intro", 0, 23.7, "linear")
    addLuaSprite("intro")

    makeLuaSprite('dummy', '', -1100, -700)
    makeGraphic("dummy", 4096, 2304, "000000")
    addLuaSprite("dummy")

    makeLuaSprite("sky", "sky night", -1100, -700)
    scaleObject("sky", 0.8, 0.8)
    setScrollFactor("sky", 0.6, 0)
    setProperty("sky.alpha", 0.3)
    setProperty("sky.angle", 180)
    setSpriteShader("sky", "nightSky")
    addLuaSprite("sky")

    makeLuaSprite("hills", "hills night", -900, -125)
    setScrollFactor("hills", 0.4, 0.75)
    addLuaSprite("hills")

    makeLuaSprite("grass", "grass night", -960, 375)
    setScrollFactor("grass", 0.6, 1)
    addLuaSprite("grass")

    makeLuaSprite("gate", "gate night", -760, 175)
    setScrollFactor("gate", 0.6, 1)
    addLuaSprite("gate")

    makeLuaSprite("house", "tristan house", -400, -500)
    addLuaSprite("house")

    setProperty("cameraSpeed", 10000)
    setProperty("camZooming", true)
    makeLuaSprite('camZoomMover', '', 8, 0)
    doTweenX("move", "camZoomMover", 0.7, 11.85, "cubeOut")

    makeLuaSprite('jumpers')
    makeLuaSprite('zoomStrength', '', 1)

    for i=1, 140 do
        makeLuaSprite("purply"..i, "", (i*36)-450, -525)
        makeGraphic("purply" .. i, 25, 25, PURPLE)
        addLuaSprite("purply" .. i)
    end
end

function onUpdate(elapsed)
    local time = getSongPosition()
    triggerEvent("Camera Follow Pos", 750, getProperty("jumpers.y")+400)
    triggerEvent("Set Camera Zoom", getProperty("camZoomMover.x"), nil)
    setProperty("sky.angle", math.sin(time / 900) * 8)

    if inSpace then
        setProperty("boyfriend.y", -2700 + (math.sin(time / 700) * 70))
        setProperty("boyfriend.x", 960 + (math.sin(time / 900) * 110))
        setProperty("boyfriend.angle", math.sin(time / 800) * 20)

        setProperty("dad.y", -2850 + (math.sin(time / 750) * 70))
        setProperty("dad.x", 150 + math.sin(time / 950) * 80)
        setProperty("dad.angle", math.sin(time / 850) * 20)

        for i=1, 140 do
            setProperty("purply" .. i .. ".x", spriteLolw[i][1] + (math.sin(time / (500 * (1 + (i / 100)))) * 500))
            setProperty("purply" .. i .. ".y", spriteLolw[i][2] + (math.sin(time / (700 * (1 + (i / 100)))) * 160) + 350)
        end
    end

    -- hello true
    if badShake then
        cameraShake("hud", shakeStrength, string.lower(difficultyName) == "normal" and 0.1 or 0.5)
        setProperty("camZoomMover.x", 0.7 + shakeStrength)
        shakeStrength = 0
    end

    if zoomOut then
        setProperty("camHUD.zoom", getProperty("zoomStrength.x"))
    end

    if not shadersEnabled then return end
    setShaderFloat("sky", "iTime", ((time / 500) * (inSpace and 4 or 1)) * 2)
end

function goodNoteHit()
    shakeStrength = shakeStrength + 0.0025
end

function opponentNoteHit()
    shakeStrength = shakeStrength + 0.0025
end

function onTweenCompleted(tag)
    if tag == "hi1" then
        allowBopping = oldB
        setProperty("camZoomMover.x", 0.7)
        setProperty("camGame.angle", 0)
        setProperty("camHUD.angle", 0)
        doTweenAlpha("no", "intro", 0, 240 / curBpm, "cubeOut")
    end
end

function onEvent(eventName, value1, value2)
    if eventName == "Trigger" then
        -- Flash
        if value1 == "1" then
            cameraFlash("hud", "FFFFFF", 0.7)
        end

        -- random angle tweens
        if value1 == "2" then
            oldB = allowBopping
            allowBopping = false

            makeLuaSprite('intro', '', -1100, -700)
            makeGraphic("intro", 4096, 2304, "FFFFFF")
            setProperty("intro.alpha", 0)
            setObjectCamera("intro", "other")
            addLuaSprite("intro")

            doTweenAngle("hi1", "camGame", 360, 240/curBpm, "sineIn")
            doTweenAngle("hi2", "camHUD", 360,  240/curBpm, "sineIn")
            doTweenX("hi3", "camZoomMover", 3, 200 / curBpm, "sineIn")
            doTweenAlpha("hi4", "intro", 1, 240 / curBpm, "sineIn")
        end

        -- bops
        if value1 == "3" then
            oldB = (value2 == "1" and true or false)
            allowBopping = oldB
        end

        -- FUNNY COOL SPACE SHIT
        if value1 == "5" then
            doTweenY("jump1", "dad", -3000, 240 / curBpm, "cubeOut")
            doTweenY("jump2", "boyfriend", -3000, 240 / curBpm, "cubeOut")
            doTweenY("jump3", "jumpers", -3000, 240 / curBpm, "sineIn")

            for i = 1, 140 do
                local x = getRandomFloat(250, 1250)
                local y = getRandomFloat(-2500, -3500)
                table.insert(spriteLolw, { x, y })

                doTweenAngle("hy3" .. i, "purply" .. i, getRandomFloat(10000, 17500), 200, "linear")
                doTweenX("hy1" .. i, "purply" .. i, x, 240 / curBpm, "linear")
                doTweenY("hy2" .. i, "purply" .. i, y, 240 / curBpm, "linear")
            end

            setSpriteShader("sky", "space")
        end

        -- another one
        if value1 == "6" then
            allowBopping = false
            inSpace = true
        end

        -- shake thing
        if value1 == "7" then
            badShake = true
        end

        -- ending :3
        if value1 == "8" then
            zoomOut = true
            allowBopping = false
            badShake = false

            cameraFlash("hud", "FFFFFF", 1)
            setProperty("camZoomMover.x", 0.7)
            doTweenX("qsdf2", "camZoomMover", 0.4, 30.3, "cubeIn")
            doTweenX("qsddsgff", "zoomStrength", 0.3, 30.3, "cubeIn")
            doTweenAngle("byebye", "camHUD", -90, 30.3, "cubeIn")
            doTweenAlpha("byeeoh", "camHUD", 0, 30.3, "linear")

            makeLuaSprite('intro', '', -1100, -700)
            makeGraphic("intro", 4096, 2304, "000000")
            setObjectCamera("intro", "other")
            addLuaSprite("intro")
            setProperty("intro.alpha", 0)
            doTweenAlpha("hw", "intro", 1, 23.8, "linear")
        end
    end
end

function onBeatHit()
    if (curBeat % 2 == 0) and allowBopping then
        setProperty('camGame.angle', 2.5 - (leftBop and 5 or 0))
        setProperty('camHUD.angle', 4 - (leftBop and 8 or 0))
        doTweenAngle('ok1', 'camGame', 0, 110 / curBpm, 'cubeOut')
        doTweenAngle('ok2', 'camHUD', 0, 110 / curBpm, 'cubeOut')
        triggerEvent('Add Camera Zoom', nil, nil)
        leftBop = not leftBop
    end
end