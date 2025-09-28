package;

import titlebar.Titlebar;

class InitState extends FlxState {
    override function create():Void {
        super.create();

        // -- FLIXEL STUFF -- //

        FlxG.game.focusLostFramerate = 60;
		FlxG.sound.muteKeys = TitleState.muteKeys;
		FlxG.sound.volumeDownKeys = TitleState.volumeDownKeys;
		FlxG.sound.volumeUpKeys = TitleState.volumeUpKeys;
		FlxG.keys.preventDefaultKeys = [TAB];

        FlxTransitionableState.skipNextTransIn = true;

        // -- SETTINGS -- //

		FlxG.save.bind('funkin', CoolUtil.getSavePath());

		#if (flixel >= "5.0.0")
		trace('save status: ${FlxG.save.status}');
		#end

		FlxG.fixedTimestep = false;

		PlayerSettings.init();

        // ClientPrefs.loadDefaultKeys();
		ClientPrefs.loadPrefs();

        Paths.clearStoredMemory();
		Paths.clearUnusedMemory();

		FlxTransitionableState.skipNextTransIn  = true;
		FlxTransitionableState.skipNextTransOut = true;

		#if windows
		Titlebar.setTitlebarColor(120, 0, 40);
		Titlebar.setTitleFontColor(200, 200, 200);
		Titlebar.setButtonFontColor(255, 255, 255);
		Titlebar.setTitleFont('nintendo_NTLG-DB_002', 'assets/fonts/window.ttf', 16);
		Titlebar.centerTitle = true;
		Titlebar.initialize();
		#end
		
        if(FlxG.save.data.flashing == null) {
			FlxG.save.data.shopping = {};
			FlxG.save.data.shopping.videoSkip = false;
			FlxG.save.data.totalHits = 0;
			FlxG.save.data.wastedTime = 0;
			FlxG.save.data.songPlays = 0;
			FlxG.switchState(FlashingState.new);
			return;
		}

		#if DEV_MODE
		FlxG.save.data.shopping.accessCE = false;
		FlxG.save.data.ciccidioMode = true;
		#end

		FlxTransitionableState.skipNextTransIn = true;
		FlxTransitionableState.skipNextTransOut = true;

        FlxG.switchState(#if DEV_MODE options.OptionsState.new #else GamejoltState.new #end);
    }
}