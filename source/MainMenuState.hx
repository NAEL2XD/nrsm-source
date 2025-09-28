package;

import options.OptionsState;

class MainMenuState extends MusicBeatState {
	public static var psychEngineJSVersion:String = '1.43.0'; //This is also used for Discord RPC
	public static var psychEngineVersion:String = '0.6.3'; //This is also used for Discord RPC

	var coolArrays:Array<Array<String>> = [
		["Freeplay", "Battle out with other opponents with\nspamtracks or chilltracks using beep-boops!"],
		["Credits",  "Check out at all of the CRAZAAAYYYY people\nwho've contributed to this revamped mod!"],
		["Options",  "Configure/Tinker your game settings for\nA better experience or performance upgrades!"],
		["Shop",     "Buy some cool things at the shop and have\nEVEN MORE content than before (yeah yeah!)"]
	];

	var blockS:Array<Array<FlxSprite>> = [];
	var blockT:Array<FlxText> = [];

	var textShit:FlxText = new FlxText(0, 38, 1280, "");
	var stars:Startrails = new Startrails();
	var goesTo:Int = -1;
	var bouttaGo:Bool = false;

	var hovered:Bool = false;

	var keyCicidio:Array<FlxKey> = [C, I, C, I, D, I, O];
	var keyIndex:Int = 0;
	
	override function create() {
		if (FlxG.save.data.shopping == null) {
			FlxG.save.data.shopping = {};
			FlxG.save.data.shopping.bypass120 = false;
		}

		keyIndex = 0;
		goesTo = -1;
		bouttaGo = false;
		FlxG.mouse.visible = true;
		
		MusicBeatState.windowNameSuffix = " - Main Menu";
		Paths.clearStoredMemory();
		Paths.clearUnusedMemory();
		
		// Updating Discord Rich Presence
		DiscordClient.changePresence("shitter menu yeas", "12345678987654321");

		var morons:FlxGroup = new FlxGroup();
		var one:FlxGroup = new FlxGroup();
		var newbieAlliance:FlxGroup = new FlxGroup();

		add(one);
		add(morons);
		add(newbieAlliance);
		
		var shading:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF092b54);
		if (ClientPrefs.shaders) shading.shader = stars;
		one.add(shading);

		var a:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
		a.alpha = 0.66;
		one.add(a);

		var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(1280, 240, [0x00000000, 0xff000000], ClientPrefs.lowQuality ? 16 : 1);
		gradSprite.y = 480;
		newbieAlliance.add(gradSprite);

		for (txt in coolArrays) {
			final i:Int = blockS.length;
			blockS.push([new FlxSprite().makeGraphic(360, 110, 0xFFFFFFFF), new FlxSprite().makeGraphic(348, 98, 0xFF000000)]);
			blockT.push(new FlxText(0, 0, 1280, ""));
			blockT[i].setFormat(Paths.font("vcr.ttf"), 64, 0xFFFFFFFF, CENTER);
			blockT[i].x = -380;
			blockT[i].text = txt[0];
			
			for (j in 0...2) {
				blockS[i][j].x = 80 + (j == 1 ? 6 : 0);
				newbieAlliance.add(blockS[i][j]);
			}

			newbieAlliance.add(blockT[i]);
		}

		var textShitBG:FlxSprite = new FlxSprite().makeGraphic(860, 90, 0xFF000000);
		textShitBG.screenCenter();
		textShitBG.y = 20;
		textShitBG.alpha = 0.4;
		newbieAlliance.add(textShitBG);

		textShit.setFormat(Paths.font("vcr.ttf"), 29, 0xFFFFFFFF, CENTER);
		textShit.x = -20;
		newbieAlliance.add(textShit);
		var t:FlxText = new FlxText(8, 630, 640, 'Nael\'s Revamped Spamming Mod v${Main.version}\n\nFNF: JS Engine v1.43.0\nPsych Engine v0.6.3\nFriday Night Funkin\' 0.2.7 i think');
		t.setFormat(Paths.font("vcr.ttf"), 18, 0xFFFFFFFF);
		t.alpha = 0.5;
		newbieAlliance.add(t);

		if (!ClientPrefs.lowQuality && FlxG.save.data.shopping.menuDetails) {
			final int:Int = FlxG.random.int(1, 3);
			new FlxTimer().start(int == 3 ? 0.1 : 0.2, e -> {
				var block:FlxSprite = new FlxSprite(FlxG.random.int(0, 1280), FlxG.random.int(0, 720));
				
				switch(int) {
					case 1: {
						block.makeGraphic(1, 1);
						block.scale.set(0, 0);
						block.updateHitbox();
						block.alpha = 0.2;
						FlxTween.tween(block, {"scale.x": 360, "scale.y": 360, alpha: 0}, FlxG.random.float(2, 4), {ease: FlxEase.sineInOut, onComplete: e -> block.destroy()});
					}
					case 2: {
						final i:Int = FlxG.random.int(1, 4);
						block.x = 1600;
						block.y = FlxG.random.int(0, 720);
						block.makeGraphic(Std.int(360 / i), Std.int(360 / i));
						block.alpha = ((5 - i) * 0.6) / 9;
						FlxTween.tween(block, {x: -360, y: block.y + FlxG.random.float(-260, 260)}, FlxG.random.float(1, 4) * i, {onComplete: e -> block.destroy()});
					}
					case 3: {
						var size:Int = FlxG.random.int(24, 128);
						var scale:Float = FlxG.random.float(.2, .5);
						block.makeGraphic(size, size);
						block.alpha = FlxG.random.float(.3, .5);
						block.y = -size;
						block.acceleration.y = 180;
						block.velocity.x = FlxG.random.float(-20, 20);
						block.velocity.y = FlxG.random.float(25, 45);
						FlxTween.tween(block, {alpha: 0, "scale.x": scale, "scale.y": scale, angle: FlxG.random.int(-90, 90)}, FlxG.random.float(3, 5), {onComplete: e -> block.destroy()});
					}
				}
				
				block.color = FlxG.random.color(0xFF000000, 0xFFFFFFFF);
				morons.add(block);
			}, 0);
		}

		super.create();

		trace(ClientPrefs.framerate);
		if (ClientPrefs.framerate > 120 && !FlxG.save.data.shopping.bypass120) {
			openSubState(new FPSGoesDrop());
		}
	}
	
	override function update(elapsed:Float) {
		if (ClientPrefs.shaders) stars.update(elapsed);
		
		var touch:Bool = false;

		textShit.text = "";
		for (i in 0...blockS.length) {
			var bb:Float = (i * 120) + (Math.sin(Timer.stamp()) * 24) - 54;
			for (j in 0...3) {
				if (j != 2) {
					blockS[i][j].y = 180 + (j == 1 ? 6 : 0) + bb;
				} else {
					blockT[i].y = 200 + bb;
				}
			}
			
			if (bouttaGo) continue;
			
			var hit:Bool = FlxG.mouse.overlaps(blockS[i][1]);
			FlxSpriteUtil.setBrightness(blockS[i][1], 0 + (0.5 * (hit ? 1 : 0)));
			
			if (hit) {
				touch = true;
				textShit.text = coolArrays[i][1];
				textShit.x = 0;
				
				if (FlxG.mouse.justPressed) {
					bouttaGo = true;
					FlxG.sound.play(Paths.sound("confirmMenu"));
					FlxSpriteUtil.setBrightness(blockS[i][1], 0.75);

					for (j in 0...blockS.length) {
						new FlxTimer().start((j / 8) + 0.1, e -> {
							for (k in blockS[j]) {
								var sprX:Float = k.x;
								FlxTween.tween(blockT[j], {x: blockT[j].x - 500, alpha: 0}, .9, {ease: FlxEase.sineIn});
								FlxTween.tween(k, {x: sprX - 500, alpha: 0}, .9, {ease: FlxEase.sineIn, onComplete: e -> {
									if (j == 2) {
										switch(i) {
											case 0: FlxG.switchState(FreeplayState.new);
											case 1: FlxG.switchState(CreditsState.new);
											case 2: FlxG.switchState(OptionsState.new);
											case 3: FlxG.switchState(ShoppingState.new);
										}
									}
								}});
							}
						});
					}
					
					var bitchSprite:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
					bitchSprite.alpha = 0;
					FlxTween.tween(bitchSprite, {alpha: 1}, 1.6);
					add(bitchSprite);
				}
			}
		}

		if (touch) {
			if (!hovered) {
				hovered = true;
				FlxG.sound.play(Paths.sound("scrollMenu"));
			}
		} else {
			hovered = false;
		}
		
		super.update(elapsed);
		
		if (bouttaGo) return;
		
		if (FlxG.keys.justPressed.SEVEN) {
			if (FlxG.save.data.shopping.accessCE) {
				FlxG.switchState(editors.MasterEditorMenu.new);
			} else {
				FlxG.sound.play(Paths.sound("nope"));
			}
		}

		if (FlxG.keys.justPressed.ANY && !FlxG.save.data.secretCicci) {
			if (FlxG.keys.anyJustPressed([keyCicidio[keyIndex]])) {
				keyIndex++;

				if (keyIndex == 7) {
					bouttaGo = true;
					
					final oldXPos:Int = Application.current.window.x;
					final oldYPos:Int = Application.current.window.y;

					FlxTween.tween(Application.current.window, {y: Application.current.window.y + 1280}, 1.5, {ease: FlxEase.sineIn, onUpdate: e -> {
						final oldPos:Int = Application.current.window.y - oldYPos;
						Application.current.window.x = oldXPos + FlxG.random.int(-oldPos, oldPos);
					}});
					
					FlxTween.tween(FlxG.sound, {volume: 0}, 1.5, {ease: FlxEase.sineIn, onComplete: e -> {
						FlxG.save.data.ciccidioMode = true;
						FlxG.save.flush();
						File.saveContent("READ ME!!.txt", "Hello, i am cicidio. Thank you for freeing me from this horrific menu, this time i've planned my new super good menu i've made!!! It's better than the current one and there are more content in there, i still bet you will love it!\n\nToodles! -cicidio");
						Sys.exit(0);
					}});
				}
			} else {
				keyIndex = 0;
			}
		}
	}
}

class FPSGoesDrop extends MusicBeatSubstate {
	public function new() {
		super();
	}

	override function create() {
		var meow:FlxSound = FlxG.sound.load(Paths.sound("vineboom"));
		meow.volume = 0.5;

		if (FlxG.sound.music != null) {
			FlxG.sound.music.destroy();
			FlxG.sound.music = null;
		}

		FlxG.sound.playMusic(Paths.music("freak"));

		var shock:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
		shock.alpha = 0;
		FlxTween.tween(shock, {alpha: 0.33}, 1);
		add(shock);

		var scaryText:FlxText = new FlxText(0, 0, 1280, '${ClientPrefs.framerate} FPS').setFormat(Paths.font("vcr.ttf"), 240, 0xFFFFFFFF, CENTER, OUTLINE, 0xFF000000);
		scaryText.alpha = 0;
		scaryText.screenCenter();
		FlxTween.tween(scaryText, {alpha: 1}, 1);
		add(scaryText);

		final ind:Int = members.indexOf(scaryText);

		new FlxTimer().start(1.5, e -> {
			var old:Int = ClientPrefs.framerate;
			FlxTween.tween(ClientPrefs, {framerate: 120}, (ClientPrefs.framerate - 120) / 40, {onUpdate: e -> {
				if (old != ClientPrefs.framerate) {
					old = ClientPrefs.framerate;
					scaryText.text = '${ClientPrefs.framerate} FPS';
					FlxG.updateFramerate = ClientPrefs.framerate;
					FlxG.drawFramerate   = ClientPrefs.framerate;
					FlxG.sound.play(Paths.sound("vineboom"));
					meow.play(true);

					final coolX:Float = FlxG.random.float(0, 1280);
					final coolY:Float = FlxG.random.float(0, 720);
					for (i in 0...100) {
            		    new FlxTimer().start(0.004 * i, e -> {
					    	var a:FlxSprite = new FlxSprite().makeGraphic(32, 32, FlxG.random.color(0xFF000000, 0xFFFFFFFF));
							a.x = coolX;
							a.y = coolY;
							a.acceleration.y = 900;
							a.velocity.x = FlxG.random.float(-80, 80);
							a.velocity.y = FlxG.random.float(-400, -600);
							FlxTween.tween(a, {angle: FlxG.random.float(-60, 60), alpha: 0, "scale.x": 0, "scale.y": 0}, 2, {onComplete: e -> {
								a.destroy();
							}});
							insert(ind, a);
					    });
            		}
				}
			}, onComplete: e -> {
				FlxTween.tween(scaryText, {alpha: 0}, 3, {onComplete: e -> {
					FlxG.sound.music.destroy();
					FlxG.sound.music = null;

					ClientPrefs.framerate = 120;

					ClientPrefs.saveSettings();

					close();
				}, onUpdate: e -> {
					FlxG.sound.music.volume = scaryText.alpha;
					shock.alpha = scaryText.alpha / 3;
				}});
			}, ease: FlxEase.sineOut});
		});

		super.create();
	}

	override function update(e:Float) {
		super.update(e);
	}
}