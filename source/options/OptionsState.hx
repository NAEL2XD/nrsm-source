package options;

import GamejoltState.PromptState;

class OptionsState extends MusicBeatState {
	var options:Array<Dynamic> = [
		{
			name: "STATES",
			type: "TITLE"
		},
		{
			name: "Controls",
			description: "Opens up the Controls State",
			variable: "ControlsSubState",
			type: "state"
		},
		{
			name: "Note Editor",
			description: "Opens up the Notes State",
			variable: "NotesSubState",
			type: "state"
		},
		{
			name: "MOD OPTIONS",
			type: "TITLE"
		},
		/*{
			name: "Language",
			description: "Which language do you wanna use?",
			variable: "language",
			type: "string",
			options: ["English"]
		},*/
		{
			name: "Send Datas to Owner",
			description: "If ON, will send some of your gameplay info to the owner.\nWhat it'll send: Scores and Crashes",
			variable: "sendShitOnline",
			type: "bool"
		},
		{
			name: "Center to Middle",
			description: "If ON and in Play State, it will center the window in the middle, like a whoosing bird!",
			variable: "centerWindow",
			type: "bool"
		},
		{
			name: "Note Hit Delay",
			description: "If ON, makes notes that are opponent hit or botplay hit will offset a bit of the notes to act like they got a random ms increment.",
			variable: "gonnaDelay",
			type: "bool"
		},
		{
			name: "Note Time Delay By",
			description: "By how much do you wanna delay or offset the notes by?",
			variable: "delayStrength",
			type: "int",

			varSettings: {
				changeAmount: 2,
				scrollSpeed: 75,
				minValue: -100,
				maxValue: 100,
				displayFormat: '%d ms'
			}
		},
		{
			name: "Skip the Title",
			description: "If ON, literally just skips the title state.",
			variable: "skipTitle",
			type: "bool"
		},
		{
			name: "GRAPHICS",
			type: "TITLE"
		},
		{
			name: "Low Quality",
			description: "If ON, disables some background details,\ndecreases loading times and improves performance.",
			variable: "lowQuality",
			type: "bool"
		},
		{
			name: "Anti-Aliasing",
			description: "If OFF, disables anti-aliasing, increases performance\nat the cost of sharper visuals.",
			variable: "globalAntialiasing",
			type: "bool",
		},
		{
			name: "Shaders",
			description: "If OFF, disables shaders.\nIt\'s used for some visual effects, and also CPU intensive for weaker PCs.",
			variable: "shaders",
			type: "bool"
		},
		{
			name: "GPU Caching",
			description: "If ON, allows the GPU to be used for caching textures, decreasing RAM usage.\nDon't turn this on if you have a shitty Graphics Card.",
			variable: "cacheOnGPU",
			type: "bool"
		},
		{
			name: "Automatic Note Spawn Time",
			description: "If ON, the Notes' spawn time will instead depend on the scroll speed.\nUseful if you don't want notes just spawning out of thin air.",
			variable: "dynamicSpawnTime",
			type: "bool"
		},
		{
			name: "Note Spawn Time",
			description: "Changes how early/close a note needs to be before it appears on screen.",
			variable: "noteSpawnTime",
			type: "float",

			varSettings: {
				changeAmount: 1,
				scrollSpeed: 2,
				minValue: 0.01,
				maxValue: 10,
				displayFormat: '%dx'
			}
		},
		{
			name:       'Resolution',
			description:"What resolution do you want the game to run in?",
			variable:   'resolution',
			type:       'string',
			options:    ['16x9', '32x18', '64x36', '128x72', '214x120', '256x144', '480x270', '640x360', '960x540', '1280x720', '1920x1080', '2560x1440', '3840x2160'],
			onChange: () -> {
				var resolutionValue = cast(ClientPrefs.resolution, String);

    			if (resolutionValue != null) {
        			var parts = resolutionValue.split('x');

        			if (parts.length == 2) {
            			var width = Std.parseInt(parts[0]);
            			var height = Std.parseInt(parts[1]);

            			if (width != null && height != null) {
							CoolUtil.resetResScale(width, height);
            	    		FlxG.resizeGame(width, height);
							Application.current.window.width = width;
							Application.current.window.height = height;
            			}
        			}
    			}
			}
		},
		{
			name: 'Framerate',
			description: "Pretty self explanatory, isn't it?\nbtw if you set the value to 1002 or more the game would mega freeze and super effective the engine because you are clumsy and you cant read.",
			variable: 'framerate',
			type: 'int',
			onChange: () -> {
				FlxG.updateFramerate = ClientPrefs.framerate;
				FlxG.drawFramerate = ClientPrefs.framerate;

				if (ClientPrefs.framerate == 1000) {
					CoolUtil.GJ_UnlockAchievement(275649);
				}
			},

			varSettings: {
				changeAmount: 1,
				scrollSpeed: 1000,
				minValue: 1,
				maxValue: 1003,
				displayFormat: '%d FPS'
			}
		},
		{
			name: "OPTIMIZATION",
			type: "TITLE"
		},
		{
			name:       'Chars & BG',
			description:'If OFF, gameplay will only show the HUD.',
			variable:   'charsAndBG',
			type:       'bool'
		},
		{
			name:       'Enable GC',
			description:'If ON, then the game will be allowed to garbage collect, reducing RAM usage I suppose.\nIf you experience memory leaks, turn this on, and\nif you experience lag with it on then turn it off.',
			variable:   'enableGC',
			type:       'bool',
		},
		{
			name:       'Even LESS Botplay Lag',
			description:"Reduce Botplay lag even further.\ntotally my ass",
			variable:   'lessBotLag',
			type:       'bool'
		},
		{
			name:        'Max Rendered Notes',
			description: 'How much notes do you wanna render on screen?\nSet to 0 for 1000000',
			variable:    'noteSpawnLimit',
			type:        'int',

			varSettings: {
				changeAmount: 1,
				scrollSpeed: 10000,
				minValue: 0,
				maxValue: 69420,
				displayFormat: '%d notes'
			}
		},
		{
			name: "GAME RENDERER",
			type: "TITLE"
		},
		{
			name:       'Video Rendering Mode',
			description:'If ON, the game will render songs you play to an MP4.\nThey will be located in a folder inside assets called gameRenders.',
			variable:   'ffmpegMode',
			type:       'bool'
		},
		{
			name:       'Video Framerate',
			description:'How much FPS would you like for your videos?',
			variable:   'targetFPS',
			type:       'int',

			varSettings: {
				changeAmount: 1,
				scrollSpeed: 120,
				minValue: 60,
				maxValue: 1000,
				displayFormat: '%d FPS'
			}
		},
		{
			name:       'Garbage Collection Rate',
			description:"After how many seconds rendered should a garbage collection be performed?\nIf it's set to 0, the game will not run GC at all.",
			variable:   'renderGCRate',
			type:       'float',

			varSettings: {
				changeAmount: 1,
				scrollSpeed: 3,
				minValue: 0,
				maxValue: 60,
				displayFormat: '%ds'
			}
		},
		{
			name:'VISUALS & UI',
			type:'TITLE'
		},
		{
			name:       'Show Combo',
			description:'If ON, the game will show your current combo.',
			variable:   'showComboInfo',
			type:       'bool'
		},
		{
			name:       'Hide MOST HUD Elem',
			description:'If ON, hides most HUD elements.',
			variable:   'hideHud',
			type:       'bool'
		},
		{
			name:       'Note Color Style',
			description:'How would you like your notes colored?.',
			variable:   'noteColorStyle',
			type:       'string',
			options:    ['Normal', 'Quant-Based', 'Char-Based', 'Grayscale', 'Rainbow']
		},
		{
			name:       'Rainbow Speed',
			description:"How fast do you want for the rainbow notes? For this to take effect, set the Note Color Style to Rainbow",
			variable:   'rainbowSpeed',
			type:       'float',

			varSettings: {
				changeAmount: 2,
				scrollSpeed: 5,
				minValue: 0.5,
				maxValue: 16,
				displayFormat: '%dx'
			}
		},
		{
			name:       'Enable Note Colors',
			description:'If OFF, notes won\'t be able to use your currently set colors. \nI think this decreases loading time.',
			variable:   'enableColorShader',
			type:       'bool'
		},
		{
			name:       'Camera Pan Intensity',
			description:'Changes how much the camera pans when Camera Note Movement is turned on.',
			variable:   'panIntensity',
			type:       'float',

			varSettings: {
				changeAmount: 0.5,
				scrollSpeed: 2,
				minValue: 0.1,
				maxValue: 10,
				displayFormat: '%dx'
			}
		},
		{
			name:       'Time Bar',
			description:"What should the Time Bar display?",
			variable:   'timeBarType',
			type:       'string',
			options:    ['Time Left', 'Time Elapsed', 'Song Name', 'Modern Time', 'Song Name + Time', 'Time Left (No Bar)', 'Time Elapsed (No Bar)', 'Modern Time (No Bar)', 'Disabled']
		},
		{
			name:       'Strum Light Up Style',
			description:"How would you like the strum animations to play when lit up?\nTurn on 'Light Opponent/Botplay Strums' to see this in action!",
			variable:   'strumLitStyle',
			type:       'string',
			options:    ['Full Anim', 'BPM Based', 'Static Per Section']
		},
		{
			name: "Camera Zooms",
			description: "If OFF, the camera won't zoom in on a beat hit.",
			variable: "camZooms",
			type: "bool"
		},
		{
			name: "Show Notes",
			description: "If OFF, the notes will be invisible. You can still play them though!",
			variable: "showNotes",
			type: "bool"
		},
		{
			name:       'Health Bar Transparency',
			description:'How transparent should the health bar and icons be?\n(0% = fully opaque, 100% = fully visible!)',
			variable:   'healthBarAlpha',
			type:       'float',

			varSettings: {
				changeAmount: 10,
				scrollSpeed: 50,
				minValue: 0,
				maxValue: 100,
				displayFormat: '%d%'
			}
		},
		{
			name:        'FPS Counter',
			description: 'If OFF, hides FPS Counter.',
			variable:    'showFPS',
			type:        'bool'
		},
		{
			name:        'Pause Screen Song',
			description: "What song do you prefer for the Pause Screen?",
			variable:    'pauseMusic',
			type:        'string',
			options:     ['None', 'Breakfast', 'Tea Time']
		},
		{
			name:        'Show RAM Usage',
			description: "If ON, the game will show your RAM usage.",
			variable:    'showRamUsage',
			type:        'bool'
		},
		{
			name:        'Show Peak RAM Usage',
			description: "If ON, the game will show your maximum RAM usage.",
			variable:    'showMaxRamUsage',
			type:        'bool',
		},
		{
			name:        'Show Debug Info',
			description: "If ON, the game will show additional debug info.\nNote: Turn on FPS Counter before using this!",
			variable:    'debugInfo',
			type:        'bool'
		},
		{
			name:'GAMEPLAY',
			type:'TITLE'
		},
		{
			name:        'Downscroll',
			description: 'If ON, notes go Down instead of Up, simple enough.',
			variable:    'downScroll',
			type:        'bool'
		},
		{
			name:        'Middlescroll',
			description: 'If ON, your notes get centered.',
			variable:    'middleScroll',
			type:        'bool'
		}
	];

	var texts:Array<Array<FlxText>> = [];
	var hintText:FlxText = new FlxText(0, 640, 1280, "").setFormat(Paths.font("vcr.ttf"), 32, 0xFFFFFFFF, CENTER, OUTLINE, 0xFF000000);

	public static var onPlayState:Bool = false;

	var chosen:Int = 0;
	var oldHeld:Float = 0;
	var held:Float = 0;
	var forceSoftlock:Bool = false;
	public static var instance:OptionsState = null;

	override function create() {
		super.create();

		instance = this;

		var sprite = FlxGradient.createGradientFlxSprite(1280, 720, [0xFF070044, 0xff0066ff], ClientPrefs.lowQuality ? 16 : 1);
		add(sprite);

		for (option in options) {
			final l:Int = texts.length;
			texts.push([]);

			if (option.type == "TITLE") {
				texts[l].push(new FlxText(0, 0, 1280, option.name).setFormat(Paths.font("vcr.ttf"), 80, 0xFFFFFFFF));
				texts[l][0].alignment = CENTER;
				texts[l][0].scale.x = 1.1;
				texts[l][0].borderStyle = OUTLINE;
				texts[l][0].borderColor = 0xFF000000;
				texts[l][0].borderSize = 3;
				add(texts[l][0]);

				continue;
			}

			texts[l].push(new FlxText(70, 0, 1280, option.name).setFormat(Paths.font("vcr.ttf"), 72, 0xFFFFFFFF));
			texts[l][0].alignment = LEFT;
			texts[l][0].borderStyle = OUTLINE;
			texts[l][0].borderSize = 0;
			texts[l][0].borderColor = 0xFF000000;
			add(texts[l][0]);

			texts[l].push(new FlxText(-70, 0, 1280, "").setFormat(Paths.font("vcr.ttf"), 72, 0xFFFFFFFF));
			texts[l][1].alignment = RIGHT;
			texts[l][1].borderStyle = OUTLINE;
			texts[l][1].borderSize = 0;
			texts[l][1].borderColor = 0xFFFF00F2;
			add(texts[l][1]);
		}

		if (FlxG.sound.music != null) {
			FlxG.sound.music.destroy();
			FlxG.sound.music = null;
		}
		FlxG.sound.playMusic(Paths.music("settings"));

		hintText.borderSize = 3;
		add(hintText);

		DiscordClient.changePresence("Doing cool options stuff", "lalalalala setting at the lalas");

		changeOption(0, true);
		updateAllVars(false);
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (forceSoftlock) {
			return;
		}

		if (FlxG.save.data.dfgPhase == 1 && ClientPrefs.framerate == 666) {
			forceSoftlock = true;
			
			var spr = new FlxSprite().loadGraphic(Paths.image("code2"));
			spr.scale.set(5, 5);
			spr.updateHitbox();
			spr.screenCenter();
			add(spr);

			FlxG.save.data.dfgPhase = 2;
			FlxG.save.flush();

			FlxG.sound.music.destroy();
            FlxG.sound.music = null;
            FlxG.sound.play(Paths.sound("code2"));

			return;
		}

		final changeVar:Bool = controls.ACCEPT;
		if (controls.BACK) {
			FlxG.sound.music.destroy();
			FlxG.sound.music = null;
			FlxG.sound.play(Paths.sound("cancelMenu"));

			ClientPrefs.saveSettings();
			onPlayState ? LoadingState.loadAndSwitchState(PlayState.new) : FlxG.switchState(MainMenuState.new);
			onPlayState = false;
		} else if (controls.UI_UP_P) {
			changeOption(-1);
		} else if (controls.UI_DOWN_P) {
			changeOption(1);
		} else if (changeVar || controls.RESET) {
			if (controls.RESET && options[chosen].type != "state") {
				Reflect.setProperty(ClientPrefs, options[chosen].variable, ClientPrefs.getDefaultVarByName(options[chosen].variable));
			}

			switch(options[chosen].name) {
				case "Shaders":
					changeVar ? null : {
						ClientPrefs.shaders = true;
						updateAllVars();
					};

					if (ClientPrefs.shaders) {
						openSubState(new PromptState("You sure?", "Are you sure you want to disable shaders? Most songs need shaders and might break if disabled.", [{
							optionName: "Yeah Sure",
							clickCallback: () -> {
								ClientPrefs.shaders = false;
								updateAllVars();
							}
						}, {
							optionName: "Nevermind.",
							clickCallback: () -> {}
						}]));
					} else {
						ClientPrefs.shaders = true;
					}

				case "Anti-Aliasing":
					ClientPrefs.globalAntialiasing = !ClientPrefs.globalAntialiasing;
					for (sprite in members) {
						try {
							(cast sprite : FlxSprite).antialiasing = ClientPrefs.globalAntialiasing;
						} catch(e) {}
					}

				case "FPS Counter":
					changeVar ? ClientPrefs.showFPS = !ClientPrefs.showFPS : null;
					Main.fpsVar.visible = ClientPrefs.showFPS;

				default:
					switch(options[chosen].type) {
						case "bool":
							changeVar ? {
								Reflect.setProperty(ClientPrefs, options[chosen].variable, !Reflect.getProperty(ClientPrefs, options[chosen].variable));
								if (options[chosen].onChange != null) {
									options[chosen].onChange();
								}
							} : null;

						case "state":
							changeVar ? switch(options[chosen].variable) {
								case "ControlsSubState":
									openSubState(new ControlsSubState());

								case "NotesSubState":
									openSubState(new NotesSubState());
							} : null;

						case "string":
							changeVar ? {
								var state = new StringPicker(options[chosen].options, options[chosen].variable);
							
								state.closeCallback = () -> {
									if (options[chosen].onChange != null) {
										options[chosen].onChange();
									}
								}

								openSubState(state);
							} : {
								if (options[chosen].onChange != null) {
									options[chosen].onChange();
								}
							};
					}
			}

			if (options[chosen].type != "state") {
				updateAllVars();
			}
		}

		if (options[chosen].type == "float" || options[chosen].type == "int") {
			if (controls.UI_LEFT || controls.UI_RIGHT) {
				if (controls.UI_LEFT_P || controls.UI_RIGHT_P) {
					setValue(options[chosen], -1, controls.UI_LEFT);
				}

				held = Timer.stamp() - oldHeld;
				if (held > 0.5) {
					setValue(options[chosen], elapsed, controls.UI_LEFT);
				}
			} else {
				oldHeld = Timer.stamp();
				held = 0;
			}
		}
	}

	function setValue(reference, elapsed:Float, isLeft:Bool) {
		final settings = reference.varSettings;
		final variable = Reflect.getProperty(ClientPrefs, reference.variable);
		final increment:Float = Std.int(elapsed) == -1 ? settings.changeAmount * (isLeft ? -1 : 1) : settings.scrollSpeed * elapsed * (isLeft ? -1 : 1);
		var output:Float = variable + increment;

		if (variable + increment < settings.minValue) {
			output = settings.minValue;
		} else if (variable + increment > settings.maxValue) {
			output = settings.maxValue;
		}

		Reflect.setProperty(ClientPrefs, reference.variable, reference.type == "int" ? Std.int(output) : output);
		updateAllVars(Std.int(elapsed) == -1);

		if (options[chosen].onChange != null) {
			options[chosen].onChange();
		}
	}

	function changeOption(times:Int, ?instant:Bool = false) {
		function wrap() {
			if (chosen >= texts.length) {
				chosen = 0;
			} else if (chosen <= -1) {
				chosen = texts.length - 1;
			}
		}

		chosen += times;
		wrap();

		while (options[chosen].type == "TITLE") {
			chosen += times == 0 ? 1 : times;
			wrap();
		}

		var i:Int = 0;
		for (arrText in texts) {
			var y:Float = 290 + ((i - chosen) * 92);
			for (text in arrText) {
				text.borderSize = chosen == i ? 4 : 0;
				FlxTween.cancelTweensOf(text);
				FlxTween.tween(text, {y: y + (options[i].type == "TITLE" ? 15 : 0)}, instant ? 0.025 : 1, {ease: FlxEase.cubeOut});
			}

			i++;
		}

		FlxG.sound.play(Paths.sound("scrollMenu"));
		hintText.text = options[chosen].description;
		hintText.y = 640 - (hintText.text.length / 2);
	}

	public function updateAllVars(?doSound:Bool = true) {
		for (i in 0...texts.length) {
			if (options[i].type == "TITLE") {
				continue;
			}

			var varRetrieve:String = "";
			switch(options[i].type) {
				case "bool":
					varRetrieve = Reflect.getProperty(ClientPrefs, options[i].variable) ? "ON" : "OFF";

				case "int" | "float":
					varRetrieve = options[i].varSettings.displayFormat;
					varRetrieve = varRetrieve.replace("%d", '${Reflect.getProperty(ClientPrefs, options[i].variable)}'.substr(0, 5));

				case "state":
					varRetrieve = 'Open Me!';

				default:
					varRetrieve = Reflect.getProperty(ClientPrefs, options[i].variable);
			}

			texts[i][1].text = varRetrieve;

			final l:Int = texts[i][0].text.length;

			FlxTween.tween(texts[i][0], {"scale.x": l >= 26 - texts[i][1].text.length ? ((26 - texts[i][1].text.length) / l) : 1}, 0.5, {ease: FlxEase.sineOut, onUpdate: e -> {
				texts[i][0].updateHitbox();
			}});
		}

		if (doSound) {
			FlxG.sound.play(Paths.sound("switch"));
		}
	}
}

class StringPicker extends MusicBeatSubstate {
	var stringList:Array<String> = [];
	var setTo:String = "";

	var moarText:Array<FlxText> = [];
	var hovers:Array<Array<FlxSprite>> = [];

	var choice:Int = 0;
	var holdingThing:Bool = true;

	public function new(strings:Array<String>, variable:String) {
		stringList = strings;
		setTo = variable;
		choice = 0;
		holdingThing = true;

		super();
	}

	override function create() {
		super.create();

		add(new FlxSprite().makeGraphic(1280, 720, 0x88000000));

		for (a in hovers) {
			for (b in a) {
				b.destroy();
			}
		}

		for (a in moarText) {
			a.destroy();
		}

		hovers = [];
		moarText = [];

		var i:Int = 0;
		for (str in stringList) {
			hovers.push([]);

			var y:Float = 344 - (stringList.length * 30) + (i * 60);
			hovers[i].push(new FlxSprite(192, y - 8).makeGraphic((29 * str.length) + 34, 56, 0xFF888888));
			add(hovers[i][0]);

			hovers[i].push(new FlxSprite(196, y - 4).makeGraphic((29 * str.length) + 26, 48, 0xFF555555));
			add(hovers[i][1]);

			moarText.push(new FlxText(200, y - 6, 640, str).setFormat(Paths.font("vcr.ttf"), 52));
			add(moarText[i]);

			i++;
		}

		for (member in members) {
			(cast member : FlxSprite).updateHitbox();
		}

		choice = stringList.indexOf(Reflect.getProperty(ClientPrefs, setTo));
		choice = choice == -1 ? 0 : choice;
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (controls.UI_UP_P) {
			choice--;
		} else if (controls.UI_DOWN_P) {
			choice++;
		}

		if (choice >= moarText.length) {
			choice = 0;
		} else if (choice <= -1) {
			choice = moarText.length - 1;
		}

		for (i in 0...moarText.length) {
			FlxSpriteUtil.setBrightness(hovers[i][1], choice == i ? 0.5 : 0);
			if (controls.ACCEPT && !holdingThing) {
				Reflect.setProperty(ClientPrefs, setTo, moarText[choice].text);
				OptionsState.instance.updateAllVars(false);
				close();
			}
		}
		holdingThing = controls.ACCEPT;
	}
}