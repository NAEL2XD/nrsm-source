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

local utils = {
    notes = {
        scale = 1,
        pos = {}
    }
}

-- Gets the time by sections.
---@param sect number
---@return number
function utils.getTimeBySection(sect)
    return (240 / curBpm) * sect
end

-- Whatever or not you wanna allow cam zooming
---@param allow boolean
function utils.allowCamZooming(allow)
    setProperty("camZooming", allow)
end

-- Flashes from `cam` with color `color` in `time` seconds.
---@param cam string
---@param color string
---@param time number
function utils.flash(cam, color, time)
    makeLuaSprite("flash", '', -12000, -12000)
    makeGraphic("flash", 1920, 1080, color)
    scaleObject("flash", 32, 32)
    setObjectCamera("flash", cam)
    doTweenAlpha("flash", "flash", 0, time, "linear")
    addLuaSprite("flash")
end

-- Fades from `cam` with color `color` in `time` seconds.
---@param cam string
---@param color string
---@param time number
function utils.fade(cam, color, time)
    makeLuaSprite("fade", '', -12000, -12000)
    makeGraphic("fade", 1920, 1080, color)
    scaleObject("fade", 32, 32)
    setObjectCamera("fade", cam)
    setProperty("fade.alpha", 0)
    doTweenAlpha("fade", "fade", 1, time, "linear")
    addLuaSprite("fade")
end

-- if value is 0 then it makes it, none for bopping and any for getting rid of
---@param value string
function utils.cinematic(value)
    if value == '0' then
        setProperty("camBopIntensity", 0)
        makeLuaSprite("bar1", "", 0, -96)
        makeGraphic("bar1", 1920, 96, "000000")
        setObjectCamera("bar1", "other")
        doTweenY("hellobar", "bar1", -30, 0.4, "cubeOut")
        addLuaSprite("bar1")

        makeLuaSprite("bar2", "", 0, 720)
        makeGraphic("bar2", 1920, 96, "000000")
        setObjectCamera("bar2", "other")
        doTweenY("welcomebar", "bar2", 654, 0.4, "cubeOut")
        addLuaSprite("bar2")

        doTweenAlpha("murder", "camHUD", 0.85, 0.4, "")

        utils.cinematicTriggered = true
    elseif luaSpriteExists("bar1") then
        if value == '' then
            setProperty("bar1.y", -55)
            doTweenY("hellobar", "bar1", -30, utils.getTimeBySection(0.5), "cubeOut")

            setProperty("bar2.y", 679)
            doTweenY("welcomebar", "bar2", 654, utils.getTimeBySection(0.5), "cubeOut")

            return
        end

        doTweenY("hellobar", "bar1", -96, 0.55, "cubeIn")
        doTweenY("welcomebar", "bar2", 720, 0.55, "cubeIn")
        doTweenAlpha("murder", "camHUD", 1, 0.55, "")

        utils.cinematicTriggered = false
    end
end

local circCounter, circRems = 0, 0
-- Makes a circle that is infinitely small and then tweens very up
--
-- and uses the color `col` and takes `time` to finish tweening, then removes it.
---@param col string
---@param time number
function utils.circle(col, time)
    circCounter = circCounter + 1
    local n = "circ" .. circCounter
    makeLuaSprite(n, "circle", 0, 0)
    setProperty(n .. ".color", getColorFromHex(col))
    scaleObject(n, 0, 0)
    screenCenter(n)
    doTweenX("circSC1" .. circCounter, n .. ".scale", 1, time, "sineOut")
    doTweenY("circSC2" .. circCounter, n .. ".scale", 1, time, "sineOut")
    doTweenAlpha("circSC3" .. circCounter, n, -0.15, time + 0.1, "linear")
    setObjectCamera(n, "hud")
    addLuaSprite(n)
end

-- gets a random color
function utils.getRandomColor()
    utils.addHaxeLibs()
    return string.sub(bit.tohex(runHaxeCode([[
        return FlxG.random.color();
    ]])), 3, 9)
end

-- Note properties.
--
-- Type 1 spawns them, Type 2 glows and plays anim.
--- @param type integer
--- @param prop table
function utils.arrowProps(type, prop)
    if type == 1 then
        local names = {'LEFT', 'DOWN', 'UP', 'RIGHT'}
        if prop[3] == nil then prop[3] = 1 end
        if prop[4] == nil then prop[4] = "secondNotes" end
        for i=0, 3 do
            table.insert(utils.notes.pos, {prop[1] + ((160*prop[3])*i), prop[2]})
            makeAnimatedLuaSprite('gameStrums' .. i, 'noteskins/' .. prop[4], prop[1] + ((160*prop[3])*i), prop[2] + 500)
            addAnimationByPrefix('gameStrums' .. i, 'idle', 'arrow' .. names[i+1], 24, true)
            addAnimationByPrefix('gameStrums' .. i, 'confirm', string.lower(names[i+1]) .. ' confirm', 24 * playbackRate, false)
            scaleObject('gameStrums' .. i, prop[3], prop[3])
            setProperty('gameStrums' .. i .. '.alpha', 0)
            runTimer('noteTween' .. i, 0.05 * (i+1))
            addLuaSprite('gameStrums' .. i, true)
        end
        utils.notes.scale = prop[3]
    elseif type == 2 then
        playAnim('gameStrums' .. prop[1], 'confirm', true)
        runTimer('strumNormal' .. prop[1], prop[2] / playbackRate)
        setProperty('gameStrums' .. prop[1] .. ".x", utils.notes.pos[prop[1]+1][1] - (40 * math.abs(utils.notes.scale)))
        setProperty('gameStrums' .. prop[1] .. ".y", utils.notes.pos[prop[1]+1][2] - (40 * math.abs(utils.notes.scale)))
    end
end

-- Example
-- ```
-- utils.switch("fart", {
--    {
--        case = "fart",
--        func = function()
--            debugPrint("yay")
--        end
--    },
--    {
--        default = true,
--        func = function()
--            debugPrint("wow")
--        end
--    }
-- })
-- ```
--- @param var string|number
--- @param case table
function utils.switch(var, case)
    for c=1, #case do
        if var == case[c].case or case[c].default then
            case[c].func()
            break
        end
    end
end

local initialized = false
--- Adds the following:
--- 
--- `"FlxBackdrop", "FlxGridOverlay", "FlxTimer", "FlxTween", "FlxEase", "FlxSpriteUtil", "FlxGradient", "FlxGridOverlay", "FlxTrail", "FlxG", "ClientPrefs", "FlxEase", "Math", "Application", "Paths"`
function utils.addHaxeLibs()
    if initialized then
        return
    end

    addHaxeLibrary("Application",    "lime.app")
    addHaxeLibrary("ClientPrefs")
    addHaxeLibrary("FlxAxes",        "flixel.util")
    addHaxeLibrary("FlxBackdrop",    "flixel.addons.display")
    addHaxeLibrary("FlxBar",         "flixel.ui")
    addHaxeLibrary("FlxColor",       "flixel.util")
    addHaxeLibrary("FlxEase",        "flixel.tweens")
    addHaxeLibrary("FlxG",           "flixel")
    addHaxeLibrary("FlxGradient",    "flixel.util")
    addHaxeLibrary("FlxGridOverlay", "flixel.addons.display")
    addHaxeLibrary("FlxSpriteUtil",  "flixel.util")
    addHaxeLibrary("FlxTimer",       "flixel.util")
    addHaxeLibrary("FlxTween",       "flixel.tweens")
    addHaxeLibrary("FlxTrail",       "flixel.addons.effects")
    addHaxeLibrary("Math")
    addHaxeLibrary("Paths")

    initialized = true
end

---Converts number/string to boolean if it's 1 or true
---@param any string|number
---@return boolean
function utils.toboolean(any)
    any = tostring(any)
    if any == "1" or any == "true" then
        return true
    end
    return false
end

---Lerps a variable and gets the result
---@param a number
---@param b number
---@param t number
---@return number
function utils.lerp(a, b, t)
	return a + (b - a) * utils.timeToRealTime(t)
end

---Converts time to real time depending on the fps, also used in lerp.
---@param f number
---@return number
function utils.timeToRealTime(f)
    return f / (60 / framerate)
end

---Makes a strum instantly go back to static.
---
---type: if true, uses player, else uses opponent
---
---nD: can be 0-4, will be %4'd if it's more than 4
---@param type boolean
---@param nD any
function utils.instantStrumStatic(type, nD)
    runHaxeCode('game.'..(type and 'player' or 'opponent')..'Strums.members['..tostring(nD % 4)..'].playAnim("static")')
end

function onTweenCompleted(tag)
    if tag == 'flash' then removeLuaSprite("flash") end
    if tag == 'fade' then removeLuaSprite("fade") end

    if stringStartsWith(tag, "circSC3") then
        circRems = circRems + 1
        removeLuaSprite("circ" .. circRems)
    end
end

function onTimerCompleted(tag)
    if stringStartsWith(tag, 'noteTween') then
        local num = string.sub(tag, 10, 10)
        doTweenY('lol' .. num, 'gameStrums' .. num, utils.notes.pos[tonumber(num) + 1][2], 0.5, 'backOut')
        doTweenAlpha('xd' .. num, 'gameStrums' .. num, 1, 1, 'linear')
    elseif stringStartsWith(tag, 'strumNormal') then
        local n = tonumber(string.sub(tag, 12, 12))+1
        playAnim('gameStrums' .. n-1, 'idle', true)
        setProperty('gameStrums' .. n-1 .. ".x", utils.notes.pos[n][1])
        setProperty('gameStrums' .. n-1 .. ".y", utils.notes.pos[n][2])
    end
end

return utils