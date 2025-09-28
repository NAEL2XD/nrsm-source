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
local y = 260
local lolY = {}
local oppoCloneInt = 0
local colList = {"c24b99", "00ffff", "12fa05", "f9393f"}

local virginText = {
    "Hello, i'm a WIDE platform.",
    "Wee Woo",
    "Go go go!",
    "A changement of text is cool",
    "require(\"mods.scripts.Utils\")",
    "Cool story",
    "Having fun yet?",
    "Yay Woo!!",
    "EVERYTHiNG by Nael btw!",
    "Flixel in ActionScript?",
    "Flixel in Haxe?",
    "FNF in ActionScript?",
    "Zzz...",
    "I am running out of quotes please",
    "Hello, World!",
    "Get uBlock Origin!",
    "I LOVE CHROMATIC ABERRATION",
    "Silly boyo",
    "g",
    "Full of quotes no one asked for",
    "eyaheyeaeh",
    "Metal pipe",
    "Where's my single quote",
    "NRSM RELEASE DATE: 02/07/2025",
    "Where's my weed gone",
    "Beautiful Stupid",
    "We're not removing quadruple",
    "Disable shaders for no rgb",
    "zuhza",
    "maybe",
    "bendy was a little devil thing",
    "im a quadrilateral",
    "i just farted and it smells\nlike traumatism hafp remix",
    "wowow good! !",
    "oh shit new quote",
    "uh",
    "ntoskrnl.exe has stopped responding",
    "what the fuck is a sonic",
    "Play Geometry Dash instead!",
    "Attachment.gif";
    "WHAT DO YOU MEAN ULTRAKILL ISNT REAL"
}

local weeWooBlocks = false
local focus = false
local showVign = false
local middleTime = false

function onCreatePost()
    for i=1, 4 do
        colList[i] = getColorFromHex(colList[i])
    end
    makeLuaSprite("bg", "Gocha_BG", -900, -800)
    scaleObject("bg", 3, 3)
    setScrollFactor("bg", 0.25, 0.25)
    addLuaSprite("bg")

    local c = 0
    for i=1, 100 do
        for _=1, 2 do
            c = c + 1

            local sc = getRandomFloat(.33, .66);
            makeLuaSprite("legs" .. c, "", -525 + (32 * i), 0.0)
            makeGraphic("legs" .. c, getRandomInt(29, 50) * sc, 512 * sc, utils.getRandomColor())
            scaleObject("legs" .. c, 1, 0)
            setScrollFactor("legs" .. c, sc, sc)
            addLuaSprite("legs" .. c)

            table.insert(lolY, getRandomFloat(1, 10))
        end
    end

    makeLuaSprite("hugh", "", -500, 470)
    makeGraphic("hugh", 2600, 30, "00006a")
    addLuaSprite("hugh")

    utils.addHaxeLibs()
    runHaxeCode([[
        var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(2600, 550, [0xFF0004FF, 0xff000000], 1);
        gradSprite.x = -1000;
        gradSprite.y = 480;
        game.gfGroup.add(gradSprite);
    ]])

    makeLuaSprite("vign", "vignetteButWhite", 0.0, 0.0)
    setObjectCamera("vign", "other")
    setProperty("vign.alpha", 0)
    scaleObject("vign", 2.55, 2.55)
    updateHitbox("vign")
    screenCenter("vign")
    addLuaSprite("vign")

    for i=1, 2 do
        makeLuaText("uText" .. i, "Hello, i'm a WIDE platform.", 4800, -1600, 860 + (i == 1 and 14 or 0))
        setTextSize("uText" .. i, 96)
        setTextColor("uText" .. i, i == 1 and "00FFFF" or "000666")
        setTextBorder("uText" .. i, 4, "000000")
        setObjectCamera("uText" .. i, "camGame")
        addLuaText("uText" .. i)
    end

    makeLuaSprite('b_lack', '', 0, 0)
    makeGraphic('b_lack', 1920, 1080, '000000')
    doTweenAlpha('bl_ack', 'b_lack', 0, utils.getTimeBySection(4))
    setObjectCamera('b_lack', 'other')
    addLuaSprite('b_lack')

    utils.cinematic("0")

    makeLuaSprite("shaderStreng", "", 0.008)
    setProperty("dad.y", y - 2000)

    if not shadersEnabled then return end
    require("mods.scripts.ShaderHandler")
    initShaderHandler()
    initLuaShader("anam")
    initLuaShader("wavy")
    initLuaShader("blur4vessel")
    initLuaShader("glow")
    initLuaShader("fastatic")
    addShadersToAllCameras({"anam", "blur4vessel", "glow"})
    addShaderOnSprite("bg", "wavy")
    setSpriteShader("uText1", "glow")
    setSpriteShader("uText2", "glow")
    setSpriteShader("dad", "fastatic")
    setShaderValue("wavy", "waveAmount", 0.1)
    setShaderValue("wavy", "speed", 2)
    setShaderValue("blur4vessel", "focusPower", 1)
    setShaderValue("blur4vessel", "focusDetail", 16)
end

local xml = {"left", "down", "up", "right"}
function opponentNoteHit(_, noteData)
    oppoCloneInt = oppoCloneInt + 1

    local color = colList[noteData+1]
    setProperty("dad.color", color)
    cancelTween("normal")
    doTweenColor("normal", "dad", "FFFFFF", utils.getTimeBySection(0.25), "")

    local posToGO = getProperty("dad.x") - 150
    if noteData == 1 or noteData == 3 then
        posToGO = posToGO + 300

        if noteData == 1 then
            posToGO = posToGO + 150 -- FSM it isn't low enough
        end
    elseif noteData == 2 then
        posToGO = posToGO + 50
    end

    local n = "oppo" .. oppoCloneInt
    makeAnimatedLuaSprite(n, "characters/gocha", getProperty("dad.x"), getProperty("dad.y"))
    addAnimationByPrefix(n, "pos", xml[noteData + 1], 24, false)
    setProperty(n .. ".color", color)
    setObjectOrder(n, 1000)
    updateHitbox(n)
    addLuaSprite(n)
    if noteData == 1 or noteData == 2 then
        doTweenY("cloneIne" .. oppoCloneInt, n, posToGO, 0.5, "linear")
    else
        doTweenX("cloneIne" .. oppoCloneInt, n, posToGO, 0.5, "linear")
    end
    doTweenAlpha("cloneBye" .. oppoCloneInt, n, 0, 0.5, "linear")

    if weeWooBlocks and showVign then
        setProperty("vign.color", color)
        cancelTween("vigncol")
        doTweenColor("vigncol", "vign", "000000", utils.getTimeBySection(0.25), "sineIn")
    end

    cancelTween("menace")
    setProperty("shaderStreng.x", getProperty("shaderStreng.x") + 0.02)
    doTweenX("menace", "shaderStreng", 0.008, utils.getTimeBySection(0.25), "linear")
end

function onUpdate()
    local t = getSongPosition() / 1000
    for i=1, 200 do
        setProperty("legs" .. i .. ".y", 120 + (math.sin(t / lolY[i]) * 500))
    end

    if middleTime then
        triggerEvent("Camera Follow Pos", "775", "500")
    elseif mustHitSection then
        cameraSetTarget("boyfriend")
    else
        triggerEvent("Camera Follow Pos", "550", "500")
    end

    scaleObject("bg", 3 + (math.sin(t * 2) / 4), 3 + (math.sin(t * 1.33) / 3.33))
    setProperty("bg.angle", math.sin(t) * 7)

    if not shadersEnabled then return end
    setShaderFloat("dad", "strength", getProperty("shaderStreng.x"))
    setShaderFloat("uText1", "glowIntensity", getProperty("shaderStreng.y"))
    setShaderFloat("uText2", "glowIntensity", getProperty("shaderStreng.y"))
end

function onBeatHit()
    if curBeat == 11 then
        doTweenY("boingobot", "dad", y, utils.getTimeBySection(1), "bounceOut")
    end

    if weeWooBlocks then
        for i=1, 200 do
            setProperty("legs" .. i .. ".scale.y", getRandomFloat(0.1, 1))
            setProperty("legs" .. i .. ".alpha", getRandomFloat(0.25, 1))
            doTweenY("fga" .. i, "legs" .. i .. ".scale", 0, utils.getTimeBySection(0.25), "sineIn")
            doTweenAlpha("fgb" .. i, "legs" .. i, 0, utils.getTimeBySection(0.25), "sineIn")
        end

        local oldTxt = getTextString("uText2")
        local index = 0
        repeat
            index = getRandomInt(1, #virginText)
            setTextString("uText2", string.upper(virginText[index]))
        until oldTxt ~= getTextString("uText2")

        for i=1, 2 do
            setTextString("uText" .. i, string.upper(getTextString("uText2")))
            setProperty("uText" .. i .. ".scale.x", 1.15)
            doTweenX("uBack" .. i, "uText" .. i .. ".scale", 1, utils.getTimeBySection(0.25), "sineOut")
        end

        if virginText[index] == "NRSM RELEASE DATE: 02/07/2025" then
            table.remove(virginText, index)
        end

        setProperty("shaderStreng.y", getProperty("shaderStreng.y") + 0.2)
        doTweenY("dsdsdsd", "shaderStreng", 0, utils.getTimeBySection(0.25), "linear")

        if not shadersEnabled then return end
        setShaderValue("glow", "glowIntensity", 0.05)
        setShaderValue("blur4vessel", "focusPower", 4)
        doTweenShaderValue("byyyr", "blur4vessel", "focusPower", 1, utils.getTimeBySection(0.25), "sineOut")
        doTweenShaderValue("bbbyr", "glow", "glowIntensity", 0, utils.getTimeBySection(0.25), "sineOut")
    end
end

function onEvent(eventName, value1)
    if eventName == 'Trigger' then
        if value1 == '1' then
            utils.flash("camOther", "FFFFFF", utils.getTimeBySection(0.5))
            utils.cinematic(" ")
            doTweenAlpha('bl_ack', 'b_lack', 0, utils.getTimeBySection(0.25))
        end

        if value1 == '2' then
            weeWooBlocks = not weeWooBlocks
        end

        if value1 == '3' then
            focus = not focus
            setProperty("defaultCamZoom", focus and 0.9 or 0.7)
        end

        if value1 == '4' then
            showVign = not showVign
            if showVign then setProperty("vign.color", getColorFromHex("000000")) end
            doTweenAlpha("vigny", "vign", (showVign and 1 or 0), utils.getTimeBySection(0.25), "linear")
        end

        if value1 == '5' then
            utils.cinematic("0")
            doTweenAlpha('b_lack', 'b_lack', 0.5, utils.getTimeBySection(0.5))
        end

        if value1 == '6' then
            middleTime = not middleTime
        end

        if value1 == '7' then
            doTweenAlpha('b_lacdk', 'b_lack', 1, utils.getTimeBySection(1))

            if not shadersEnabled then return end
            doTweenShaderValue("bbbyr", "blur4vessel", "focusPower", 32, utils.getTimeBySection(1), "sineIn")
        end
    end
end

function onTweenCompleted(tag)
    if stringStartsWith(tag, "cloneBye") then
        removeLuaSprite("dad" .. string.sub(tag, 9, #tag))
    end
end