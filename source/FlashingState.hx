package;

import Paths;

class FlashingState extends MusicBeatState {
	public static var newsLineCount:Int = 0;
	public static var lnCount:Int = -1;
	var stop:Bool = false;

	var warnText:FlxText;
	override function create() {
		Paths.clearStoredMemory();
		Paths.clearUnusedMemory();

		MusicBeatState.windowNameSuffix = " - Flashing Lights Warning Screen";

		super.create();

		var bg:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.GREEN);
		add(bg);

		var sexy:Array<Dynamic> = [];
		for (i in 0...64) {
			sexy.push(new FlxSprite().loadGraphic(Paths.image('3')));
			sexy[i].x = randomPos();
			sexy[i].y = randomPos();

			add(sexy[i]);

			new FlxTimer().start(1, function(e) {
				if (stop) {
					return;
				}

				FlxTween.tween(sexy[i], {x: randomPos(), y: randomPos(), angle: randomPos()}, 1);
			}, 0);
		}

		warnText = new FlxText(0, 0, FlxG.width,"this will not do anything, press whatever lma",32);
		warnText.setFormat("VCR OSD Mono", 32, FlxColor.WHITE, CENTER);
		warnText.screenCenter(Y);
		add(warnText);

		FlxG.sound.play(Paths.sound('lol'));
	}

	override function update(elapsed:Float) {
		if (FlxG.keys.justPressed.ANY) {
			FlxG.sound.destroy();
			stop = true;
			openSubState(new WarnState());
		}

		super.update(elapsed);
	}

	function randomPos() return FlxG.random.float(-1280, 1280);
}

class WarnState extends MusicBeatSubstate {
	public function new() {
		super();
	}

	var message:String = "
Hello user, and thank you for downloading\n
NAEL'S REVAMPED SPAMMING MOD.\n
\n
Note that this mod contains Spammy Songs,\n
Flashing Lights and Performance Drops,\n
If you would like to change them, do so in settings!\n
\n
Press ANY KEY to continue.\n
	";

	var allowPressThing:Bool = false;
	var counter:Int = 0;

	override function create() {
		FlxG.sound.playMusic(Paths.music("warning"), 0);
		FlxG.sound.music.fadeIn(4);

		var FUCK2:FlxSprite = new FlxSprite().makeGraphic(1920, 1080, FlxColor.BLACK);
		FUCK2.alpha = .66;
		add(FUCK2);

		var warning:FlxSprite = new FlxSprite().loadGraphic(Paths.image("warn"));
		warning.frames = Paths.getSparrowAtlas("warn");
		warning.animation.addByPrefix("warn", "warn", 8);
		warning.screenCenter(X);
		warning.y = 60;
		warning.scale.set(0, 0);
		warning.animation.play("warn");
		FlxTween.tween(warning, {"scale.x": 3, "scale.y": 3}, 3, {ease: FlxEase.sineInOut});
		add(warning);

		for (i in 0...message.length) {
			new FlxTimer().start(0.02 * i, e -> {
				var s:String = message.charAt(counter);
				counter++;
				
				FlashingState.lnCount++;
				if (s == "\n") {
					FlashingState.newsLineCount++;
					FlashingState.lnCount = -1;
					return;
				} else if (s == " ") {
					return;
				}

				var t:FlxText = new FlxText(20 + (24 * FlashingState.lnCount), 124 + (24 * FlashingState.newsLineCount), 1280, s).setFormat(Paths.font("vcr.ttf"), 44, 0xFFFFFFFF, LEFT);
				t.scale.set(FlxG.random.float(-16, 16), FlxG.random.float(-16, 16));
				t.color = FlxG.random.color();
				t.alpha = 0;
				FlxTween.tween(t, {"scale.x": 1, "scale.y": 1, alpha: 1, color: 0xFFFFFFFF}, 2, {ease: FlxEase.backOut});
				add(t);

				if (counter == message.length) {
					allowPressThing = true;
				}
			});
		}
	}

	override function update(elapsed:Float) {
		if(allowPressThing) {
			if (FlxG.keys.justPressed.ANY) {
				var FUCK:FlxSprite = new FlxSprite().makeGraphic(1920, 1080, FlxColor.BLACK);
				FUCK.alpha = 0;
				add(FUCK);
				ClientPrefs.flashing = false;
				ClientPrefs.saveSettings();
				FlxTween.tween(FUCK, {alpha: 1}, 0.66, {
					onComplete: function(e) {
						FlxG.sound.music.destroy();
						FlxG.sound.music = null;
						FlxG.switchState(GamejoltState.new);
					}, onUpdate: e -> {
						FlxG.sound.music.pitch += 0.01;
					}
				});
				
				allowPressThing = false;
				
				FlxG.save.data.playCoin = 0;
			}
		}

		super.update(elapsed);
	}
}