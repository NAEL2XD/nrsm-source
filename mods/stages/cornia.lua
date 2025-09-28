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
local spawners = 0
local doSkew = false
local remDadX = 0

function onCreatePost()
    makeLuaSprite("move")

    makeLuaSprite("bgLayer", "cool kong club", -400, -200)
    setBlendMode("bgLayer", "LIGHTEN")
    setProperty("bgLayer.alpha", 0.75)
    scaleObject("bgLayer", 3, 1.3)
    setObjectOrder("bgLayer", -1)
    addLuaSprite("bgLayer")

    utils.addHaxeLibs()
    runHaxeCode([[
        var background:FlxBackdrop = new FlxBackdrop(FlxGridOverlay.createGrid(60, 60, 120, 120, true, 0xAA08081c, 0x0));
        background.cameras = [game.camGame];
        new FlxTimer().start(0.01, e -> {
            background.x += 3;
            background.y = Math.sin(Conductor.songPosition / 1000) * 220;
        }, 0);
        
        function doBackgroundMovement(time:Float) {
            FlxTween.cancelTweensOf(background);
            FlxTween.num(10, 0, time * 1.2, {ease: FlxEase.quartOut}, function(Value:Float):Void  {
                background.x += Value;
                background.y += Value / 2.5;
                FlxSpriteUtil.setBrightness(background, Value / 69);
            });
        }
        
        game.gfGroup.add(background);
        
        var gSBorder:FlxSprite = new FlxSprite().makeGraphic(736, 536, 0xff0b0d35);
        gSBorder.x = 352;
        gSBorder.y = 472;
        game.gfGroup.add(gSBorder);
        
        var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(720, 520, [0xFF131866, 0xff170c49], 1);
        gradSprite.x = 360;
        gradSprite.y = 480;
        game.gfGroup.add(gradSprite);
    ]])

    makeLuaSprite('black', '', 0, 0)
    makeGraphic('black', 1920, 1080, '000000')
    doTweenAlpha('black', 'black', 0, utils.getTimeBySection(12), '')
    setObjectCamera('black', 'other')
    addLuaSprite('black')

    remDadX = getProperty("dad.x")
    setProperty("dad.x", remDadX - 1500)

    setProperty("cameraSpeed", 99999)

    if not shadersEnabled then return end
    require("mods.scripts.ShaderHandler")
    initShaderHandler()
    initLuaShader("pixel")
    --initLuaShader("skew")
    initLuaShader("glow")
    addShadersToAllCameras({"pixel", "skew", "glow"})
    setShaderValue("pixel", "PIXEL_SIZE", 1)
end

function onUpdate()
    triggerEvent("Camera Follow Pos", "620", "400")
    setProperty("bgLayer.angle", math.sin((getSongPosition() / 700) + getProperty("move.x")) * 5)

    if not shadersEnabled then return end

    doTweenY("a", "move", doSkew and math.sin(getSongPosition() / 800) / 22 or 0, 0.5, "linear")
    setShaderValue("skew", "skewAmount", getProperty("move.y"))
end

function onEvent(eventName, value1, value2)
    if eventName == 'Trigger' then
        if value1 == '1' then
            runHaxeCode("doBackgroundMovement(" .. utils.getTimeBySection(0.8) .. ");")
            doTweenX("m", "move", getProperty("move.x") + 1, utils.getTimeBySection(1), "quartOut")

            setShaderValue("glow", "glowIntensity", 0.25)
            doTweenShaderValue("s", "glow", "glowIntensity", 0, utils.getTimeBySection(0.5), 'linear')
        end

        if value1 == '2' then
            if value2 == 'spawnBB' then
                cancelTween("black")
                doTweenAlpha("black", "black", spawners == 0 and 0.6 or 0, 0.5, "")

                if spawners ~= 0 then
                    cameraFlash("other", "FFFFFF", 1)

                    for i = 1, spawners do
                        local rand = getRandomFloat(2, 4)
                        doTweenY("oopsbye1" .. i, "m" .. i, getProperty("m" .. i .. ".y") + 600, rand, "sineIn")
                        doTweenAngle("oopsbye2" .. i, "m" .. i, getRandomFloat(-90, 90), rand, "sineIn")
                        doTweenX("oopsbye3" .. i, "m" .. i, getProperty("m" .. i .. ".x") + 100, rand, "sineIn")
                        doTweenAlpha("oopsbyeD" .. i, "m" .. i, 0, rand, "")
                    end

                    doTweenX("hello there", "dad", remDadX, utils.getTimeBySection(2), "backOut")
                end
                return
            end

            spawners = spawners + 1
            local e = "m" .. spawners

            makeLuaText(e, value2, 1280, getRandomFloat(0, 1280), getRandomFloat(0, 720))
            setTextAlignment(e)
            setTextSize(e, getRandomInt(24, 64))
            --[=[runHaxeCode([[
                var textRem:FlxText = game.getLuaObject("]] .. e ..[[");
                textRem.underline = true;
                return textRem;
            ]])]=]
            addLuaText(e)
        end

        if value1 == '3' then
            utils.cinematic(value2)

            if value2 ~= "" or value2 ~= "0" then
                doTweenAlpha("black", "black", 0, utils.getTimeBySection(0.75), "")
            end
        end

        if value1 == '4' then
            doTweenAlpha("black", "black", 0.25, utils.getTimeBySection(1.5), "")

            if not shadersEnabled then return end
            doTweenShaderValue("backNormal", "pixel", "PIXEL_SIZE", 512, utils.getTimeBySection(1), "linear")
        end

        if value1 == '5' then
            for i=1, 2 do
                makeLuaSprite("thidng" .. i, "", 0, i == 1 and 0 or 360)
                makeGraphic("thidng" .. i, 1280, 360, "000000")
                setObjectCamera("thidng" .. i, "other")
                doTweenY("shit" .. i, "thidng" .. i, i == 1 and -360 or 720, utils.getTimeBySection(0.5), "sineIn")
                addLuaSprite("thidng" .. i)
            end
        end

        if value1 == '6' then
            cameraFlash("other", "FFFFFF", 0.5)
        end

        if value1 == '7' then
            doSkew = not doSkew
        end

        if value1 == '8' then
            doTweenAlpha("sqdfgsqfd", "black", 1, utils.getTimeBySection(4), "linear")
        end
    end
end

function onTweenCompleted(tag)
    if stringStartsWith(tag, "oopsbyeD") then
        removeLuaText("m" .. tag:sub(9, 10))
    elseif tag == "backNormal" then
        if not shadersEnabled then return end
        doTweenShaderValue("yeas", "pixel", "PIXEL_SIZE", 1, utils.getTimeBySection(0.5))
    end
end