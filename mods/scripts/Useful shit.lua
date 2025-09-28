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
    
    YOU ARE ALLOWED TO USE THIS UTIL SCRIPT, BUT YOU ARE REQUIRED TO
    CREDIT THE ORIGINAL DEVELOPER (@nael2xd on youtube)!!
]]

local finishedTween = false
local isBye = false
local removeOn = 0
local u = require("mods.scripts.Utils")

function onCreatePost()
    initLuaShader("skew")
end

function onEvent(eventName, value1, value2)
    if eventName == "Credits" then
        if value1 == "1" then
            finishedTween = false
            local text = getTextFromFile("data/" .. songPath .. "/note.txt")
            local t = {}
            for line in text:gmatch("[^\r\n]+") do
                table.insert(t, line)
            end

            local font2Use = "vcr.ttf"
            local newSize = 100

            if string.find(value2, ".") then
                font2Use = value2

                u.switch(font2Use, {
                    {
                        case = "mom.ttf",
                        func = function ()
                            newSize = 80
                        end
                    },
                    {
                        case = "PressStart2P.ttf",
                        func = function ()
                            newSize = 70
                        end
                    }
                })
            end

            makeLuaText("song", songName, 2000, 0.0, 0.0)
            setTextFont("song", font2Use)
            setTextSize("song", newSize)
            setTextBorder("song", 4, "000000")
            scaleObject("song", getRandomFloat(-0.75, 0.25), 0)
            setObjectCamera("song", "other")
            screenCenter("song")
            setProperty("song.alpha", 0)
            doTweenX("show1", "song.scale", 0.75, 1, "sineOut")
            doTweenY("show2", "song.scale", 0.75, 1, "sineOut")
            doTweenAlpha("show3", "song", 0.8, 1, "sineOut")
            addLuaText("song")

            newSize = newSize - 25
            for i=1, #t do
                local e = "desc" .. i
                makeLuaText(e, t[i], 4000, 0.0, 0.0)
                setTextFont(e, font2Use)
                setTextSize(e, newSize)
                setTextBorder(e, 4, "000000")
                scaleObject(e, getRandomFloat(-0.9, -0.1), 0)
                setObjectCamera(e, "other")
                screenCenter(e)
                setProperty(e .. ".y", 475 + (i * 55))
                setProperty(e .. ".alpha", 0)
                doTweenX("show" .. 1 + (i * 3), e .. ".scale", 0.45, 1, "sineOut")
                doTweenY("show" .. 2 + (i * 3), e .. ".scale", 0.45, 1, "sineOut")
                doTweenAlpha("show" .. 3 + (i * 3), e, 0.8, 1, "sineOut")
                setSpriteShader(e, "skew")
                addLuaText(e)
            end

            setSpriteShader("song", "skew")
        end

        if value1 == "2" and luaTextExists("song") then
            isBye = true

            cancelTween("lol1")
            cancelTween("lol2")

            doTweenY("hi1", "song", 870, 1, "sineIn")
            doTweenAlpha("hi2", "song", 0, 1, "linear")
            doTweenX("hi3", "song.scale", 1.65, 1, "sineIn")
            doTweenY("hi4", "song.scale", 1.075, 1, "sineIn")

            local exist = 1
            repeat
                local e = "desc" .. exist
                doTweenY("hi" .. 1 + (exist * 4), e, 980 + (exist * 75), 1, "sineIn")
                doTweenAlpha("hi" .. 2 + (exist * 4), e, 0, 1, "linear")
                doTweenX("hi" .. 3 + (exist * 4), e .. ".scale", 1 + (.1 * exist), 1, "sineIn")
                doTweenY("hi" .. 4 + (exist * 4), e .. ".scale", 0.6 - (.05 * exist), 1, "sineIn")
                exist = exist + 1
            until not luaTextExists("desc" .. exist)

            removeOn = exist-1
        end
    end
end

function onTweenCompleted(tag)
    if tag == "hi" .. 4 + (removeOn * 4) then
        removeLuaText("song")

        for i=1, removeOn do
            removeLuaText("desc" .. i)
        end
    end

    if not tag == "show1" then return nil end
    finishedTween = true
end

function onUpdate(elapsed)
    if luaTextExists("song") and finishedTween then
        if isBye then return end
        local t = getSongPosition()

        setProperty("song.alpha", (math.sin(t / 400) / 8) + 0.8)
        setProperty("desc.alpha", (math.sin(t / 400) / 8) + 0.8)

        doTweenY("lol1", "song", (math.sin(t / 550) * 32) + 360, 1, "linear")
        local exist = 1
        repeat
            doTweenY("lol" .. 1 + exist, "desc" .. exist, (math.sin(t / (550 - (25 * exist))) * 32) + (475 + (55 * exist)), 0.25, "sineIn")
            setShaderFloat("desc" .. exist, "skewAmount", math.sin(t / (800 + (50 * exist))) / 150)
            exist = exist + 1
        until not luaTextExists("desc" .. exist)

        setShaderFloat("song", "skewAmount", math.sin(t / 1000) / 65)
    end
end