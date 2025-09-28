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

local util = require('mods.scripts.Utils')
local dadX = 0
local allowWeeWeeMode = false
local allowMovement = false
local leftHit = false
local names = {'Puskia', 'Bambi', 'Tristan'}

function onCreate()
	setPropertyFromClass("ClientPrefs", "dynamicSpawnTime", false)
	setPropertyFromClass("ClientPrefs", "noteSpawnTime", 0.6)
end

function onCreatePost()
	precacheImage('sike')

	makeLuaSprite('bg', 'atarbg', -1280, -640)
	scaleObject('bg', 1.75, 2)
	addLuaSprite('bg')

	makeLuaText('ataraxia', 'ATARAXIA', 12800, -2225, -600)
	setTextSize('ataraxia', 1280)
	setTextFont('ataraxia', 'DS-DIGI.TTF')
	scaleObject('ataraxia', 0.41, 1.75)
	setProperty('ataraxia.alpha', 0.15)
	setTextColor('ataraxia', "555555")
	setObjectCamera('ataraxia', 'game')
	addLuaText('ataraxia')

	makeLuaSprite('black2', '', -1280, -640)
	makeGraphic('black2', 1920, 1080, '000000')
	scaleObject('black2', 2.5, 3)
	setProperty('black2.alpha', 0.8)
	addLuaSprite('black2')

	makeLuaSprite('ground', 'atarground', 420, 770)
	addLuaSprite('ground')

	makeLuaSprite('blurStr', '', 8)
	makeLuaSprite('mirror', '', 4)
	doTweenX("blory", "blurStr", 0, util.getTimeBySection(8), "linear")
	doTweenX("mlory", "mirror", 1, util.getTimeBySection(8), "cubeOut")

	makeLuaSprite('black', '', 0, 0)
	makeGraphic('black', 1920, 1080, '000000')
	doTweenAlpha('black', 'black', 0, util.getTimeBySection(8), '')
	setObjectCamera('black', 'other')
	addLuaSprite('black')

	makeLuaText('battle', 'Currently Battling: Puskia', 1280)
	setTextSize('battle', 48)
	screenCenter('battle')
	setProperty('battle.y', 640)
	setProperty('battle.alpha', 0)
	addLuaText('battle')

	setTextFont('info', 'DS-DIGI.TTF')
	setTextFont('scoreTxt', 'DS-DIGI.TTF')
	setTextFont('EngineWatermark', 'DS-DIGI.TTF')
	setTextFont('timeTxt', 'DS-DIGI.TTF')
	setTextFont('botplayTxt', 'DS-DIGI.TTF')

	dadX = getProperty('dad.x')
	setProperty('dad.x', dadX - 1860)

	if not shadersEnabled then return end
	require('mods.scripts.ShaderHandler')
	initShaderHandler()
	initLuaShader("blur4vessel")
	initLuaShader('ataraxia')
	initLuaShader('gray')
	initLuaShader('fisheye')
	initLuaShader('mirror')
	addShadersOnCamera('camGame', {'blur4vessel', 'gray', 'fisheye', 'mirror'})
	addShadersOnCamera('camHUD',  {'blur4vessel', 'gray', 'fisheye', 'mirror'})
	setSpriteShader('bg', 'ataraxia')
	setShaderValue('fisheye', 'strength', -0.15)
end

function onUpdate(elapsed)
	local t = getSongPosition()
	if not allowMovement then
		triggerEvent('Camera Follow Pos', 400, 400)
	else
		cameraSetTarget(mustHitSection and "bf" or "dad")
	end

	if difficultyName == "Nerfed" then
		triggerEvent("Change Scroll Speed", 1, nil)
	end

	if not shadersEnabled then return end
	local val = (getProperty('mirror.x')*8)-8
	if not leftHit then val = -val end

	setShaderValue('blur4vessel', 'focusPower', getProperty("blurStr.x"))
	setShaderValue('blur4vessel', 'focusDetail', (getProperty("blurStr.x")*25)+2)
	setShaderValue('mirror', 'zoom', getProperty('mirror.x'))
	setShaderValue('mirror', 'angle', val)
	setShaderFloat('bg', 'iTime', t/800)
end

function onBeatHit()
	if allowWeeWeeMode and (curBeat % 2 == 0) then
		if difficultyName == "Normal" then
			triggerEvent("Change Scroll Speed", 0.6, nil)
			triggerEvent("Change Scroll Speed", 1, util.getTimeBySection(0.33))
		end
		triggerEvent("Add Camera Zoom", 0.1, 0.05)

		setProperty('mirror.x', 1.2)
		doTweenX("mlory", "mirror", 1, util.getTimeBySection(0.5), "sineOut")
		leftHit = not leftHit
	end
end

function onEvent(eventName, value1, value2)
	if eventName == 'Trigger' then
		if value1 == '1' then
			util.flash('other', 'FFFFFF', util.getTimeBySection(2))
			doTweenX('hi', 'dad', dadX, util.getTimeBySection(1), 'backOut')

			if luaTextExists('uhh') or luaSpriteExists('sike') then
				cancelTween('yeah...')
				removeLuaText('uhh')
				removeLuaSprite('black')
				removeLuaSprite('sike')

				util.cinematic('bye')
			end
		elseif value1 == '2' then
			if value2 == '1' then
				allowWeeWeeMode = true
				return
			end
			allowWeeWeeMode = false
		elseif value1 == '3' then
			-- 1: normal, 2: bambi, 3: tristan
			local s = tonumber(value2)
			setTextString('battle', 'Currently Battling: '..names[s] .. (s ~= 1 and "..?" or ""))

			if s == 1 then
				removeLuaSprite('awesome')
				doTweenAlpha('sssssssss', 'battle', 0, 1, 'linear')
				return
			end
			makeLuaSprite('awesome', 'atarguest' .. s-1, -860, -180)
			scaleObject('awesome', 5, 8)
			setProperty('awesome.scale.x', -7)
			addLuaSprite('awesome', true)
			cancelTween('sssssssss')
			setProperty('battle.alpha', 1)
		elseif value1 == '4' then
			local stupid = 0.5
			if value2 ~= '1' then stupid = 0 end
			doTweenX('bruh', 'blurStr', stupid, util.getTimeBySection(1), 'linear')
			doTweenAlpha('yay','black2', 0.8 + stupid, util.getTimeBySection(1), 'linear')
		elseif value1 == '5' then
			util.flash('other', 'FFFFFF', util.getTimeBySection(1))

			if value2 == '1' then
				allowMovement = true
				return
			end
			allowMovement = false
		elseif value1 == '6' then
			if value2 == '0' then
				makeLuaSprite('black', '', 0, 0)
				makeGraphic('black', 1920, 1080, '000000')
				setProperty('black.alpha', 0)
				doTweenAlpha('black', 'black', 1, 1, 'linear')
				setObjectCamera('black', 'other')
				addLuaSprite('black')
			elseif value2 == '1' then
				makeAnimatedLuaSprite('sike', 'sike', 0, 0)
				addAnimationByPrefix('sike', 'sike', 'sike idle', 13)
				setObjectCamera('sike', 'other')
				scaleObject('sike', 2, 2)
				screenCenter('sike')
				setProperty('sike.y', getProperty('sike.y') + 100)
				playAnim('sike', 'sike')
				addLuaSprite('sike')
			end
		elseif value1 == '7' then
			makeLuaSprite('black', '', 0, 0)
			makeGraphic('black', 1920, 1080, '000000')
			setProperty('black.alpha', 0)
			doTweenAlpha('black', 'black', 1, util.getTimeBySection(4), 'linear')
			setObjectCamera('black', 'other')
			addLuaSprite('black')

			doTweenX('love', 'blurStr', 4, util.getTimeBySection(4), 'sineIn')
		end
	end
end