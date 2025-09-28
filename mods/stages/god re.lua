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

local intenShake = false
local colList = {"c24b99", "00ffff", "12fa05", "f9393f"}
local dumbassBpms = {660, 27720, 84480, "?", 15, 30, 75}
local curInd = 1

local zoomIn = false
local allowBopping, leftBop = false, false
local wozow = true

local hrr = {}
local lengthOfLyric = 0

function onCreatePost()
    luaDebugMode = true

    for i = 1, #colList do
        colList[i] = getColorFromHex(colList[i])
    end

    makeLuaSprite("bg", "ccf", -940, -600)
    scaleObject("bg", 1.15, 1)
    addLuaSprite("bg")

    makeLuaSprite("transp", "", -940, -600)
    makeGraphic("transp", 2880, 1080, "0x99000000")
    addLuaSprite("transp")

    makeLuaSprite("moon", "moon", -380, -210)
    setScrollFactor("moon", 0.2, 0.2)
	setProperty("moon.color", getColorFromHex("FF0000"))
	scaleObject("moon", 0.4, 0.4)
	addLuaSprite("moon")

    for i=1, 44 do
        local s = getRandomFloat(0.1, 0.25)
        local e = "clouds" .. i

        makeLuaSprite(e, "cloud", 0, getRandomFloat(-270, -450))
        scaleObject(e, s, s)
        setScrollFactor(e, s, s)
        setProperty(e .. ".color", getColorFromHex(string.sub(bit.tohex(getRandomInt(200, 255)), 7, 9) .. "0000"))
        addLuaSprite(e)

        table.insert(hrr, {e, getRandomFloat(0, 1000), getProperty(e .. ".y")})
    end

    makeLuaText("randoms", "", 4000, -1920, 80)
    setTextFont("randoms", "unispace.ttf")
    setTextSize("randoms", 100)
    scaleObject("randoms", 1, 1.5)
    setProperty("randoms.visible", false)
    setObjectCamera("randoms", "game")

    makeLuaSprite("moretransp", "", 0, 0)
    makeGraphic("moretransp", 1920, 1080, "0x88000000")
    setObjectCamera("moretransp", "other")
    setProperty("moretransp.visible", false)
    addLuaSprite("moretransp")

    makeLuaSprite("oppo", "Ultra instinct Gena", -300, 0.0)
    setProperty("oppo.visible", false)
    scaleObject("oppo", 1.5, 1.5)
    addLuaSprite("oppo")

	makeLuaSprite("ground", "ground", -950, 0)
	setProperty("ground.color", getColorFromHex("FF0000"))
	scaleObject("ground", 1.35, 1)
	addLuaSprite("ground")

    makeLuaSprite("zoome")

    cameraFlash("other", "000000", utils.getTimeBySection(3))
	setProperty("cameraSpeed", 500)
    utils.cinematic("0")
    utils.allowCamZooming(true)
    utils.addHaxeLibs()

    runHaxeCode([[
        game.insert(game.members.indexOf(game.getLuaObject("oppo"))-1, game.getLuaObject("randoms"));

        var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(2440, 840, [0, 0xFFBB0000], 1);
        gradSprite.x = -960;
        gradSprite.y = -240;
        // gradSprite
        game.insert(game.members.indexOf(game.getLuaObject("oppo"))+1, gradSprite);

        new FlxTimer().start(0.01, e -> {
            gradSprite.alpha = (Math.sin(Conductor.songPosition / 400) / 4) + 0.75;
        }, 0);
    ]])

    --[[makeLuaText("d", "d", 1280, 0, 0)
	setTextAlignment("d", "left")
	setTextSize("d", 32)
	setObjectCamera("d", "other")
	addLuaText("d")]]

    if not shadersEnabled then return end
    require("mods.scripts.ShaderHandler")
	initShaderHandler()
    initLuaShader("ccf")
    initLuaShader("chrom")
    initLuaShader("blur4vessel")
    addShadersToAllCameras({"chrom", "blur4vessel"})
    setSpriteShader("bg", "ccf")
    setShaderValue("chrom", "aberration", 0.005)
end

function onUpdate()
    local t = getSongPosition() / 1000
    setProperty("oppo.y", -220 + (math.sin(t * 2.5) * 160))
    setProperty("moon.y", -210 + (math.sin(t) * 20))

    setProperty("defaultCamZoom", zoomIn and 0.85 or 0.65)
    if not zoomIn then
        setProperty("cameraSpeed", 10000)
        triggerEvent("Camera Follow Pos", 85, 303)
    else
        setProperty("cameraSpeed", 2)
        if mustHitSection then
            triggerEvent("Camera Follow Pos", 85, 460)
        else
            triggerEvent("Camera Follow Pos", 85, 180)
        end
    end

    if intenShake then
        setProperty("lyric.y", (math.sin(t * (lengthOfLyric * (t * 10))) * 260) + 240)
    end

    setProperty("oppo.x", -300)
    utils.switch(curInd, {
        {
            case = 2,
            func = function()
                setProperty("oppo.x", -300 + (math.sin(t * 18) * 280))
            end
        },
        {
            case = 3,
            func = function()
                setProperty("oppo.x", -300 + (math.sin(t * 76) * 720))
            end
        }
    })

    for i = 0, getProperty("notes.length")-1 do
        local is1 = curInd == 1
        if is1 then
            if getPropertyFromGroup("notes", i, "moveX") ~= 0 then
                goto continue
            end
            break
        end

        ::continue::
        setPropertyFromGroup("notes", i, "moveX", is1 and 0 or math.sin(t - (i / 50)) * (48 * (curInd - 1)))
    end

    local tCI = curInd-1
    t = t * (10^tCI)
    for _, inp in pairs(hrr) do
        setProperty(inp[1] .. ".x", utils.lerp(getProperty(inp[1] .. ".x"), (math.sin((inp[2] + t) / 10) * (840 * (1 + (curInd / 4)))) + 280, 0.2))
        setProperty(inp[1] .. ".y", utils.lerp(getProperty(inp[1] .. ".y"), (math.sin((inp[2] + t) / 26) * 100) + inp[3], 0.2))
    end
    t = t / (10^tCI)

    local ind = 3 + curInd + (getProperty("oppo.visible") and 1 or 0)
    setTextString("randoms", "BPM: " .. dumbassBpms[curInd] .. "\nCONCENTRATION OF KNOWLEDGE: " .. dumbassBpms[ind] .. "%")

    if not shadersEnabled then return end
    setShaderFloat("bg", "iTime", t)
    local y = {"focusPower", "focusDetail"}
    for i=1, #y do
        setShaderValue("blur4vessel", y[i], ((getProperty("camHUD.zoom") - 1) + getProperty("zoome.x")) * 32)
    end

    --[[setTextString("d",
		"\nzoomIn: " ..    tostring(zoomIn) ..
        "\ncurInd: " .. tostring(curInd) ..
        "\nallowBopping: " .. tostring(allowBopping) ..
        "\nleftBop: " .. tostring(leftBop) ..
        "\nwozow: " .. tostring(wozow)
	)]]
end

function onBeatHit()
    if curBeat % 2 == 0 then
        if allowBopping then
            setProperty('camGame.angle', 2.5 - (leftBop and 5 or 0))
            setProperty('camHUD.angle', 4 - (leftBop and 8 or 0))
            doTweenAngle('ok1', 'camGame', 0, 110 / curBpm, 'cubeOut')
            doTweenAngle('ok2', 'camHUD', 0, 110 / curBpm, 'cubeOut')
            triggerEvent('Add Camera Zoom', nil, nil)
            leftBop = not leftBop
        end

        if curInd > 1 and wozow then
            setProperty("zoome.x", 2)
            doTweenX("f", "zoome", 0, utils.getTimeBySection(0.33), "sineOut")
        end
    end
end

function opponentNoteHit(_, noteData)
    setProperty("oppo.color", colList[noteData+1])

    cancelTween("revert")
    doTweenColor("revert", "oppo", "FFFFFF", utils.getTimeBySection(0.5), "linear")
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
        -- cutscene
		if value1 == '1' then
            --[[
                1. lyric type
                2. hide or show
                3. intense shake
            ]]
            local shitters = stringSplit(value2, ",")
            for i = 2, 3 do
                if shitters[i] ~= nil then
                    shitters[i] = utils.toboolean(shitters[i])
                end
            end

            setProperty("moretransp.visible", shitters[2])
            setProperty("lyric.visible", shitters[2])

            if shitters[2] then
                makeLuaSprite("lyric", "gi-lyrics/lyr" .. shitters[1], 0, 0)
                setObjectCamera("lyric", "other")
                scaleObject("lyric", 0.6, 0.6)
                updateHitbox("lyric")
                screenCenter("lyric")
                addLuaSprite("lyric")

                if shitters[3] ~= nil then
                    intenShake = shitters[3]
                    lengthOfLyric = getSongPosition()/100
                end
            else
                utils.flash("other", "FFFFFF", 1)
                setProperty("randoms.visible", true)
            end
		end

        if value1 == '2' then
            setProperty("oppo.visible", utils.toboolean(value2))
            utils.cinematic(" ")
            utils.flash("other", "FFFFFF", 1)
            setProperty("usingBopIntervalEvent", true)

            if value2 == '0' then
                makeLuaSprite('black', '', 0, 0)
                makeGraphic('black', 1920, 1080, '000000')
                setProperty("black.alpha", 0)
                doTweenAlpha('grrblack', 'black', 1, utils.getTimeBySection(8), 'linear')
                setObjectCamera('black', 'other')
                addLuaSprite('black')
            end
        end

        if value1 == '3' then
            zoomIn = not zoomIn
        end

        if value1 == '4' then
            curInd = tonumber(value2)
        end

        if value1 == '5' then
            allowBopping = not allowBopping
        end

        if value1 == '6' then
            wozow = not wozow
        end
	end
end