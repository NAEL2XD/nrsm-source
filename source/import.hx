#if !macro
import Paths;

#if sys
import sys.*;
import sys.io.*;
#end

#if LUA_ALLOWED
import llua.*;
import llua.Lua;
#end

#if flxanimate
import flxanimate.*;
import flxanimate.PsychFlxAnimate as FlxAnimate;
#end

//so that it doesn't bring up a "Type not found: Countdown"
import BaseStage.Countdown;

//Flixel
import flixel.input.keyboard.FlxKey;
import flixel.sound.FlxSound;
import flixel.FlxSprite;
import flixel.FlxCamera;
import flixel.FlxG;
import flixel.math.FlxMath;
import flixel.math.FlxPoint;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.group.FlxSpriteGroup;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.util.FlxDestroyUtil;
import flixel.util.FlxSpriteUtil;
import flixel.util.FlxGradient;
import flixel.addons.transition.FlxTransitionableState;
import flixel.group.FlxGroup;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.addons.effects.FlxTrail;
import flixel.FlxBasic;
import flixel.FlxSubState;
import flixel.util.FlxSort;
import flixel.math.FlxRect;
import flixel.util.FlxSave;
import flixel.FlxObject;
import flixel.FlxState;
import flixel.system.FlxAssets.FlxShader;
import flixel.ui.FlxBar;
import flixel.util.FlxStringUtil;
import flixel.addons.display.FlxPieDial;
import flixel.addons.text.FlxTypeText;
import flixel.input.FlxKeyManager;
import flixel.graphics.FlxGraphic;
import flixel.addons.api.FlxGameJolt;

// Lime
import lime.app.Application;
import lime.system.System;

// Haxe
import haxe.Timer;
import haxe.Json;
import haxe.ds.Vector as HaxeVector; //apparently denpa uses vectors, which is required for camera panning i guess
import haxe.io.Path;

// Other
import Section.SwagSection;
import Song.SwagSong;
import shaders.Shaders;
import animateatlas.AtlasFrameMaker;
import objects.Alert;
import sys.thread.Thread;
import Language;

using StringTools;
#end