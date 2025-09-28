package;

class CreditsState extends MusicBeatState {
	var credits:Array<Array<String>> = [
		// YES, IT LOOKS LIKE THIS
		["Mod Owner",      "ditto"],
		["Nael2xd",        "me",      "Programmer, Scripter and Visuals.\nIt's obvious that i own the mod", "https://www.youtube.com/@Nael2xd",                  "0xFFa3a3a3", "hi welcome to hell"],
		["Discord Server", "discord", "join for leaks and stuff, ig.",                                      "https://discord.gg/2Z4xRGSKuq",                     "0xFF5165f6", "pretty please?"],
		["JS Engine",      "js",      "Engine that i used and modded from.",                                "https://github.com/JordanSantiagoYT/FNF-JS-Engine", "0xFF34a943"],

		["w :3 best of the best", "this guy below is super cool and aweomse and better than qqqquintiple ma"],
		["cyklus's bestie", "cyklus", "best user in the entire world no one can beat them", "https://www.youtube.com/@s---cyklus-----s",     "0xff000069", "iam sigma i love linux gentoo everything fuck windows"],
		[".777sevenz_",     "nole",   "voice actor for free achievement lol",               "https://discord.com/users/1281495231090524192", "0xFF92620F", "wehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh"],
		["Snirozu",         "sneeze", "For the very epic alert code from Psych Online",     "https://github.com/Snirozu",                    "0xFFFFBB1A"],
		["Blossomical",     "goodhaxelib", "Amazing haxe library for cool window styles.",  "https://lib.haxe.org/p/customtitlebar/",        "0xFF939496"],

		["Helpers",     "Without these people, NRSM wouldn't exist!"],
		["BAMSER_REAL", "bamser", "Artist Contribution and Composer", "https://www.youtube.com/channel/UCDuHt-6M_GJ37zLf2IlGMMg", "0xff726b69", "you know what, idc, make it all of the lyrics of the song psycho pig by fgteev"],

		["Musicians",          "Funny music i took from outside sources"],
		["Raldi's Crackhouse", "rald",  "For the main menu title screen",                 "https://gamejolt.com/games/raldicrackhouse/769103", "0xffc3aa71"],
		["Kevin MacLeod",      "kevin", "For the shop (Bossa Bossa) and ciccidio (WWTP)", "https://www.youtube.com/@incompetech_kmac",         "0xFFC6C6C6"],

		["Composers",         "Composers who've contributed to this mod."],
		["Pyxlmated",         "peter",    "For those song(s):\nGrounded",                              "https://www.youtube.com/@Pyxlmated",                  "0xFFf8a597"],
		["ShadowHyper4925",   "shadow",   "For those song(s):\nZwrocony",                              "https://www.youtube.com/@Shadowhyper4925",            "0xFF2722a2"],
		["Sterminator813",    "sterm",    "For those song(s):\nProphecy",                              "https://www.youtube.com/@sterminator813",             "0xFF912300"],
		["safe_pd1mn",        "safe",     "For those song(s):\nSycophantic",                           "https://www.youtube.com/@safe_pd1mn",                 "0xFF5a02ae"],
		["Enzo Polis",        "enzo",     "For those song(s):\nUnnamed Dave Song, Existential Threat", "https://youtube.com/@enzo-polis",                     "0xFF006081"],
		["Udabi",             "undabi",   "For those song(s):\nMyriad",                                "https://www.youtube.com/@Udabi",                      "0xFF980200"],
		["ImFurrix",          "ImFortix", "For those song(s):\nWha Fort Side",                         "https://www.youtube.com/@TFTFortix8416",              "0xFFFFFFFF"],
		["fey.uhh14",         "fey",      "For those song(s):\nOcstactik",                             "https://www.youtube.com/@fey.uhh14",                  "0xffacbbcd"],
		["Kreboso7810",       "krebs",    "For those song(s):\nBloodthirsty",                          "https://www.youtube.com/@Kreboso7810",                "0xffca07d5"],
		["meshm8832",         "mash",     "For those song(s):\nVessel",                                "https://www.youtube.com/@meshm8832",                  "0xffdb3162"],
		["Monroe",            "momrow",   "For those song(s):\nAtaraxia",                              "https://www.youtube.com/@Monroe14",                   "0xffed8d01"],
		["Ugadi",             "ubadu",    "For those song(s):\nQuadruple",                             "https://www.youtube.com/@Monroe14",                   "0xfffffb8a"],
		["DHTheOctoGuy",      "dm",       "For those song(s):\nLake, Distorted Glitch",                "https://youtube.com/@dhtheoctoguy",                   "0xffeabfdd", "we are trying to deal with Bambi's Breaking phone Incident >:\\"],
		["Ori_64-h",          "ori",      "For those song(s):\nCorina",                                "https://youtube.com/@ori_64-h",                       "0xffb362a7"],
		["DendyGamer Covers", "dandy",    "For those song(s):\nGOD (REINCARNATION)",                   "https://www.youtube.com/@dendygamercovers3691",       "0xfff6d5c6", 'Not just remake, but a "REINCARNATION"'],
		["MrLambiLOL",        "lambi",    "For those song(s):\nVulgate (Lambi's Take)",                "https://www.youtube.com/@MrLambiLOL",                 "0xFFFFC90E"],

		["Spriters & Characters",          "Artist who've contributed for this mod."],
		["Vs Dave and Bambi",              "davenbab",  "The mod that started it all.",                     "https://gamebanana.com/mods/43201",                        "0xFF07ab40"],
		["Exospheric Corruption",          "exo",       "Sprites that i've used:\nTristan Sprite",          "https://gamebanana.com/mods/377748",                       "0xFFe565f4"],
		["Vs Dave and Bambi: Shadowified", "fied",      "Sprites that i've used:\nZwrocony (Land)",         "https://gamejolt.com/games/shadowified/811929",            "0xFF0000b6"],
		["Orien (mossyking)",              "oriien",    "Sprites that i've used:\nMorpheus Phase 5, Kunba, Vulgate Phase 2", "https://youtube.com/@mossyking",          "0xFF191b2a"],
		["glitchy",                        "glitch",    "Sprites that i've used:\nMorpheus Phase 5 Icons",  "https://www.youtube.com/channel/UCmQy-TeNFU8H9MdmsHxRA9A", "0xFFfd77ca"],
		["Coldjam",                        "cold",      "Sprites that i've used:\nBF Perspective",          "https://www.youtube.com/@coldjam",                         "0xFFe300cb"],
		["Mario Madness V2",               "mario",     "Sprites that i've used:\nBF around",               "https://gamebanana.com/mods/359554",                       "0xFF8d0101"],
		["PremiumElectricity",             "199404138", "Sprites that i've used:\nThrone Bambi, Joolboy",   "https://www.youtube.com/@premiumelectricity",              "0xFF222222"],
		["MrLambiLOL",                     "lambi",     "Sprites that i've used:\nKunba",                   "https://www.youtube.com/@MrLambiLOL",                      "0xFFFFC90E"],
		["Enzo Polis",                     "enzo",      "Sprites that i've used:\nDave Alpha 2",            "https://youtube.com/@enzo-polis",                          "0xFF006081"],
		["mrvidyas",                       "mrvidyas",  "Sprites that i've used:\nBF Back Sprites",         "https://www.youtube.com/channel/UClFVuA12EoG6wW292S2DK4g", "0xFFFFFFFF"],
		["MushyMushroom1245",              "mushroom",  "Sprites that i've used:\nMyriad",                  "https://www.youtube.com/@Mushy1245",                       "0xFFff0200"],
		["BobbbyOfficial",                 "bobbby",    "Sprites that i've used:\nCicidio",                 "https://www.youtube.com/@bobbbyofficial",                  "0xFFFFFFFF"],
		["Limbs",                          "limb",      "Sprites that i've used:\nAnthony Phase 2",         "https://discord.com/users/776232653296369695",             "0xff7a9f5c"],
		["Hortas Edition",                 "horta",     "Sprites that i've used:\nVehemence BG",            "https://gamebanana.com/mods/425525",                       "0xFF6a42a2"],
		["Days",                           "noico",     "Sprites that i've used:\nBlood",                   "???",                                                      "0xFF333333"],
		["PalkWasntTaken",                 "park",      "Sprites that i've used:\nBlood (fx)",              "https://www.youtube.com/channel/UC12BYGkzZhfPuME8yGaEBBg", "0xff12420f"],
		["Half_Joke",                      "hafj",      "Sprites that i've used:\nInmbis 1.5, Jeremy P2",   "https://www.youtube.com/channel/UCILybsv_QmGhWUPvMPbfodg", "0xFFcae4b4"],
		["NULLIFIED",                      "nullify",   "Sprites that i've used:\nInmbis BG",               "https://gamebanana.com/mods/414362",                       "0xFF7b7b7a"],
		["rysprite",                       "ris",       "Sprites that i've used:\nPuskas",                  "https://www.youtube.com/@ryspryte",                        "0xff005c19"],
		["Vs Mami.",                       "mam",       "Sprites that i've used:\nTetris Noteskin",         "https://gamebanana.com/mods/303790",                       "0xff4d238d"],
		["goobie63",                       "gob",       "Sprites that i've used:\nCorina",                  "https://www.youtube.com/@goobie63",                        "0xffa70023", "ImTrue937 MENTIONED!!"],
		["Monster of Monsters",            "mom",       "Sprites that i've used:\nGojira, Mothra",          "https://gamebanana.com/mods/410249",                       "0xfff74902"],

		["Shaders",      "GLSL Programmers who've made shaders and my life easier."],
		["xaot88",       "noico", "Shader for \"Night Sky 01\"",        "https://www.shadertoy.com/view/XsSXz3", "0xFF4b6097"],
		["jurnip",       "germ",  "Shader for \"Starfield (2022)\"",    "https://www.shadertoy.com/view/cdj3DW", "0xFF2860d2"],
		["Dave_Hoskins", "noico", "Shader for \"Galaxy of Universes\"", "https://www.shadertoy.com/view/MdXSzS", "0xFF5dff0c"],
		["Shane",        "noico", "Shader for \"Nebulous Tunnel\", \"Mobius Weave\"\nand \"Cheap Cloud Flythrough\"", "https://www.shadertoy.com/view/ltfBzM", "0xFFf1c2a8"],
		["laserdog",     "dog",   "Shader for \"magma rocks\"",         "https://www.shadertoy.com/view/4lXfR7", "0xFFff5c08"],
		["drift",        "noico", "Shader for \"2D Clouds\"",           "https://www.shadertoy.com/view/4tdSWr", "0xFF4d8ccf"],
		["sproxy",       "sprox", "Shader for \"Polar Infinity II\"",   "https://www.shadertoy.com/view/WfBSDd", "0xFFf560b9"],
		["mxr233",       "mxr",   "Shader for \"star trails\"",         "https://www.shadertoy.com/view/Wtl3D7", "0xFF596c9b"],
		["Dave_Hoskins", "noico", "Shader for \"Warp Speed 2\"",        "https://www.shadertoy.com/view/4tjSDt", "0xFFffaa76"],
		["Dubswitcher",  "dubs",  "Shader for \"Glitch effect test\"",  "https://www.shadertoy.com/view/7dSyRc", "0xFFcecece"],
		["TheNosiriN",   "nose",  "Shader for \"anamorphic effects\"",  "https://www.shadertoy.com/view/3tfcD8", "0xFFfefbda"],
		["flcoder",      "noico", "Shader for \"green smoke\"",         "https://www.shadertoy.com/view/NdcBR8", "0xFF15421a"]
	];
	var selection:Int = 0;
	
	var diskText:Array<Array<FlxText>> = [];
	var diskImgs:Array<Array<FlxSprite>> = [];
	var yShit:Array<Array<Int>> = [];
	var octo:WarpSpeed = new WarpSpeed();
	var exit:FlxText = new FlxText(0, 0, 1280, "").setFormat(Paths.font("vcr.ttf"), 18, 0xFFFFFFFF, CENTER);

	var speechS:FlxSprite  = new FlxSprite().loadGraphic(Paths.image("speaking"));
	var speechT:FlxText  = new FlxText(0, 0, 680, "shit").setFormat(Paths.font("vcr.ttf"), 36, 0xFF000000, CENTER);
	
	var gCredits:FlxGroup = new FlxGroup();
	var gSexoooo:FlxGroup = new FlxGroup();

	var speechProps:Array<Float> = [0, 0, 0, 0];

	var vcr:String = Paths.font("vcr.ttf");
	override function create() {
		diskText = [];
		diskImgs = [];
		yShit    = [];

		speechProps = [0, 0, 0, 0];

		var gBack:FlxGroup = new FlxGroup();
		var bg:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF224488);
		if (ClientPrefs.shaders) {
			bg.shader = octo;
		} else {
			bg.alpha = 0;
			FlxTween.tween(bg, {alpha: 0.2}, 4);
		}
		add(gBack);
		gBack.add(bg);

		for (i in 0...50) {
			if (ClientPrefs.lowQuality) break;
			
			var superWays:FlxSprite = new FlxSprite().makeGraphic(1020 + (i * 2), 720, 0xFF000000);
			superWays.screenCenter();
			superWays.alpha = 0.02;
			gBack.add(superWays);
		}

		add(gCredits);
		add(gSexoooo);

		for (credit in credits) {
			var i:Int = diskText.length;

			diskText.push([]);
			diskImgs.push([]);
			yShit.push([]);
			
			yShit[i].push(116);
			diskImgs[i].push(new FlxSprite().makeGraphic(984, 12, 0xFFFFFFFF));
			diskImgs[i][0].screenCenter();
			diskImgs[i][0].alpha = 0.5;
			gCredits.add(diskImgs[i][0]);
			
			if (credit.length == 2) { // Category
				yShit[i].push(26);
				diskText[i].push(new FlxText(0, 0, 1280, credit[0]).setFormat(vcr, 72, 0xFFFFFFFF, CENTER));
				diskText[i][0].setBorderStyle(FlxTextBorderStyle.SHADOW, 0xFF000000, 6, 14);
				
				yShit[i].push(88);
				diskText[i].push(new FlxText(0, 0, 1280, credit[1]).setFormat(vcr, 24, 0xFFFFFFFF, CENTER));
				diskText[i][1].setBorderStyle(FlxTextBorderStyle.SHADOW, 0xFF000000, 6, 14);
				gCredits.add(diskText[i][1]);
			} else { // User Credit
				var color:Int = Std.parseInt(credit[4]);

				if (credit[0] == "Snirozu" && credit.length == 5) {
					var http = new Http("https://raw.githubusercontent.com/Snirozu/Snirozu/refs/heads/main/README.md");
					http.onData = e -> {
						credit.push(e);
					}
					http.request();
				}

				yShit[i].push(0);
				diskImgs[i].push(new FlxSprite().makeGraphic(960, 116, color));
				diskImgs[i][1].screenCenter();
				gCredits.add(diskImgs[i][1]);
				
				yShit[i].push(10);
				diskImgs[i].push(new FlxSprite().loadGraphic(Paths.image('credits/${credit[1]}')));
				diskImgs[i][2].x = FlxG.initialWidth - 320;
				diskImgs[i][2].scale.set(0.66, 0.66);
				diskImgs[i][2].updateHitbox(); // Maybe necessary??
				gCredits.add(diskImgs[i][2]);

				for (j in 3...5) {
					yShit[i].push(0);
					diskImgs[i].push(new FlxSprite().makeGraphic(12, 116, 0xFFFFFFFF));
					diskImgs[i][j].x = j == 3 ? 148 : 1120;
					gCredits.add(diskImgs[i][j]);
				}
				
				yShit[i].push(5);
				diskText[i].push(new FlxText(220, 0, 1280, credit[0]).setFormat(vcr, 48, color, LEFT, FlxTextBorderStyle.OUTLINE));
				diskText[i][0].borderSize = 2;
				diskText[i][0].borderColor = 0xFF000000;
				
				yShit[i].push(55);
				diskText[i].push(new FlxText(220, 0, 1280, credit[2]).setFormat(vcr, 28, 0xFFFFFFFF, LEFT, FlxTextBorderStyle.OUTLINE));
				gCredits.add(diskText[i][1]);
			}
			
			gCredits.add(diskText[i][0]);
		}
		changeSelection(0, true);

		var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(1280, 240, [0x00000000, 0xff000000], ClientPrefs.lowQuality ? 16 : 1);
		gradSprite.y = 480;
		gSexoooo.add(gradSprite);
		
		var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(1280, 240, [0x00000000, 0xff000000], ClientPrefs.lowQuality ? 16 : 1);
		gradSprite.angle = 180;
		gSexoooo.add(gradSprite);
		
		var trans:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
		trans.scale.set(1.2, 1.2);
		FlxTween.tween(trans, {"scale.x": 0.2, "scale.y": 0.2, alpha: 0, angle: FlxG.random.float(-160, 160)}, 1.25, {ease: FlxEase.sineIn, onUpdate: e -> {
			trans.updateHitbox();
			trans.screenCenter();
		}, onComplete: e -> {
			trans.destroy();
		}});
		gSexoooo.add(trans);
		
		exit.y = FlxG.initialHeight - 28;
		gSexoooo.add(exit);

		speechS.scale.set(0.85, 0.7);
		speechS.updateHitbox();
		speechS.alpha = 0;
		speechT.alpha = 0;
		gSexoooo.add(speechS);
		gSexoooo.add(speechT);

		DiscordClient.changePresence("funny credits", "Looking at funny credits");
	}
	
	override function update(elapsed:Float) {
		if (ClientPrefs.shaders) octo.update(elapsed);
		speechProps[0] += elapsed;
		
		if (controls.BACK) {
			FlxG.sound.play(Paths.sound("cancelMenu"));
			FlxG.switchState(MainMenuState.new);
		} else if (controls.ACCEPT) {
			CoolUtil.browserLoad(credits[selection][3]);
		}
		
		if (speechProps[0] >= 2 && speechProps[1] == 0) {
			speechProps[1] = 1;

			if (credits[selection][5] != null) {
				speechS.screenCenter();
				speechS.y -= 220;
				FlxTween.tween(speechS, {alpha: 0.9}, 0.5);
				
				speechT.text = '"${credits[selection][5]}"';
				speechT.screenCenter();
				speechT.y -= 260;
				FlxTween.tween(speechT, {alpha: 1}, 0.5);

				speechProps[2] = selection;
				speechProps[3] = 0;
			}
		}

		if (controls.UI_UP_P) changeSelection(-1);
		else if (controls.UI_DOWN_P) changeSelection(1);
	}

	function changeSelection(l:Int, ?instant:Bool = false) {
		final oldS:Int = selection;
		selection += l;
		
		for (i in 0...2) {
			speechProps[i] = 0;
		}
		
		function wrap() {
			if (selection >= credits.length) selection = 0;
    	    else if (selection < 0) selection = credits.length - 1;
		}
		wrap();
		
		if (selection == diskImgs.length) {
			selection = 0;
		} else if (selection == -1) {
			selection = diskImgs.length - 1;
		}
		
		while (credits[selection].length == 2) {
			selection += l != 0 ? l : 1;
    	    wrap();
    	}

		speechProps[3] += 128 * Math.abs(oldS - selection);
		final isDown:Bool = oldS < selection;

		exit.text = 'Press [RETURN] to exit - Press [ACCEPT] to open link: ${credits[selection][3]}';

		for (i in 0...diskImgs.length) {
			var l:Int = 0;
			final m:Float = (128 * (i - selection)) + 260;

			for (j in diskImgs[i]) {
				FlxTween.cancelTweensOf(j);
				FlxTween.tween(j, {y: m + yShit[i][l], alpha: 0.8}, instant ? 0.01 : 2, {ease: FlxEase.circOut});
				FlxSpriteUtil.setBrightness(j, i == selection ? 0.5 : 0);
				l++;
			}

			for (j in diskText[i]) {
				FlxTween.cancelTweensOf(j);
				FlxTween.tween(j, {y: m + yShit[i][l], alpha: 0.8}, instant ? 0.01 : 2, {ease: FlxEase.circOut});
				l++;
			}
		}

		FlxTween.cancelTweensOf(speechS);
		FlxTween.cancelTweensOf(speechT);
		FlxTween.tween(speechS, {alpha: 0}, 0.33);
		FlxTween.tween(speechT, {alpha: 0}, 0.33);
		FlxTween.tween(speechS, {y: speechS.y + (isDown ? -speechProps[3] : speechProps[3])}, 2, {ease: FlxEase.circOut});
		FlxTween.tween(speechT, {y: speechT.y + (isDown ? -speechProps[3] : speechProps[3])}, 2, {ease: FlxEase.circOut});

		FlxG.sound.play(Paths.sound("scrollMenu"));
	}
}