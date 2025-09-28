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

local things = {"camHUD", "healthBarBG", "healthBar", "scoreTxt", "iconP1", "iconP2", "EngineWatermark", "timeBar", "timeBarBG", "timeTxt"}
local move = {"x", "y", "angle"}
local storage = {}

function onCreatePost()
    for i=1, #things do
        table.insert(storage, {getProperty(things[i] .. ".x"), getProperty(things[i] .. ".y"), getProperty(things[i] .. ".angle")})
    end
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
    if noteType == "Shake Whole Screen" then
        if dadName == 'bambi' then playAnim("dad", "singSmash") end
        
        for i=1, #things do
            for j=1, #move do
                setProperty(things[i] .. "." .. move[j], getProperty(things[i] .. "." .. move[j]) + getRandomFloat(-7.5, 7.5))

                local time = 60/curBpm
                local tag = "bs" .. i .. j
                if move[j] == "x" then
                    doTweenX(tag, things[i], storage[i][1], time, "backOut")
                elseif move[j] == "y" then
                    doTweenY(tag, things[i], storage[i][2], time, "backOut")
                elseif move[j] == "angle" then
                    doTweenAngle(tag, things[i], storage[i][3], time, "backOut")
                end
            end
        end
    end
end