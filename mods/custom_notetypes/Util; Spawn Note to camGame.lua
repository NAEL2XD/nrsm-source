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

local notePos = {}
local color = {'purple', 'blue', 'green', 'red'}
local asses = {'purple hold piece', 'blue hold piece', 'green hold piece', 'red hold piece'}
local hColor = {'pruple end hold', 'blue hold end', 'green hold end', 'red hold end'}
local noteskin = "secondNotes"

function onCreatePost()
    for i=0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == "Util; Spawn Note to camGame" then
            table.insert(notePos, {getPropertyFromGroup('unspawnNotes', i, 'strumTime'), getPropertyFromGroup('unspawnNotes', i, 'isSustainEnd')})
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteskins/invis')
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end

    debugPrint(notePos[1][2])
end

local data = {}
local noteSpawn = 0
local u = require('mods.scripts.Utils')
local scale = 1
function onSpawnNote(index, noteData, noteType, isSustain)
    if noteType == "Util; Spawn Note to camGame" then
        if not luaSpriteExists('gameStrums0') then
            local cool = {}
            local txt = getTextFromFile("data/" .. songPath .. "/notepos.txt")
            for line in txt:gmatch("[^\r\n]+") do
                table.insert(cool, line)
            end

            u.arrowProps(1, {getProperty('dad.x') + cool[1], getProperty('dad.y') + cool[2], cool[3], cool[4]})
            scale = cool[3]

            if cool[4] ~= nil then
                noteskin = cool[4]
            end
        end
        
        noteSpawn = noteSpawn + 1
        table.insert(data, {'note' .. noteSpawn, notePos[1][1], noteData, isSustain})

        local anim = (isSustain and asses[noteData+1] or color[noteData+1] .. '0')
        local scaleNote = isSustain and stepCrochet * 0.0105 * getProperty('songSpeed') or scale
        if notePos[1][2] then
            anim = hColor[noteData+1] .. '0'
            scaleNote = 1
        end
        
        local n = data[#data][1]
        makeAnimatedLuaSprite(n, 'noteskins/' .. noteskin, u.notes.pos[noteData+1][1], 10000)
        addAnimationByPrefix(n, 'note', anim, 24, true)
        scaleObject(n, scale, scaleNote)
        setProperty(n .. '.x', getProperty(n .. '.x') + (isSustain and 53.333*scale or 0))
        if isSustain then setObjectOrder(n, getObjectOrder('gameStrums' .. noteData)-1) end
        addLuaSprite(n, true)

        table.remove(notePos, 1)
    end
end

function onUpdate(elapsed)
    local t, i = getSongPosition(), 1
    repeat
        if data[i] == nil then break end
        local dist = .45 * (t - data[i][2]) * getProperty('songSpeed')
        local y = getProperty("gameStrums" .. data[i][3] .. ".y") + (data[i][4] and 55 or 0) + (math.sin(90 * math.pi / 180)) - dist
        setProperty(data[i][1] .. ".y", y)

        if y < u.notes.pos[1][2] then
            removeLuaSprite(data[i][1])
            u.arrowProps(2, {data[i][3], data[i][4] and crochet/2750 or .14})
            table.remove(data, i)
            i = i - 1
        end

        i = i + 1
    until false
end

local poses = {'LEFT', 'DOWN', 'UP', 'RIGHT'}
function opponentNoteHit(_, noteData, noteType)
    if noteType ~= "Util; Spawn Note to camGame" then return end

    u.instantStrumStatic(false, noteData)
    playAnim('gf', 'sing' .. poses[noteData+1], true)
end