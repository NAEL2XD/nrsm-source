local start = 0
local totalBytes = 0

function onCreate()
    setProperty("skipCountdown", true)
end

local ffmpeg = false
function onCreatePost()
    addHaxeLibrary("Timer", "haxe")
    start = runHaxeCode("return Timer.stamp();")

    --[[if not getPropertyFromClass("ClientPrefs", "ffmpegMode") then
        windowCenter(true)
    end]]

    if not botPlay then return nil end
    makeLuaText("info", "f", 1280, 0.0, 0.0)
    setObjectCamera("info", "other")
    screenCenter("info")
    setProperty("info.y", 5)
    setTextFont("info", "info.ttf")
    addLuaText("info")

    ffmpeg = getPropertyFromClass("ClientPrefs", "ffmpegMode")

    addHaxeLibrary("File", "sys.io")
    addHaxeLibrary("FlxStringUtil", "flixel.util")
end

function onUpdatePost()
    if luaTextExists("info") then
        local t = -start + runHaxeCode("return Timer.stamp();")
        setTextString("info",
            string.sub(t, 1, #tostring(math.floor(t)) + 4) ..
            " | [" ..
            getProperty("oppNPS") ..
            "/" ..
            getProperty("maxOppNPS") ..
            " | " ..
            getProperty("nps") ..
            "/" ..
            getProperty("maxNPS") .. "] | " ..
            getProperty('amountOfRenderedNotes'))

        if ffmpeg then
            local f = string.gsub(string.format("%07d", getProperty("frameCaptured")-1), "-000001", "0000000")
            totalBytes = totalBytes + tonumber(runHaxeCode("return File.getBytes('assets/gameRenders/" .. songPath .. "/" .. f .. ".png').length;"))
            setTextString("info", getTextString("info") .. " | [" .. runHaxeCode("return FlxStringUtil.formatBytes(File.getBytes('assets/gameRenders/" .. songPath .. "/" .. f .. ".png').length);") .. "/" .. runHaxeCode("return FlxStringUtil.formatBytes(" .. totalBytes .. ")") .. "]")
        end
    end

    setProperty("botplayTxt.visible", false)
end