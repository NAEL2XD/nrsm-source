package;

import GamejoltState.PromptState;

class ShoppingState extends MusicBeatState {
    var unlockables:Array<Array<Dynamic>> = [
        ["Menu Details",        150,  "menuDetails"],
        ["Unlock Cease",        1000, "ceaseUnlock"],
        ["Access Chart Editor", 5000, "accessCE"],
        ["Bypass 120+ FPS",     480,  "bypass120"],
        ["Skip Scary Video",    50,   "videoSkip"],
        ["Free Achievement",    0,    "lmfao"]
    ];

    var urggg:Array<Array<Dynamic>> = [];

    var grad:FlxSprite = FlxGradient.createGradientFlxSprite(80, 640, [0x00000000, 0xff000000], ClientPrefs.lowQuality ? 16 : 1);
	var pc:FlxSprite = new FlxSprite(12, -60).loadGraphic(Paths.image("PLAYCOIN"));
    var shadey:FlxSprite = new FlxSprite().loadGraphic(Paths.image("anuerysm"));

	var coolCurrency:FlxText = new FlxText(80, -60, 1280, "" + FlxG.save.data.playCoin).setFormat(Paths.font("vcr.ttf"), 40, 0xFF00FF00);
    var buyer:FlxText = new FlxText(0, 0, 1280, 'Hello ${Sys.getEnv("USERNAME")}, what do you wanna buy today?').setFormat(Paths.font("vcr.ttf"), 32, 0xFFFFFFFF, CENTER);

    var yPos:Float = -100;
    var wheelSpeed:Float = 0;
    final dick:Array<Int> = [0, 8, 12, 76, 44];

    var shop:FlxGroup;
    var out:FlxGroup;

    var curCurrency:Int = 0;
    var forceSoftlock:Bool = false;

    var greatCode:Array<FlxKey> = [I, N, E, E, D, A, C, H, I, E, V, E];
    var keyCount:Int = 0;

    override function create() {
        yPos = -100;

        if (FlxG.save.data.doneFunnyThing == null) {
            FlxG.save.data.doneFunnyThing = false;
            FlxG.save.data.dfgPhase = 0;
        }

        curCurrency = FlxG.save.data.playCoin;
        shop = new FlxGroup();
        out  = new FlxGroup();

        add(shop);
        add(out);

        shadey.scale.set(1.1, 1.1);
        shadey.updateHitbox();
        shadey.screenCenter();
        shop.add(shadey);

        grad.angle = 90;
		grad.updateHitbox();
		grad.y = -360;
		FlxTween.tween(grad, {y: -285}, 0.8, {ease: FlxEase.expoOut});
		out.add(grad);

        pc.scale.set(0.5, 0.5);
		pc.updateHitbox();
		FlxTween.tween(pc, {y: 12}, 0.8, {ease: FlxEase.expoOut});
		out.add(pc);

		FlxTween.tween(coolCurrency, {y: 16}, 0.8, {ease: FlxEase.expoOut});
		out.add(coolCurrency);

        out.add(buyer);
        
        for (unlock in unlockables) {
            final i:Int = urggg.length;
            urggg.push([]);

            urggg[i].push(new FlxSprite().makeGraphic(760, 128, 0xFFFFFFFF));
            urggg[i][0].screenCenter();
            shop.add(urggg[i][0]);

            urggg[i].push(new FlxSprite().makeGraphic(744, 112, 0xFF000000));
            urggg[i][1].screenCenter();
            shop.add(urggg[i][1]);

            if (Reflect.getProperty(FlxG.save.data.shopping, unlock[2])) {
                urggg[i].push(new FlxText(0, 100, 1280, "SOLD").setFormat(Paths.font("vcr.ttf"), 92, 0xFFFFFFFF, CENTER));
                urggg[i][2].angle = -12;
                shop.add(urggg[i][2]);
            } else {
                urggg[i].push(new FlxText(0, 70, 1280, unlock[0]).setFormat(Paths.font("vcr.ttf"), 60, 0xFFFFFFFF, CENTER));
                shop.add(urggg[i][2]);

                urggg[i].push(new FlxText(0, 0, 1280, '${unlock[1]}').setFormat(Paths.font("vcr.ttf"), 32, 0xFFFFFFFF, RIGHT));
                urggg[i][3].x = -346;
                shop.add(urggg[i][3]);

                urggg[i].push(new FlxSprite().loadGraphic(Paths.image("PLAYCOIN")));
                urggg[i][4].scale.set(0.4, 0.4);
                urggg[i][4].x = 911;
                shop.add(urggg[i][4]);
            }
        }

        if (FlxG.sound.music != null) {
            FlxG.sound.music.destroy();
            FlxG.sound.music = null;
        }
        FlxG.sound.playMusic(Paths.music("BossaBossa"));

        super.create();
    }

    function updateCurrency() {
        FlxTween.cancelTweensOf(curCurrency);
        FlxTween.num(curCurrency, FlxG.save.data.playCoin, 1.5, {ease: FlxEase.circOut}, function(Value:Float) {
            curCurrency = Std.int(Value);
            coolCurrency.text = '$curCurrency';
        });
    }

    override function update(_:Float) {
        super.update(_);
        if (forceSoftlock) return;

        if (keyCount != 12 && FlxG.keys.anyJustPressed([greatCode[keyCount]]) && FlxG.save.data.doneFunnyThing && FlxG.save.data.dfgPhase == 0) {
            keyCount++;
            if (keyCount == 12) {
                FlxG.save.data.dfgPhase = 1;
                FlxG.save.flush();
            }
        }

        wheelSpeed -= FlxG.mouse.wheel * 10;
        
        shadey.angle = Math.sin(Timer.stamp() * 1.25) * 2;
        buyer.y = -70 + (Math.sin(Timer.stamp()) * 16) - yPos;
        
        final tweenYP:Float = yPos;
        
        if (urggg.length > 4) {
            yPos += wheelSpeed;
            wheelSpeed /= 1.15;

            if (yPos > (urggg.length -5) * 140) {
                yPos = (urggg.length - 5) * 140;
            } else if (yPos < -100) {
                yPos = -100;
            }
        }

        for (i in 0...urggg.length) {
            for (j in 0...urggg[i].length) {
                urggg[i][j].y = (Reflect.getProperty(FlxG.save.data.shopping, unlockables[i][2]) && j == 2 ? 20 : dick[j]) - tweenYP + (i * 140);

                if (j != 0) continue;

                FlxSpriteUtil.setBrightness(urggg[i][1], 0);
                if (FlxG.mouse.overlaps(urggg[i][1])) {
                    FlxSpriteUtil.setBrightness(urggg[i][1], 0.5);

                    if (FlxG.mouse.justPressed && !Reflect.getProperty(FlxG.save.data.shopping, unlockables[i][2])) {
                        if (FlxG.save.data.playCoin >= unlockables[i][1]) {
                            if (unlockables[i][0] == "Free Achievement") {
                                if (FlxG.save.data.dfgPhase == 3) {
                                    CoolUtil.GJ_UnlockAchievement(275783);
                                } else {
                                    FlxG.sound.play(Paths.sound("rizz-sound-effect"));
                                    openSubState(new PromptState("Hmmmm...", "So you really want an achievement huh?", [{
                                        optionName: "Yes! Gimme!",
                                        clickCallback: () -> {
                                            var sprite = new FlxSprite().loadGraphic(Paths.image("code1"));
                                            sprite.scale.set(5, 5);
                                            sprite.updateHitbox();
                                            sprite.screenCenter();
                                            sprite.antialiasing = false;
                                            add(sprite);
    
                                            forceSoftlock = true;
    
                                            FlxG.save.data.doneFunnyThing = true;
                                            FlxG.save.flush();
    
                                            FlxG.sound.music.destroy();
                                            FlxG.sound.music = null;
                                            FlxG.sound.play(Paths.sound("code1"));
                                        }
                                    }, {
                                        optionName: "no die pels",
                                        clickCallback: () -> {}
                                    }]));
    
                                    return;
                                }
                            }

                            Reflect.setProperty(FlxG.save.data.shopping, unlockables[i][2], true);

                            var replace:FlxText = new FlxText(0, 100, 1280, "SOLD").setFormat(Paths.font("vcr.ttf"), 92, 0xFFFFFFFF, CENTER);
                            replace.angle = -12;
                            
                            urggg[i][2].destroy();
                            urggg[i][2] = replace;
                            shop.add(urggg[i][2]);

                            urggg[i][3].destroy();
                            urggg[i][4].destroy();

                            FlxG.save.data.playCoin -= unlockables[i][1];
                            updateCurrency();

                            FlxG.sound.play(Paths.sound("buying"));

                            break;
                        }

                        FlxG.sound.play(Paths.sound("nuh uh"));
                    }
                }
            }
        }

        if (controls.BACK) {
            FlxTween.num(1, 0, 0.5, {onComplete: e -> {
                FlxG.sound.music.destroy();
                FlxG.sound.music = null;
            }}, function(Value:Float) {
                FlxG.sound.music.volume = Value;
            });
            FlxG.switchState(MainMenuState.new);
        }
    }
}