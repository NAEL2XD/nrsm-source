package;

class FreeplayState extends MusicBeatState {
	public static var songs2Add:Array<Dynamic> = [
		{
			typeof: "category",
			title:  "OLD SONGS",
			color: [0xFFa8b0b3, 0xFFa0a7ad, 0xFF737c83]
		},
		{
			typeof: "song",
			title: "Grounded",
			realTitle: null,
			author: "Pyxlmated",
			color: "1891d3"
		},
		{
			typeof: "song",
			title: "Zwrócony",
			realTitle: "Zwrocony",
			author: "ShadowHyper4925",
			color: "00a100"
		},
		{
			typeof: "song",
			title: "PROPHECY",
			realTitle: "prophecy",
			author: "Sterminator813",
			color: "ff74ff",
			font: "fraktur.ttf",
			widthInc: 96
		},
		{
			typeof: "song",
			title: "รץς๏קђคภՇเς",
			realTitle: "Sycophantic",
			author: "Safe1444",
			color: "0018a6"
		},
		{
			typeof: "song",
			title: "Unnamed Dave Song",
			realTitle: null,
			author: "Enzo Polis",
			color: "93d7d8"
		},
		{
			typeof: "song",
			title: "ᴍʏʀɪᴀᴅ",
			realTitle: "Myriad",
			author: "Udabí",
			color: "050e2b"
		},
		{
			typeof: "song",
			title: "Wha Fort Side",
			realTitle: null,
			author: "ImFurrix",
			color: "059bd9"
		},
		{
			typeof: "song",
			title: "ʞıʇɔɐʇsɔO",
			realTitle: "Ocstactik",
			author: "fey.uhh14",
			color: "8d0a00"
		},
		{
			typeof: "song",
			title: "血に飢えた",
			realTitle: "Bloodthirsty",
			author: "Kreboso7810",
			color: "b80000",
			widthInc: 128
		},
		{
			typeof: "song",
			title: "Vessel",
			realTitle: null,
			author: "meshm8832",
			color: "b2a580"
		},
		{
			typeof: "song",
			title: "Ataraxia",
			realTitle: null,
			author: "Monroe",
			color: "d4dfd8"
		},
		{
			typeof: "category",
			title:  "NEW SONGS",
			color: [0xFFf4d760, 0xFFe7c651, 0xFFd5b54a]
		},
		{
			typeof: "song",
			title: "Quadruple",
			realTitle: null,
			author: "Ugadi",
			color: "d4dfd8"
		},
		{
			typeof: "song",
			title: "Λίμνη",
			realTitle: "lake",
			author: "DHAnimations10",
			color: "138e00",
			widthInc: 84
		},
		{
			typeof: "song",
			title: "Cornia",
			realTitle: null,
			author: "Ori_64-h",
			color: "000019"
		},
		{
			typeof: "song",
			title: "დამახინჯებული შეცდომა",
			realTitle: "Distorted Glitch",
			author: "DHAnimations10",
			color: "89a181"
		},
		{
			typeof: "song",
			title: "Memorial",
			realTitle: null,
			author: "banser_real",
			color: "bd4d4b"
		},
		{
			typeof: "song",
			title: "GOD (REINCARNATION)",
			realTitle: null,
			author: "dendygamercovers3691",
			color: "bb003a"
		},
		{
			typeof: "song",
			title: "ʋʊʟɢǟȶɛ (Lambi's take)",
			realTitle: "Vulgate (Lambi's Take)",
			author: "MrLambiLOL",
			color: "318937"
		}
	];

	var valInc:Array<Int> = [50, 60, 54, 64, 53, 103, 40, 66];

	var precachesS:Array<Array<FlxSprite>> = [];
	var precachesT:Array<Array<FlxText>> = [];
	var thumbnail:FlxSprite = new FlxSprite();
	var background:FlxBackdrop = new FlxBackdrop(FlxGridOverlay.createGrid(60, 60, 120, 120, true, 0xff000000, 0x0));
	var bopShit:FlxSprite = new FlxSprite(1, 0);

	var gSong:FlxGroup;
	var gOther:FlxGroup;
	public static var gExtra:FlxGroup;
	
	public static var selection:Int = 0;
	public static var beatArray:Array<Float> = [];
	
	var curSongPlay:String = "";
	var effs:Anamorphic = new Anamorphic();
	var pitchSpeed:Float = 1;
	public static var instance:FreeplayState;

	var grad:FlxSprite = FlxGradient.createGradientFlxSprite(80, 640, [0x00000000, 0xff000000], ClientPrefs.lowQuality ? 16 : 1);
	var pc:FlxSprite = new FlxSprite(12, -60).loadGraphic(Paths.image("PLAYCOIN"));
	var coolCurrency:FlxText = new FlxText(80, -60, 1280, "" + FlxG.save.data.playCoin).setFormat(Paths.font("vcr.ttf"), 40, 0xFF00FF00);

	var chooseSND:FlxSound = FlxG.sound.load(Paths.sound("scrollMenu"));
	var chooseTMR:FlxTimer = new FlxTimer();
	var chooseInt:Int = 0;
	var hasUnlock:Bool = false;
	
	override function create() {
		instance = this;
		beatArray = Main.baBackup;

		if (FlxG.save.data.shopping.ceaseUnlock && !Main.ceaseAdded) {
			songs2Add.insert(21, {
				typeof: "song",
				title: "Cease (Remake)",
				realTitle: null,
				author: "casper real!!1",
				color: "ffffff",
			});

			Main.ceaseAdded = true;
		}

		if (FlxG.save.data.secretCicci && !Main.cicciAdded) {
			songs2Add.push({
				typeof: "category",
				title:  "SECRET SONGS",
				color: [0xffff00d4, 0xffa200b8, 0xff7e007e]
			});
			songs2Add.push({
				typeof: "song",
				title: "Existential Threat",
				realTitle: null,
				author: "Enzo Polis",
				color: "3f1028"
			});

			Main.cicciAdded = true;
		}

		MusicBeatState.windowNameSuffix = " - Mid Freeplay";
		MusicBeatState.windowNameSuffix2 = "";
		DiscordClient.changePresence("THE MID FREEPLAY SHIT", "scrollign things");

		FlxG.mouse.visible = false;
		CoolUtil.difficulties = ["Normal", "Nerfed"];
		CoolUtil.currentDifficulty = CoolUtil.difficultyString();
		
		gOther = new FlxGroup();
		add(gOther);
		gSong = new FlxGroup();
		add(gSong);
		gExtra = new FlxGroup();
		add(gExtra);
		
		thumbnail.makeGraphic(1280, 720, 0xFF000000);
		if (ClientPrefs.shaders) {
			thumbnail.shader = effs;
		}
		thumbnail.scale.set(1.1, 1.1);
		thumbnail.updateHitbox();
		thumbnail.screenCenter();
		gOther.add(thumbnail);

		background.alpha = 0.22;
		gOther.add(background);
		
		for (types in songs2Add) {
			final i:Int = precachesS.length;

			precachesS.push([]);
			precachesT.push([]);

			if (types.typeof == "category") {
				for (j in 0...75) {
					if (ClientPrefs.lowQuality) break;

					precachesS[i].push(new FlxSprite().makeGraphic(512 + (5 * j), 68, types.color[0]));
					precachesS[i][j].screenCenter();
					gSong.add(precachesS[i][j]);
					precachesS[i][j].alpha = 0.015;
				}

				precachesT[i].push(new FlxText(0, 0, 1280, types.title).setFormat(Paths.font("vcr.ttf"), 74, types.color[1], CENTER, OUTLINE));
				precachesT[i][0].borderSize = 2;
				precachesT[i][0].borderColor = types.color[2];
				gSong.add(precachesT[i][0]);
			} else {
				if (types.realTitle == null) {
					types.realTitle = types.title;
				}

				if (types.title == "Quadruple" && FlxG.random.bool(5)) {
					types.title = "No, we're not removing this song.";
					types.author = "Cry about it, you ALPHA-RED-BLUE-GREEN hater person";
				}

				final l:Int = Std.int((types.title.length * 28) + 28) + (types.widthInc == null ? 0 : types.widthInc);

				precachesS[i].push(new FlxSprite().makeGraphic(l, 80, 0xFFFFFFFF));
				precachesS[i][0].screenCenter();
				gSong.add(precachesS[i][0]);

				precachesS[i].push(new FlxSprite().makeGraphic(l + 20, 60, 0xFFFFFFFF));
				precachesS[i][1].screenCenter();
				gSong.add(precachesS[i][1]);

				precachesS[i].push(new FlxSprite().makeGraphic(l - 8, 72, 0xFF000000));
				precachesS[i][2].screenCenter();
				gSong.add(precachesS[i][2]);

				precachesS[i].push(new FlxSprite().makeGraphic(l + 12, 52, 0xFF000000));
				precachesS[i][3].screenCenter();
				gSong.add(precachesS[i][3]);

				precachesT[i].push(new FlxText(0, 0, 1280, types.title).setFormat(Paths.font(types.font == null ? "freeplay/freeplay.otf" : 'freeplay/${types.font}'), 56, 0xFFFFFFFF, CENTER));
				gSong.add(precachesT[i][0]);

				precachesT[i].push(new FlxText(0, 0, 1280, 'By ${types.author}').setFormat(Paths.font("vcr.ttf"), 20, 0xFFFFFFFF, CENTER));
				gSong.add(precachesT[i][1]);
			}
		}
		changeSelection(0, true);
		
		var barBot:FlxSprite = new FlxSprite().makeGraphic(1280, 28, 0xFF000000);
		barBot.alpha = 0.8;
		barBot.y = 692;
		gExtra.add(barBot);
		
		final shits:Array<String> = ["[SPACE] to listen to this song", "[CTRL] to open Gameplay Modifiers", "[ENTER] to play this chart"];
		for (i in -1...2) {
			var barBotT:FlxText = new FlxText(420 * i, 698, 1280, shits[i+1]).setFormat(Paths.font("vcr.ttf"), 18, 0xFFFFFFFF, CENTER, OUTLINE);
			barBotT.borderSize = 1;
			barBotT.borderColor = 0xFF696969;
			gExtra.add(barBotT);
		}

		if (PlayState.pointsOnEnd != 0) {
			var ding:FlxSound = FlxG.sound.load(Paths.sound("confirmMenu"));
			ding.volume = 0.66;

			grad.angle = 90;
			grad.updateHitbox();
			grad.y = -360;
			FlxTween.tween(grad, {y: -285}, 0.8, {ease: FlxEase.expoOut});
			add(grad);
			
			pc.scale.set(0.5, 0.5);
			pc.updateHitbox();
			FlxTween.tween(pc, {y: 12}, 0.8, {ease: FlxEase.expoOut});
			add(pc);

			coolCurrency.text = "" + FlxG.save.data.playCoin;
			FlxTween.tween(coolCurrency, {y: 16}, 0.8, {ease: FlxEase.expoOut});
			add(coolCurrency);

			new FlxTimer().start(5, e -> {
				FlxG.sound.play(Paths.sound("bell"));
				
				FlxTween.tween(pc, {y: -60}, 0.9, {ease: FlxEase.sineIn});
				FlxTween.tween(coolCurrency, {y: -56}, 0.9, {ease: FlxEase.sineIn});
				FlxTween.tween(grad, {y: -360}, 0.9, {ease: FlxEase.sineIn});
			});

			var pitch:Float = 0;
			var incrementlo:Int = FlxG.save.data.playCoin;
			var smexy:Array<FlxSprite> = [];
			for (_ in 0...PlayState.pointsOnEnd) {
				final l:Int = smexy.length;
				smexy.push(new FlxSprite().loadGraphic(Paths.image("PLAYCOIN")));
				smexy[l].scale.set(0.4, 0.4);
				smexy[l].updateHitbox();
				smexy[l].screenCenter();
				smexy[l].color = 0xFF00FF00;
				smexy[l].y = 740;
				smexy[l].acceleration.y = 700;
				smexy[l].velocity.x = FlxG.random.float(-480, 480);
				smexy[l].velocity.y = FlxG.random.float(-500, -1100);
				smexy[l].alpha = 0.75;
				FlxTween.tween(smexy[l], {angle: FlxG.random.float(-180, 180)}, 5);
				add(smexy[l]);

				new FlxTimer().start(FlxG.random.float(1.6, 2.6), e -> {
					FlxTween.tween(smexy[l], {x: 18, y: 18, alpha: 0}, .9, {ease: FlxEase.sineInOut, onComplete: e -> {
						FlxTween.cancelTweensOf(smexy[l]);
						smexy[l].destroy();

						pc.scale.x += .05;
						pc.scale.y += .05;
						FlxTween.cancelTweensOf(pc);
						FlxTween.tween(pc, {"scale.x": .5, "scale.y": .5}, 0.66, {ease: FlxEase.sineOut});

						incrementlo++;
						coolCurrency.text = "" + incrementlo;

						ding.stop();
						ding.pitch = pitch + 1;
						ding.play();
						pitch += 0.025;
					}});
				});
			}

			FlxG.sound.play(Paths.sound("pickup"));

			FlxG.save.data.playCoin += PlayState.pointsOnEnd;
			FlxG.save.flush();
		}

		// maen
		if (FlxG.save.data.playCoin >= 100) {
			Main.achievements.push(275569);
		}
		if (FlxG.save.data.playCoin >= 500) {
			Main.achievements.push(275570);
		}
		if (FlxG.save.data.playCoin >= 1000) {
			Main.achievements.push(275571);
		}

		if (FlxG.save.data.songPlays >= 1) {
			Main.achievements.push(275873);
		}
		if (FlxG.save.data.songPlays >= 5) {
			Main.achievements.push(275874);
		}
		if (FlxG.save.data.songPlays >= 10) {
			Main.achievements.push(275874);
		}
		
		PlayState.pointsOnEnd = 0;
		super.create();
	}
	
	function ceaseEffect(?game:Bool = false) {
		if (songs2Add[selection].title == "Cease (Remake)" && game) {
			CoolUtil.GJ_UnlockAchievement(276339);
			while (true) {} // Act like it crashed
		}
	}

	public function updatePitchShit() {
		if (curSongPlay == "") {
			pitchSpeed = 1;
			if (FlxG.sound.music != null) FlxG.sound.music.pitch = pitchSpeed;
			return;
		}

		pitchSpeed = ClientPrefs.getGameplaySetting('songspeed', 1);
		FlxG.sound.music.pitch = pitchSpeed;

		if (beatArray != null || beatArray.length != 0) {
			beatArray[0] = beatArray[3] * pitchSpeed;
			beatArray[1] = 0;

			Main.baBackup = beatArray;
		}
	}
					
	override function update(elapsed:Float) {
		thumbnail.angle = Math.sin(Timer.stamp()) * 2.5;
		final fart:String = songs2Add[selection].realTitle;

		final varSh:Float = beatArray == null ? 90 : beatArray[0];
		background.x = (background.x + (varSh / ClientPrefs.framerate)) % 120;
		background.y = (Math.sin(Timer.stamp()) * varSh / 1.15) + precachesT[0][0].y;
		//background.angle = beatArray == null ? 0 : Math.sin(Timer.stamp()) * 14;

		if (FlxG.mouse.wheel != 0) {
			changeSelection(-FlxG.mouse.wheel);
		}
		
		if (controls.BACK) {
			FlxG.sound.play(Paths.sound("cancelMenu"));
			FlxG.switchState(MainMenuState.new);
		} else if (FlxG.keys.justPressed.CONTROL) {
			openSubState(new GameplayChangersSubstate());
		} else if (FlxG.keys.justPressed.SPACE && fart != curSongPlay) {
			if (FlxG.sound.music != null) {
				FlxG.sound.music.destroy();
			}
			
			beatArray = null;
			if (fart == "Cease (Remake)") { // Crash fix
				CoolUtil.coolError("Cease (Remake) failed to play!\nTry any other song!\n\nBut do not press [ACCEPT].", "JS Engine Anti-Crash Prevention");
				changeSelection(-1);
			} else {
				pitchSpeed = ClientPrefs.getGameplaySetting('songspeed', 1);
				try {
					final songLowercase:String = Paths.formatToSongPath(fart);
					final json:Song.SwagSong = Song.parseJSONshit(File.getContent(Paths.modsJson('$songLowercase/${Highscore.formatSong(songLowercase, 1)}')));

					beatArray = [json.bpm, 0, selection, json.bpm, 0, 0];
				} catch(e) {
					trace(e);
				}

				FlxG.sound.playMusic(Paths.inst(fart));
				if (beatArray != null) {
					beatArray[4] = Timer.stamp();
					beatArray[5] = FlxG.sound.music.length;
				}
				FlxG.sound.music.looped = false;
				FlxG.sound.music.onComplete = function() {
					curSongPlay      = "";
					FlxG.sound.music = null;
					beatArray        = null;
					Main.baBackup    = null;
				};
				FlxG.sound.music.pitch = pitchSpeed;

				curSongPlay = fart;
				updatePitchShit();

				for (j in precachesS) {
					for (k in j) {
						k.scale.x = 1;
						k.angle = 0;
					}
				}
				
				for (j in precachesT) {
					for (k in j) {
						k.scale.x = 1;
						k.angle = 0;
					}
				}
			}
		} else if (controls.ACCEPT != FlxG.keys.justPressed.SPACE) {
			ceaseEffect(true);

			if (fart != "Cease (Remake)") {
				openSubState(new SubChoose());
			}
		}

		if (controls.UI_UP_P) changeSelection(-1);
		else if (controls.UI_DOWN_P) changeSelection(1);

		if (beatArray != null) {
			var done:Bool = false;
			while (Timer.stamp() - beatArray[4] >= (120 / beatArray[0]) * beatArray[1]) {
				if (!done) {
					bopShit.x += .2;
					FlxTween.cancelTweensOf(bopShit);
					FlxTween.tween(bopShit, {x: 1}, 110 / beatArray[0], {ease: FlxEase.sineOut});

					done = true;
				}

				beatArray[1]++;
			}

			final t:Int = Std.int(beatArray[2]);
			final a:Float = Math.sin(Timer.stamp() * (beatArray[0] / 120)) * 2;
			for (j in precachesS[t]) {
				j.scale.x = bopShit.x;
				j.angle = a;
			}
	
			for (j in precachesT[t]) {
				j.scale.x = bopShit.x;
				j.angle = a;
			}
		}

		super.update(elapsed);
	}

	override public function destroy() {
		// Clear all cached assets
		precachesS = [];
		precachesT = [];
		gSong.clear();
		gExtra.clear();
		
		if (thumbnail != null) {
			thumbnail.destroy();
			thumbnail = null;
		}
		
		Main.baBackup = beatArray;
		beatArray     = null;
		super.destroy();
	}

	function changeSelection(l:Int, ?instant:Bool = false) {
		function wrap() {
			if (selection >= precachesS.length) {
				selection = 0;
			} else if (selection <= -1) {
				selection = precachesS.length - 1;
			}
		}

		selection += l;
		wrap();

		if (songs2Add[selection].typeof == "category") {
			if (l == 0) {
				l = 1;
			}

			selection += l;
			wrap();
		}

		final song:String = songs2Add[selection].realTitle;
		for (i in 0...precachesS.length) {
			// This is so stupid but it works.
			final m:Float = (i * 90) - ((selection / songs2Add.length) * ((songs2Add.length * 3) * songs2Add.length));
			final isNew:Bool = songs2Add[i].typeof == "category";

			var k:Int = 0;
			for (j in precachesS[i]) {
				if (!isNew) {
					FlxSpriteUtil.setBrightness(j, i == selection ? 0.5 : 0);
				}
				FlxTween.cancelTweensOf(j);
				FlxTween.tween(j, {y: valInc[isNew ? 7 : k] + m, "scale.x": 1}, instant ? 0.01 : 2, {ease: FlxEase.backOut});
				k++;
			}

			for (j in precachesT[i]) {
				FlxTween.cancelTweensOf(j);
				FlxTween.tween(j, {y: valInc[isNew ? 7 : k] + m - (isNew ? 4 : 0), "scale.x": 1}, instant ? 0.01 : 2, {ease: FlxEase.backOut});
				k++;
			}
		}

		FlxTween.cancelTweensOf(background);
		FlxTween.cancelTweensOf(thumbnail);
		FlxTween.tween(background, {alpha: background.alpha - 0.2}, 0.66);
		FlxTween.tween(thumbnail, {alpha: thumbnail.alpha - 1}, 0.66, {onComplete: e -> {
			thumbnail.alpha = 0;
			if (song == "Cease (Remake)") {
				thumbnail.makeGraphic(1280, 720, 0xFFf3f3f3);
			} else {
				thumbnail.loadGraphic(Paths.image('thumbs/${song}'));
			}
			background.destroy();
			background = new FlxBackdrop(FlxGridOverlay.createGrid(60, 60, 120, 120, true, Std.parseInt('0xff${songs2Add[selection].color}'), 0x0));
			background.alpha = 0;
			FlxTween.tween(background, {alpha: 0.2}, 0.66);
			gOther.add(background);
			FlxTween.tween(thumbnail, {alpha: 1}, 0.66);
		}});

		chooseTMR.cancel();
		chooseTMR.start(0.2, e -> chooseInt = 0);

		chooseSND.pitch = 1 + (0.05 * chooseInt);
		chooseSND.play(true);
		chooseInt++;

		if (chooseInt > 99) {
			chooseInt = 100;
			if (!hasUnlock) {
				hasUnlock = true;
				CoolUtil.GJ_UnlockAchievement(276960);
			}
		}
	}
}

class SubChoose extends MusicBeatSubstate {
	var nices:Array<Array<FlxSprite>> = [];
	var isLeaving:Bool = false;
	var held:Bool = true;

	override function create() {
		FlxG.sound.play(Paths.sound('confirmMenu'));
		isLeaving = false;
		held = true;

		var supers:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
		supers.alpha = 0;
		FlxTween.tween(supers, {alpha: 0.6}, 1);
		add(supers);

		var i:Int = 0;
		for (diff in CoolUtil.difficulties) {
			nices.push([]);
			nices[i].push(new FlxSprite().makeGraphic(480, 260, 0xFFFFFFFF));
			nices[i][0].x = i == 0 ? 130 : 670;
			nices[i][0].y = 1280;
			FlxTween.tween(nices[i][0], {y: 400}, 2, {ease: FlxEase.backOut});
			add(nices[i][0]);

			nices[i].push(new FlxSprite().makeGraphic(464, 244, 0xFF000000));
			nices[i][1].x = i == 0 ? 138 : 678;
			nices[i][1].y = 1288;
			FlxTween.tween(nices[i][1], {y: 408}, 2, {ease: FlxEase.backOut});
			add(nices[i][1]);

			var tex:FlxText = new FlxText(0, 0, 1280, diff).setFormat(Paths.font("vcr.ttf"), 98, 0xFFFFFFFF, CENTER);
			tex.x = i == 0 ? -274 : 270;
			tex.y = 1564;
			FlxTween.tween(tex, {y: 480}, 2, {ease: FlxEase.backOut});
			add(tex);

			i++;
		}
		
		var choose:FlxText = new FlxText(0, 60, 1280, "Choose a difficulty.").setFormat(Paths.font("vcr.ttf"), 56, 0xFFFFFFFF, CENTER);
		choose.scale.y = 0;
		choose.alpha = 0;
		FlxTween.tween(choose, {alpha: 0.8, "scale.y": 1}, 1, {ease: FlxEase.backOut});
		add(choose);

		super.create();
	}

	var useNormal:Bool = true;
	override function update(elapsed:Float) {
		if (isLeaving) return;

		if (!held) {
			if (controls.BACK) {
				for (sprite in members) {
					FlxTween.tween(sprite, {alpha: 0, "scale.y": 0.5}, 1, {onComplete: e -> close()});
				}
	
				FlxG.sound.play(Paths.sound('cancelMenu'));
				isLeaving = true;
			} else if (controls.UI_LEFT_P) {
				useNormal = true;
				FlxG.sound.play(Paths.sound("scrollMenu"));
			} else if (controls.UI_RIGHT_P) {
				useNormal = false;
				FlxG.sound.play(Paths.sound("scrollMenu"));
			} else if (controls.ACCEPT) {
				FlxG.sound.play(Paths.sound('confirmMenu'));
	
				final cirDiff:Int = useNormal ? 0 : 1;
				final songLowercase:String = Paths.formatToSongPath(FreeplayState.songs2Add[FreeplayState.selection].realTitle);
				final poop:String = Highscore.formatSong(songLowercase, cirDiff);
				final s:String = '$songLowercase/$poop';
				if(FileSystem.exists(Paths.modsJson(s)) || FileSystem.exists(Paths.json(s))) {
					PlayState.SONG = Song.loadFromJson(poop, songLowercase);
					PlayState.storyDifficulty = cirDiff;
	
					for (sprite in members) {
						final sprX:Float = (cast sprite:FlxSprite).x;
						final sprY:Float = (cast sprite:FlxSprite).y;
						FlxTween.tween(sprite, { 
							x: sprX + FlxG.random.float(-200, 200),
							y: sprY + FlxG.random.float(240, 480),
							angle: FlxG.random.float(-90, 90),
							alpha: 0
						}, 2, {ease: FlxEase.sineIn});
					}
					
					var yesSir:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
	    			yesSir.alpha = 0;
	    			FlxTween.tween(yesSir, {alpha: 1}, 2, {onComplete: e -> LoadingState.loadAndSwitchState(PlayState.new)});
	    			FreeplayState.gExtra.add(yesSir);
					
					function yes(Value:Float):Void  {
						FlxG.sound.music.pitch = Value;
					}
					
					FlxTween.num(FlxG.sound.music.pitch, 0, 2, {onComplete: e -> {
						FlxG.sound.music.pitch = 1;
						FlxG.sound.music.stop();
						FlxG.sound.music.destroy();
					}}, yes);
					
					FreeplayState.beatArray = null;
					isLeaving = true;
					return;
				}
	
				trace("nuh uh not playin there.");
			}
		}

		var yes:Bool = false;
		for (nine in nices) {
			for (nin in nine) FlxSpriteUtil.setBrightness(nin, yes != useNormal ? 0.5 : 0);
			yes = true;
		}

		held = controls.ACCEPT;

		super.update(elapsed);
	}
}