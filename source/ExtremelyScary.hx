package;

import flixel.util.typeLimit.NextState;

class ExtremelyScary extends MusicBeatState {
    var oldMousePos:Array<Int> = [-1, -1];
    var t:FlxTimer = new FlxTimer();

    override function create() {
        new FlxTimer().start(0.1, e -> {
            var fileName:String = Paths.video("scary");
            var Next:NextState = FlxG.save.data.ciccidioMode ? CiccidioMenu.new : TitleState.new;
            
		    if (FileSystem.exists(fileName)) {
                var vidSprite:VideoSprite = new VideoSprite(fileName, false, false, false);
            
		    	vidSprite.finishCallback = function() {
                    t.cancel();

                    FlxTransitionableState.skipNextTransIn  = true;
			        FlxTransitionableState.skipNextTransOut = true;

                    var img:FlxSprite = new FlxSprite().loadGraphic(Paths.image("tweenzers"));
                    add(img);

                    var spr:FlxSprite = new FlxSprite().makeGraphic(1280, 720, 0xFFf3f3f3);
                    spr.alpha = 0;
                    FlxTween.tween(spr, {alpha: 1}, 1.5, {onComplete: e -> {
                        FlxG.switchState(Next);
                    }});
                    add(spr);
		    	};
		    	vidSprite.videoSprite.play();
		    	add(vidSprite);

                var smart:FlxText = new FlxText(0, 0, 1280, "DO ANYTHING TO OPEN URL").setFormat(Paths.font("vcr.ttf"), 80, 0xFF000000, CENTER);
                add(smart);

                t.start(0.1, e -> {
                    if (oldMousePos[0] != -1 && (FlxG.keys.justPressed.ANY || oldMousePos[0] != FlxG.mouse.x || oldMousePos[1] != FlxG.mouse.y)) {
                        oldMousePos = [FlxG.mouse.x, FlxG.mouse.y];
                        CoolUtil.browserLoad("https://youtu.be/3KNddYrZ1x0?t=28");
                    } else if (oldMousePos[0] == -1) {
                        oldMousePos = [FlxG.mouse.x, FlxG.mouse.y];
                    }
                }, 0);
		    } else {
                CoolUtil.coolError("why'd you delete video", "you dumb. don't do it again");
                FlxG.switchState(Next);
            }
        });

        MusicBeatState.windowNameSuffix = " - Mega scary video";
        super.create();
    }

    override function update(_:Float) {
        super.update(_);
    }
}