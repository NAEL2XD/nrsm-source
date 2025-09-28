package;

import sys.thread.Thread;
import haxe.Http;
import flixel.addons.ui.FlxInputText;

class GamejoltState extends MusicBeatState {
    // GJ State
    var username:FlxInputText = new FlxInputText(480, 320, 320, "", 24);
    var token:FlxInputText = new FlxInputText(480, 400, 320, "", 24);
    var hint = new FlxText(480, 296, 320, 'Your GameJolt Username\n\n\n\nYour GameJolt Token', 16);
    var infos = new FlxText(0, 450, 360, "Wanna get sum trophies? Log in to gamejolt, play and earn trophies when you progress through the mod!").setFormat(Paths.font("vcr.ttf"), 25, 0xFFFFFFFF, CENTER);
    var loggedIn = new FlxText(0, 50, 1280, "LOGGED IN").setFormat(Paths.font("vcr.ttf"), 64, FlxColor.LIME, CENTER, OUTLINE);
    var gamejolt = new FlxSprite().loadGraphic(Paths.image("gamejolt"));

    // Stats State
    var statsText = new FlxText(0, 40, 1280, "STATS").setFormat(Paths.font("vcr.ttf"), 108, 0xFFFFFFFF, CENTER);
    var lineBecauseYes = new FlxSprite().makeGraphic(360, 6, 0xFFFFFFFF);
    var arrayStats = [];
    
    var bitch:Array<Array<FlxSprite>> = [];
    var bitchText:Array<FlxText> = [];
    
    var blueBetter = new FlxBackdrop(FlxGridOverlay.createGrid(40, 40, 80, 80, true, 0xff000b6d, 0x0));
    var gradSprite:FlxSprite = FlxGradient.createGradientFlxSprite(1280, 720, [0, 0xff0070b1], ClientPrefs.lowQuality ? 16 : 1);

    var camStuff = new FlxCamera();

    var cantDoShit = true;
    var inDaGJPage = false;
    var brokilledtheirsave = false;
    var bopInSettings = false;
    var bpmShit:Array<Float> = [120, 1, 0];

    override function create() {
        super.create();
        FlxG.autoPause = false;

        FlxG.cameras.reset(camStuff);
        FlxG.cameras.setDefaultDrawTarget(camStuff, true);

        if (FlxG.save.data.gjUser == null) {
            FlxG.save.data.gjUser = "";
            FlxG.save.data.gjPass = "";
        }

        var blue:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000F53);
        blue.alpha = 0;
        FlxTween.tween(blue, {alpha: 1}, 0.5);
        add(blue);

        blueBetter.alpha = 0.8;
        add(blueBetter);

        add(gradSprite);

        var lol = new FlxSprite().makeGraphic(420, 590, 0xFF7C9FD3);
        lol.screenCenter();
        lol.y = 1280;
        FlxTween.tween(lol, {y: 10}, 1, {ease: FlxEase.sineOut});
        add(lol);

        lol = new FlxSprite().makeGraphic(400, 570, 0xFF2D394D);
        lol.screenCenter();
        lol.y = 1290;
        FlxTween.tween(lol, {y: 20}, 1, {ease: FlxEase.sineOut});
        add(lol);

        hint.alpha = 0.5;

        username.text = "";
        token.text = "";

        infos.screenCenter(X);

        add(username);
        add(token);
        add(hint);
        add(infos);

        loggedIn.visible = false;
        loggedIn.borderSize = 2;
        loggedIn.borderColor = 0xFF000000;
        add(loggedIn);

        gamejolt.scale.set(0.5, 0.5);
        gamejolt.updateHitbox();
        gamejolt.screenCenter();
        gamejolt.y = 1400;
        FlxTween.tween(gamejolt, {y: 130}, 1, {ease: FlxEase.sineOut, onComplete: e -> {
            cantDoShit = false;
        }});
        add(gamejolt);

        statsText.y = 1310;
        FlxTween.tween(statsText, {y: 40}, 1, {ease: FlxEase.sineOut});
        statsText.borderSize = 2;
        statsText.borderColor = 0xFF000000;
        add(statsText);

        lineBecauseYes.alpha = 0.8;
        lineBecauseYes.screenCenter(X);
        lineBecauseYes.y = 1400;
        FlxTween.tween(lineBecauseYes, {y: 160}, 1, {ease: FlxEase.sineOut});
        add(lineBecauseYes);

        var i = 0;
        for (spliced in ["coin,playCoin", "clock,wastedTime", "hits,totalHits", "song,songPlays"]) {
            var real:Array<String> = spliced.split(",");

            var l = (i*2);
            arrayStats.push(new FlxSprite().loadGraphic(Paths.image(real[0])));
            arrayStats[l].scale.set(2, 2);
            arrayStats[l].antialiasing = false;
            arrayStats[l].x = 470;
            arrayStats[l].y = 1470 + (i * 68);
            FlxTween.tween(arrayStats[l], {y: 300 + (i * 68)}, 1, {ease: FlxEase.sineOut});
            add(arrayStats[l]);

            l = (i*2)+1;
            arrayStats.push(new FlxText(0, 0, 1280, Reflect.getProperty(FlxG.save.data, real[1])).setFormat(Paths.font("vcr.ttf"), 40));
            if (real[1] == "wastedTime") {
                (cast arrayStats[l] : FlxText).text = CoolUtil.formatTime(FlxG.save.data.wastedTime * 1000);
            }
            arrayStats[l].x = 520;
            arrayStats[l].y = 1464 + (i * 68);
            FlxTween.tween(arrayStats[l], {y: 295 + (i * 68)}, 1, {ease: FlxEase.sineOut});
            add(arrayStats[l]);

            i++;
        }

        generateThings(["Settings", "Play"], true);

        Paths.music("mus_fileselect-edit");
        FlxG.sound.playMusic(Paths.music("mus_fileselect"));
        bpmShit[2] = Timer.stamp();

        var http = new Http("https://raw.githubusercontent.com/NAEL2XD/nrsm/refs/heads/main/version");
        http.onData = e -> {
            e = e.replace("\n", "");

            if (Main.version != e) {
                Alert.alert("CURRENTLY RUNNING ON A OUTDATED VERSION!", 'New Version is v${e}, You are currently running v${Main.version}!\n\nDownload the update by clicking here!', () -> {
                    CoolUtil.browserLoad("https://gamejolt.com/games/nrsm/983614");
                });
            }
        };
        http.request();

        statsVisibility(true);
        gjVisibility(false);

        Thread.create(() -> {
            Sys.sleep(1);
            tryLogIn(FlxG.save.data.gjUser, FlxG.save.data.gjPass, true);
        });

        MusicBeatState.windowNameSuffix = " - The so amazing gamejolt logger";
    }

    override function update(elapsed:Float) {
        super.update(elapsed);

        blueBetter.x = (CoolUtil.timeToRealTime(2) + blueBetter.x) % 80;
        blueBetter.y = Math.sin(Timer.stamp()) * 64;

        gradSprite.y = 180 + (Math.sin(Timer.stamp()) * 90);

        for (member in members) {
            var caster = (cast member : FlxSprite);
            caster.camera = camStuff;

            var bopped:Bool = false;
            while (Timer.stamp() - bpmShit[2] > (60 / bpmShit[0]) * bpmShit[1]) {
                bpmShit[1]++;
    
                if (!bopInSettings || bopped) continue;
                camStuff.angle = bpmShit[1] % 2 == 1 ? 2 : -2;
                FlxTween.tween(camStuff, {angle: 0}, 0.4, {ease: FlxEase.sineOut});
                bopped = true;

                for (i in 0...5) {
                    var sprite = FlxGradient.createGradientFlxSprite(14, 720, [FlxG.random.color(0xFF000000, 0xFFFFFFFF), FlxG.random.color(0xFF000000, 0xFFFFFFFF)], ClientPrefs.lowQuality ? 16 : 1, 0);
                    sprite.scale.set(1.5, 1.5);
                    sprite.x = FlxG.random.float(0, 1280);
                    sprite.angle = FlxG.random.float(-20, 20);
                    FlxTween.tween(sprite, {angle: sprite.angle + FlxG.random.float(-5, 5), alpha: 0}, 0.4, {onComplete: e -> {
                        sprite.destroy();
                    }});
                    insert(3, sprite);
                }
            }
        }


        if (cantDoShit) {
            if (brokilledtheirsave) {
                Alert.alert("Save Data Deleted!", "Engine will close in 5 seconds!!");

                var spr = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
                spr.alpha = 0;
                FlxTween.tween(spr, {alpha: 1}, 1.5);
                add(spr);

                FlxTween.tween(FlxG.sound.music, {volume: 0}, 1.5);

                brokilledtheirsave = false;

                new FlxTimer().start(5, e -> {
                    Sys.exit(0);
                });
            }

            return;
        }

        var i = 0;
        for (text in bitch) {
            final hovered = FlxG.mouse.overlaps(text[0]);
            FlxSpriteUtil.setBrightness(bitch[i][1], hovered ? 0.33 : 0);

            if (hovered && FlxG.mouse.justPressed) {
                FlxG.sound.play(Paths.sound("click"));

                switch(bitchText[i].text) {
                    case "Play":
                        cantDoShit = true;
                        FlxG.sound.play(Paths.sound("cancelMenu"));

                        var byeSprite = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
                        byeSprite.alpha = 0;
                        FlxTween.tween(byeSprite, {alpha: 1}, 1.5, {onComplete: e -> {
                            FlxG.sound.music.stop();
                            FlxG.sound.music.destroy();
                            FlxG.switchState(ExtremelyScary.new);
                        }});
                        FlxTween.tween(FlxG.sound.music, {volume: 0}, 1.5);
                        add(byeSprite);

                    case "Settings":
                        final time = FlxG.sound.music.time;
                        FlxG.sound.music.stop();
                        FlxG.sound.music.destroy();
                        FlxG.sound.playMusic(Paths.music("mus_fileselect-edit"));
                        FlxG.sound.music.time = time;

                        generateThings(["GJ Login", "Delete Save", "Back"]);
                        bopInSettings = true;

                    case "Delete Save":
                        openSubState(new PromptState("You really sure?", "Are you sure you want to delete your save data!?", [{
                            optionName: "No, go back.",
                            clickCallback: () -> {}
                        }, {
                            optionName: "Yes, delete.",
                            clickCallback: () -> {
                                FlxG.save.erase();
                                cantDoShit = true;
                                brokilledtheirsave = true;
                            }
                        }]));

                    case "GJ Login":
                        gjVisibility(true);
                        statsVisibility(false);
                        generateThings(["Login", "Back"]);

                    case "Login":
                        // Prevent logging you in
                        if (token.text.substr(0, 4) != "****" && token.text.length > 3) {
                            tryLogIn(username.text, token.text);
                        }

                    case "Back":
                        if (!inDaGJPage) {
                            final time = FlxG.sound.music.time;
                            FlxG.sound.music.stop();
                            FlxG.sound.music.destroy();
                            FlxG.sound.playMusic(Paths.music("mus_fileselect"));
                            FlxG.sound.music.time = time;

                            generateThings(["Settings", "Play"]);
                            bopInSettings = false;
                            return;
                        }
                        
                        gjVisibility(false);
                        statsVisibility(true);
                        generateThings(["GJ Login", "Delete Save", "Back"]);
                }

                break;
            }

            i++;
        }
    }

    function gjVisibility(flag:Bool) {
        if (!flag) {
            username.hasFocus = false;
            token.hasFocus = false;
            loggedIn.visible = false;
        } else {
            loggedIn.visible = FlxGameJolt.username != "No user";
        }
        hint.visible = flag;
        gamejolt.visible = flag;
        username.y = !flag ? 2000 : 320;
        token.y    = !flag ? 2000 : 400;
        infos.visible = flag;
        
        inDaGJPage = flag;
    }

    function statsVisibility(flag:Bool) {
        statsText.visible = flag;
        for (e in arrayStats) {
            (cast e : FlxSprite).visible = flag;
        }
        lineBecauseYes.visible = flag;
    }

    function generateThings(stuff:Array<String>, ?appear:Bool = false) {
        for (lol in bitch) {
            for (s in lol) {
                s.destroy();
            }
        }
        
        for (lol in bitchText) {
            lol.destroy();
        }

        bitch = [];
        bitchText = [];

        var i:Int = 0;
        for (text in stuff) {
            bitch.push([]);

            var x:Float = 640 - (160 * stuff.length) + (320 * i);
            bitch[i].push(new FlxSprite(x, 620).makeGraphic(300, 80, 0xff636363));
            bitch[i][0].alpha = 0.5;
            add(bitch[i][0]);

            bitch[i].push(new FlxSprite(x + 4, 624).makeGraphic(292, 72, 0xff000000));
            bitch[i][0].alpha = 0.5;
            add(bitch[i][1]);

            bitchText.push(new FlxText(-(160 * (stuff.length - 1)) + (320 * i) - 12, 640, 1280, text).setFormat(Paths.font("vcr.ttf"), 40, 0xFFFFFFFF, CENTER));
            add(bitchText[i]);

            i++;
        }

        if (appear) {
            for (lol in bitch) {
                for (s in lol) {
                    s.y += 250;
                    FlxTween.tween(s, {y: s.y - 250}, 1, {ease: FlxEase.sineIn});
                }
            }

            for (lol in bitchText) {
                lol.y += 250;
                FlxTween.tween(lol, {y: lol.y - 250}, 1, {ease: FlxEase.sineIn});
            }
        }
    }

    function tryLogIn(userText:String, tokenText:String, ?isAuto:Bool = false) {
        FlxGameJolt.authUser(userText, tokenText, auth -> {
            if (auth) {
                if (!isAuto) {
                    FlxG.save.data.gjUser = username.text;
                    FlxG.save.data.gjPass = token.text;
                    FlxG.save.flush();
                }

                function rep(str:String, times:Int) {
                    final old = str;
                    for (i in 0...times) {
                        str += old;
                    }
                    return str;
                }

                if (FlxG.save.data.wastedTime + Timer.stamp() > 3600) {
		        	CoolUtil.GJ_UnlockAchievement(275567);
		        }
            
		        if (FlxG.save.data.wastedTime + Timer.stamp() > 10800) {
		        	CoolUtil.GJ_UnlockAchievement(275568);
		        }

                FlxG.sound.play(Paths.sound("desktop-login"));
            
                username.text = FlxG.save.data.gjUser;
                token.text = rep("*", isAuto ? FlxG.save.data.gjPass.length : token.text.length);
                Alert.alert('Welcome, ${FlxGameJolt.username}!');
                CoolUtil.GJ_UnlockAchievement(275552);
                return;
            }

            if (FlxG.save.data.gjUser == "" && isAuto) {
                Alert.alert('Welcome, New User!', 'If you wanna get trophies/achievements, go to Settings > GJ Login, then input your credentials!');
            } else {
                Alert.alert('Failed to log in!', 'Likely you set the cretendials wrong or the server isn\' working at this moment, type the correct one or wait a bit and try again!');
            }
        });
    }
}

class PromptState extends MusicBeatSubstate {
    var titleName = "";
    var descName = "";
    var options:Array<Option> = [];
    var spriteBox:Array<Array<FlxSprite>> = [];
    var gtfo = true;

    public function new(title:String, desc:String, optionsArray:Array<Option>) {
        super();

        titleName = title;
        descName = desc;
        options = optionsArray;
    }

    override function create() {
        super.create();

        var blackBG = new FlxSprite().makeGraphic(1280, 720, 0xFF000000);
        blackBG.alpha = 0;
        FlxTween.tween(blackBG, {alpha: 0.5}, 1);
        add(blackBG);

        for (i in 0...2) {
            var hrrr = new FlxSprite().makeGraphic(600 - (i * 16), 320 - (i * 16), i == 0 ? 0xFF3A3A3A : 0xFF1B1B1B);
            hrrr.screenCenter();
            hrrr.alpha = 0;
            FlxTween.tween(hrrr, {alpha: 0.6}, 0.5);
            add(hrrr);
        }

        for (i in 0...2) {
            var text = new FlxText(0, 0, 520, i == 0 ? titleName : descName).setFormat(Paths.font("vcr.ttf"), i == 0 ? 24 : 34, 0xFFFFFFFF, i == 0 ? LEFT : CENTER, OUTLINE, 0xFF000000);
            text.borderSize = 2-i;
            text.alpha = 0;
            text.x = 360 - (i * 360);
            text.y = 220;
            if (i == 1) {
                text.screenCenter();
                text.y -= 20;
            }
            FlxTween.tween(text, {alpha: 1}, 0.5);
            add(text);
        }

        for (i in 0...options.length) {
            spriteBox.push([]);

            final x = 640 - (134 * options.length) + (i * 268);
            for (j in 0...2) {
                spriteBox[i].push(new FlxSprite(x + (j * 6), 420 + (j * 6)).makeGraphic(252 - (j * 12), 80 - (j * 12), 0xFF696969));
                spriteBox[i][j].alpha = 0;
                FlxTween.tween(spriteBox[i][j], {alpha: 0.6}, 0.5);
                add(spriteBox[i][j]);
            }

            var text = new FlxText(-(134 * (options.length - 1)) + (268 * i) - 4, 444, 1280, options[i].optionName).setFormat(Paths.font("vcr.ttf"), 30, 0xFFFFFFFF, CENTER);
            text.alpha = 0;
            FlxTween.tween(text, {alpha: 1}, 0.5);
            add(text);
        }

        new FlxTimer().start(0.5, e -> {
            gtfo = false;
        });

        FlxG.sound.play(Paths.sound("dialog-question"));
    }

    override function update(elapsed:Float) {
        super.update(elapsed);

        if (gtfo) {
            return;
        }

        var i:Int = 0;
        for (spr in spriteBox) {
            final h = FlxG.mouse.overlaps(spr[1]);
            FlxSpriteUtil.setBrightness(spr[1], h ? 0.5 : 0);
            if (h && FlxG.mouse.justPressed) {
                options[i].clickCallback();
                gtfo = true;

                i = 0;
                for (member in members) {
                    FlxTween.tween(member, {alpha: 0}, 0.8);
                    FlxTween.tween(member, {y: (cast member : FlxSprite).y + (i == 0 ? 0 : 200)}, 0.8, {ease: FlxEase.sineIn});
                    i++;
                }

                new FlxTimer().start(0.81, e -> {
                    close();
                });

                FlxG.sound.play(Paths.sound("click"));
                break;
            }
            
            i++;
        }
    }
}

typedef Option = {
    optionName:String,
    clickCallback:Void->Void
}