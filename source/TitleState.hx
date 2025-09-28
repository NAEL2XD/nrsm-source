package;

import lime.graphics.Image;

class TitleState extends MusicBeatState {
	public static var muteKeys:Array<FlxKey> = [ZERO];
	public static var volumeDownKeys:Array<FlxKey> = [NUMPADMINUS, MINUS];
	public static var volumeUpKeys:Array<FlxKey> = [NUMPADPLUS, PLUS];

	var listsOfTHR:Array<String> = FileSystem.readDirectory("assets/images/throwables");
    var listsOfSPRTHR:Array<FlxSprite> = [];
    var curSpawned:String = "";

    var white:FlxSprite = new FlxSprite().makeGraphic(1920, 1080, 0xFFf3f3f3);
    var paint:FlxSprite = new FlxSprite().loadGraphic(Paths.image("paint"));
    var funny:FlxBackdrop = new FlxBackdrop(Paths.image("guy"));
    var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(1280, 240, [0, 0xff000000], 1);
    var press:Array<FlxText> = [];
    var textBS:Array<FlxText> = [];

    var bpmShit:Array<Float> = [110, 1, Timer.stamp()];
    var canPress:Bool = false;
    var goingBack:Bool = false;

    var mouseData:Array<Float> = [0, 0];

    // easter egg
    var peterEGG:Bool = false;

    final RAND:Array<String> = [ // Quotes, i made.
		"Trust me, it's an update.",
		"Hello, i am a mod",
		"this mod is mid!! -some dude",
		"trace('Hello, World!');",
		"Hello, i am ciccidio and i am bad.",
		"STOP PLAYING NUSM, IT IS OLD AND BAD",
		"Song name is \"mus_menu\"",
		"Psst, press P",
		"Codes are not available until GTA VI Releases",
		"Welcome and Welcome",
		"Join my discord for cool ass updates",
		"what was i saying again?",
        "Real",
        "Raldi forced me to add this line",
        "jordina",
        "how do i kill the sun",
        "bitch",
        "defidenly nael engine",
        ":3",
        "Cyklus Was Here",
        "Diarrhea",
        "coolerswager",
        "<(:-:>))>",
        "PETERS ON MY SCREAM OH MAAMAA HELP ME AAAA",
        "Hey viewers, see my gamejolt page please",
        "hey guys, today, let's make a js engine port",
        "it's official, jordan santiago hates this mod!",
        "yre'ou"
	];

    var keyShitLol:Array<FlxKey> = [C, R, A, Z, A, Y, Y];
    var keyCount:Int = 0;

    override function create() {
        FlxG.autoPause = false;
        
        Paths.music("mus_menu-peter");
        Paths.sound("vineboom");

        for (img in listsOfTHR) {
            img = img.split(".png")[0];
            Paths.image('throwables/$img');
        }

        add(white);

        var intro:FlxSprite = new FlxSprite().loadGraphic(Paths.image("intro"));
        intro.scale.set(0.675, 0.6);
        intro.updateHitbox();
        intro.screenCenter();
        intro.alpha = 0;
        FlxTween.tween(intro, {alpha: 1}, 1);
        new FlxTimer().start(3.866, e -> {
            FlxTween.tween(intro, {alpha: 0}, 0.5, {onComplete: e -> intro.destroy()});
        });
        add(intro);

        var hxLogo:FlxSprite = new FlxSprite().loadGraphic(Paths.image("HXF"));
        hxLogo.scale.set(0.75, 0.6);
        hxLogo.updateHitbox();
        hxLogo.screenCenter();
        hxLogo.y += 120;
        hxLogo.alpha = 0;
        add(hxLogo);

        var text:FlxText = new FlxText(0, 0, 1280, RAND[FlxG.random.int(0, RAND.length - 1)]).setFormat(Paths.font("vcr.ttf"), 44, 0xFF000000, CENTER);
        text.alpha = 0;
        new FlxTimer().start(4.366, e -> {
            FlxTween.tween(text, {alpha: 1}, 0.5, {onComplete: e -> {
                new FlxTimer().start(2, e -> {
                    FlxTween.tween(text, {alpha: 0}, 0.5, {onComplete: e -> {
                        text.destroy();
                    }});

                    FlxTween.tween(paint, {alpha: 1}, 0.5);
                    FlxTween.tween(hxLogo, {alpha: 0}, 0.5);
                    FlxTween.tween(funny, {alpha: 0.3}, 0.5);
                    FlxTween.tween(gradSprite, {alpha: 0.7}, 0.5);
                });
            }});

            FlxTween.tween(hxLogo, {alpha: 1}, 0.5);
        });
        text.screenCenter();
        text.y = 110;
        add(text);

        paint.scale.set(1.25, 1.25);
        paint.updateHitbox();
        paint.screenCenter();
        paint.alpha = 0;
        add(paint);
        trace(paint);

        funny.alpha = 0;
        FlxTween.tween(funny, {angle: 1000000}, 10000);
        add(funny);

		gradSprite.y = 480;
        gradSprite.alpha = 0;
		add(gradSprite);

        new FlxTimer().start(7.110, e -> {
            var c:Int = 0;
            final names:Array<String> = ["Nael's", "Revamped", "Spamming", "Mod"];

            new FlxTimer().start(.32, e -> {
                if (c == 4) {
                    FlxG.camera.flash();

                    canPress = true;

                    for (i in 0...15) {
                        press[i].visible = true;
                    }

                    MusicBeatState.windowNameSuffix = " - Fucker's Title Screen";
                } else {
                    var t:FlxText = new FlxText(0, 0, 1280, names[c]).setFormat(Paths.font("vcr.ttf"), 96, FlxG.random.color(0xFF000000, 0xFFFFFFFF), CENTER);
                    t.setBorderStyle(OUTLINE, FlxColor.BLACK, 4, 4);
                    t.scale.set(FlxG.random.float(-4, 4), FlxG.random.float(-4, 4));
                    t.angle = FlxG.random.float(-90, 90);
                    t.alpha = 0;
                    add(t);
                    textBS.push(t);
                    FlxTween.tween(textBS[c], {"scale.x": 1, "scale.y": 1, angle: 1, alpha: 1}, .66, {ease: FlxEase.backOut});
                }
                
                c++;
            }, 5);
        });

        var string:String = 'Press [${text.text == "Psst, press P" || FlxG.random.bool(1) ? "  P  " : "ENTER"}] to Play!';
        for (i in 0...20) {
            var grrs:FlxText = new FlxText(0, 0, 1280, string).setFormat(Paths.font("vcr.ttf"), 76, i == 0 ? 0xFFFFFFFF : 0xFF00FFFF, CENTER);
            grrs.setBorderStyle(SHADOW, FlxColor.BLACK, 8, 8);
            grrs.alpha = i == 0 ? 1 : 0.25;
            grrs.visible = false;
            press.push(grrs);
            add(press[i]);
        }

        FlxG.sound.playMusic(Paths.music("mus_menu"));
        bpmShit[2] = Timer.stamp();

        new FlxTimer().start(45, e -> {
            var t:FlxText = new FlxText(0, 0, 1280, "Press [ENTER] you dumbass").setFormat(Paths.font("vcr.ttf"), 96, 0xFFFFFFFF);
            t.screenCenter();
            t.alpha = 0;
            t.borderStyle = OUTLINE;
            t.borderColor = 0xFF000000;
            t.borderSize = 2;
            FlxTween.tween(t, {alpha: 1}, 0.5);
            add(t);

            new FlxTimer().start(45, e -> {
                var count:Int = 59;
                var sound:FlxSound = FlxG.sound.load(Paths.sound("angry-roblox"));
                CoolUtil.GJ_UnlockAchievement(275572);

                new FlxTimer().start(0.01, e -> {
                    t.x = FlxG.random.float(-400, 1280);
                    t.y = FlxG.random.float(-20, 720);
                    t.color = FlxG.random.color();
                    t.size = FlxG.random.int(16, 140);
                    t.borderSize = FlxG.random.int(16, 40);

                    sound.pitch = FlxG.random.float(0.5, 1.5);

                    count++;
                    if (count > 90) {
                        count = 0;
                        sound.play(true);
                    }
                }, 0);
            });
        });

        MusicBeatState.windowNameSuffix = " - Amazing Title Screen";
        super.create();
    }

    var softlocked:Bool = false;
    override function update(_:Float) {
        super.update(_);

        if (((keyCount != 7 && FlxG.save.data.dfgPhase == 2 && FlxG.keys.anyJustPressed([keyShitLol[keyCount]])) || (FlxG.save.data.dfgPhase == 3 && FlxG.keys.justPressed.BACKSPACE))) {
            keyCount++;

            if (keyCount == 7 && FlxG.save.data.dfgPhase == 2) {
                FlxG.save.data.dfgPhase = 3;
                FlxG.save.flush();

                FlxG.sound.music.destroy();
                FlxG.sound.music = null;
                FlxG.sound.play(Paths.sound("code3"));
                
                var code3 = new FlxSprite().loadGraphic(Paths.image("code3"));
                code3.scale.set(5, 5);
                code3.updateHitbox();
                code3.screenCenter();
                add(code3);

                keyCount = 0;
                softlocked = true;
            } else if (keyCount == 25) {
                FlxG.switchState(MainMenuState.new);
            }
        }

        if (softlocked) {
            return;
        }

        for (i in 0...2) {
            mouseData[i] = FlxMath.lerp(mouseData[i], ((i == 0 ? FlxG.mouse.x - 640 : FlxG.mouse.y - 360)) / 16, CoolUtil.timeToRealTime(0.15));
        }
        
        paint.angle = Math.sin(Timer.stamp() / 2) * 3;
        paint.x = -160 + (mouseData[0] / 2);
        paint.y = -90  + (mouseData[1] / 2);

        funny.x = ((Timer.stamp() * 128) % 64) + mouseData[0];
        funny.y = (Math.sin(Timer.stamp()) * 64) + mouseData[1];

        if (FlxG.keys.justPressed.SPACE) {
            trace(Timer.stamp());
        }

        for (i in 0...20) {
            press[i].updateHitbox();
            press[i].screenCenter();
            press[i].x += mouseData[0];
            press[i].y = (600 + (Math.sin(Timer.stamp() - (0.06 * i)) * 32)) + mouseData[1];

            if (goingBack) {
                FlxSpriteUtil.setBrightness(press[i], Math.sin(Timer.stamp() * 16) / 4);
            }
        }

        var d:Int = 0;
        for (text in textBS) {
            text.x = (-200 * (1 - ((d % 2) * 2))) + mouseData[0];
            text.y = ((Math.sin(Timer.stamp() - (0.2 * d)) * 16) + (110 * d) + 60) + mouseData[1];
            d++;
        }

        for (rotation in listsOfSPRTHR) {
            rotation.x += mouseData[0] / 16;
            rotation.y += mouseData[1] / 16;

            if (rotation.y >= 720) {
                FlxTween.cancelTweensOf(rotation);
                rotation.destroy();
                listsOfSPRTHR.remove(rotation);
            }
        }

        var done:Bool = false;
        while (Timer.stamp() - bpmShit[2] >= (60 / bpmShit[0]) * bpmShit[1] && canPress) {
            bpmShit[1]++;

            for (text in textBS) {
                text.scale.x = 1.15;
                text.angle   = FlxG.random.float(-5, 5);
                FlxTween.tween(text, {"scale.x": 1, angle: 0}, 0.5, {ease: FlxEase.sineOut});
            }

            var i:Int = 0;
            for (text in press) {
                text.scale.x = 1.15;
                FlxTween.tween(text, {"scale.x": 1}, 0.5, {ease: FlxEase.sineOut});

                i++;
            }

            if (!done) {
                final copy:String = curSpawned;
                while (curSpawned == copy || curSpawned == "peter") {
                    if (peterEGG) {
                        curSpawned = "peter";
                        break;
                    }

                    curSpawned = listsOfTHR[FlxG.random.int(0, listsOfTHR.length - 1)].split(".png")[0];
                }

                final l:Int = listsOfSPRTHR.length;
                listsOfSPRTHR.push(new FlxSprite().loadGraphic(Paths.image('throwables/$curSpawned')));
                listsOfSPRTHR[l].scale.set(0.8, 0.8);
                listsOfSPRTHR[l].updateHitbox();
                listsOfSPRTHR[l].screenCenter();
                listsOfSPRTHR[l].x += FlxG.random.float(-480, 480);
                listsOfSPRTHR[l].y = 719;
                listsOfSPRTHR[l].acceleration.y = 700;
                listsOfSPRTHR[l].velocity.x = FlxG.random.float(-180, 180);
                listsOfSPRTHR[l].velocity.y = FlxG.random.float(-380, -520) - listsOfSPRTHR[l].height;
                listsOfSPRTHR[l].alpha = 0.75;
                FlxTween.tween(listsOfSPRTHR[l], {angle: FlxG.random.float(-100, 100)}, 4);
                insert(members.indexOf(funny) + 1, listsOfSPRTHR[l]);

                done = true;
            }
		}

        if (canPress && !goingBack) {
            if (FlxG.keys.justPressed.ENTER) {
                goingBack = true;

                FlxG.sound.play(Paths.sound("confirmMenu"));

                FlxG.camera.flash();

                var blackNess:FlxSprite = new FlxSprite().makeGraphic(1920, 1080, 0xFF000000);
                blackNess.alpha = 0;
                FlxTween.tween(blackNess, {alpha: 1}, 2, {ease: FlxEase.sineIn, onComplete: e -> {
                    FlxG.switchState(MainMenuState.new);
                }});
                add(blackNess);

                FlxTransitionableState.skipNextTransIn  = false;
			    FlxTransitionableState.skipNextTransOut = false;
            } else if (FlxG.keys.justPressed.P && !peterEGG) {
                peterEGG = true;

                var pete:FlxGraphic = Paths.image('throwables/peter');

                for (spr in listsOfSPRTHR) {
                    spr.loadGraphic(pete);
                }

                var woop:Int = 0;
                final shit:Array<String> = ["HOLY", "SHIT", "PETER", "GRIFFIN"];
                for (txt in textBS) {
                    txt.text = shit[woop];
                    woop++;
                }

                for (p in press) {
                    p.text = "Peter Griffin!";
                }

                FlxG.sound.play(Paths.sound("vineboom"));

                final songPos:Float = FlxG.sound.music.time;
                FlxG.sound.music.destroy();
                FlxG.sound.playMusic(Paths.music("mus_menu-peter"));
                FlxG.sound.music.time = songPos;

                FlxG.camera.flash(FlxColor.WHITE, 2);

                MusicBeatState.windowNamePrefix = "Friday Night Funkin': Peter Engine | Peter's Revamped Spamming The Horse Until i eat it.";
                Application.current.window.title = "Peter Griffin";
                Application.current.window.setIcon(Image.fromFile("assets/images/throwables/peter.png"));

                CoolUtil.GJ_UnlockAchievement(275876);
            }
        }
    }
}