package;

import lime.graphics.Image;

class CiccidioMenu extends MusicBeatState {
    var piss:FlxSprite = new FlxSprite().loadGraphic(Paths.image("piss"));
    var mmmm:Array<FlxText> = [];

    var click:Bool = false;

    var diffs:Array<FlxText> = [];

    var dumb:FlxText = new FlxText(0, 0, 1280, "Warning! this mod has a lot of stuff in it, which contains ciccidio, ciccidio and even more! if you would like to support the ciccidio developer then please do so at https color slash slash support dot ciccidio dot com slash support dash me so please do that now because i'm held in gunpoint and the text needs to be unbelievably long for you to believe so please do it i do not want their ass killing me so yeah that's all for me thanks for reading this bye mmmmwah", 48);

    var iSayBye:Bool = false;

    override function create() {
        super.create();

        FlxG.sound.playMusic(Paths.music("pissidio"));

        add(piss);

        var ho:FlxText = new FlxText(0, 400, 720, "CICIDIO'S AWESOME MOD!!!1!1!1!1").setFormat(Paths.font("vcr.ttf"), 99, 0xFFFF0000, RIGHT, SHADOW, 0xFF000000);
        ho.x = 200;
        FlxTween.tween(ho, {x: 500}, 2);
        new FlxTimer().start(0.01, e -> {
            ho.scale.set(FlxG.random.float(0.8, 1.2), FlxG.random.float(0.8, 1.2));
        }, 0);
        add(ho);

        var ha:FlxSprite = new FlxSprite().loadGraphic(Paths.image("Capture d’écran 2025-07-08 215554"));
        ha.x = -ha.width;
        ha.alpha = 0.4;
        FlxTween.tween(ha, {x: 0}, 6.9);
        new FlxTimer().start(0.01, e -> {
            ha.scale.set(FlxG.random.float(0.8, 1.2), FlxG.random.float(0.8, 1.2));
        }, 0);
        add(ha);

        dumb.alpha = 0.2;
        add(dumb);

        for (i in 0...256) {
            mmmm.push(new FlxText(0, 0, 1280, FlxG.random.bool(5) ? "cicidio was here" : "click me diddy konga").setFormat(Paths.font("vcr.ttf"), 100, FlxG.random.color(0xFF000000, 0xFFFFFFFF), LEFT, SHADOW, 0xFF000000));
            mmmm[i].alpha = 0;
            FlxTween.tween(mmmm[i], {alpha: 0.1}, 3);
            add(mmmm[i]);
        }

        MusicBeatState.windowNamePrefix = MusicBeatState.windowNameSuffix = MusicBeatState.windowNameSuffix2 = "CICIDIO'S AWESOME MOD!!!1!1!1!1";
        DiscordClient.changePresence("CICICIO", "CICICIO");

        Application.current.window.setIcon(Image.fromFile("assets/images/minidio.png"));
    }

    override function update(elapsed:Float) {
        super.update(elapsed);

        piss.scale.x = Math.abs(Math.sin(Timer.stamp() * 1.59) * 8);
        piss.scale.y = Math.abs(Math.sin(Timer.stamp() * 3.14) * 8);
        if (!iSayBye) {
            piss.x = (Math.sin(Timer.stamp() * 2.69) * 960);
            piss.y = (Math.sin(Timer.stamp() * 4.2)  * 640);
        }

        var t:Int = 0;
        for (tx in mmmm) {
            if (!iSayBye) {
                tx.x = (Math.sin(Timer.stamp() - (t / 111)) * 100) + 100;
                tx.y = (Math.sin(Timer.stamp() - (t / 222)) * 180) + 300;
            }
            tx.scale.x = Math.abs(Math.sin((Timer.stamp() * 1.5) - (t / 180)));
            t++;
        }

        if (!click && FlxG.mouse.justPressed) {
            new FlxTimer().start(0.2, e -> {
                FlxG.sound.play(Paths.sound("confirmMenu"));
            }, 0);
            CoolUtil.coolError("choose a difficylt", "ciccidi");

            for (aaa in 0...2) {
                diffs.push(new FlxText(0, 0, 180, aaa == 0 ? "NORMAL" : "NERFED").setFormat(Paths.font("vcr.ttf"), 99, 0xFFFF0000, LEFT, SHADOW, 0xFF000000));
                diffs[aaa].x = FlxG.random.int(0, 500);
                diffs[aaa].y = FlxG.random.int(0, 300) + (300 * aaa);
                add(diffs[aaa]);
            }

            click = true;
        } else if (click) {
            var i:Int = 0;
            for (t in diffs) {
                t.color = FlxG.random.color(0xFF000000, 0xFFFFFFFF);
                if (FlxG.mouse.justPressed && FlxG.mouse.overlaps(t)) {
                    CoolUtil.difficulties = ["Normal", "Nerfed"];
		            CoolUtil.currentDifficulty = CoolUtil.difficultyString();

                    final easeShit:Array<String> = ["backin","backinout","backout","bouncein","bounceinout","bounceout","circin","circinout","circout","cubein","cubeinout","cubeout","elasticin","elasticinout","elasticout","expoin","expoinout","expoout","quadin","quadinout","quadout","quartin","quartinout","quartout","quintin","quintinout","quintout","sinein","sineinout","sineout","smoothstepin","smoothstepinout","smoothstepout","smootherstepin","smootherstepinout","smootherstepout"];

                    final cirDiff:Int = i;
				    final songLowercase:String = Paths.formatToSongPath("existential-threat");
				    final poop:String = Highscore.formatSong(songLowercase, cirDiff);
                    PlayState.SONG = Song.loadFromJson(poop, songLowercase);
					PlayState.storyDifficulty = cirDiff;
                    
                    final target:Int = members.length-1;
                    var i:Int = 0;
                    for (spr in members) {
                        var shit:FlxObject = (cast spr:FlxObject);
                        final curI:Int = i;
                        FlxTween.tween(shit, {x: shit.x + FlxG.random.float(-1280, 1280), y: shit.y + FlxG.random.float(-720, 720), alpha: 0}, 3, {ease: getFlxEaseByString(easeShit[FlxG.random.int(0, easeShit.length-1)]), onComplete: e -> {
                            if (curI == target) {
                                LoadingState.loadAndSwitchState(PlayState.new);
                            }
                        }});
                        i++;
                    }

                    iSayBye = true;
                }

                i++;
            }
        }

        for (i in 0...3) {
            var a:FlxSprite = new FlxSprite().loadGraphic(Paths.image("minidio"));
		    a.x = FlxG.mouse.x - 12;
		    a.y = FlxG.mouse.y - 12;
		    a.acceleration.y = 900;
		    a.velocity.x = FlxG.random.float(-200, 200);
		    a.velocity.y = FlxG.random.float(-300, -480);
		    FlxTween.tween(a, {angle: FlxG.random.float(-60, 60), alpha: 0, "scale.x": 0, "scale.y": 0}, 1, {onComplete: e -> {
		    	a.destroy();
		    }});
		    add(a);
        }
    }

    function getFlxEaseByString(?ease:String = '') {
		switch(ease) {
			case 'backin': return FlxEase.backIn;
			case 'backinout': return FlxEase.backInOut;
			case 'backout': return FlxEase.backOut;
			case 'bouncein': return FlxEase.bounceIn;
			case 'bounceinout': return FlxEase.bounceInOut;
			case 'bounceout': return FlxEase.bounceOut;
			case 'circin': return FlxEase.circIn;
			case 'circinout': return FlxEase.circInOut;
			case 'circout': return FlxEase.circOut;
			case 'cubein': return FlxEase.cubeIn;
			case 'cubeinout': return FlxEase.cubeInOut;
			case 'cubeout': return FlxEase.cubeOut;
			case 'elasticin': return FlxEase.elasticIn;
			case 'elasticinout': return FlxEase.elasticInOut;
			case 'elasticout': return FlxEase.elasticOut;
			case 'expoin': return FlxEase.expoIn;
			case 'expoinout': return FlxEase.expoInOut;
			case 'expoout': return FlxEase.expoOut;
			case 'quadin': return FlxEase.quadIn;
			case 'quadinout': return FlxEase.quadInOut;
			case 'quadout': return FlxEase.quadOut;
			case 'quartin': return FlxEase.quartIn;
			case 'quartinout': return FlxEase.quartInOut;
			case 'quartout': return FlxEase.quartOut;
			case 'quintin': return FlxEase.quintIn;
			case 'quintinout': return FlxEase.quintInOut;
			case 'quintout': return FlxEase.quintOut;
			case 'sinein': return FlxEase.sineIn;
			case 'sineinout': return FlxEase.sineInOut;
			case 'sineout': return FlxEase.sineOut;
			case 'smoothstepin': return FlxEase.smoothStepIn;
			case 'smoothstepinout': return FlxEase.smoothStepInOut;
			case 'smoothstepout': return FlxEase.smoothStepInOut;
			case 'smootherstepin': return FlxEase.smootherStepIn;
			case 'smootherstepinout': return FlxEase.smootherStepInOut;
			case 'smootherstepout': return FlxEase.smootherStepOut;
		}
		return FlxEase.linear;
	}
}