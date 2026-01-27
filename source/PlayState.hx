package;

import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	override public function create()
	{
		super.create();

		var good:FlxSprite = new FlxSprite(0, 60).makeGraphic(FlxG.width, 20, FlxColor.LIME);
		good.screenCenter();

		var ok1:FlxSprite = new FlxSprite(good.x, good.y + good.height).makeGraphic(Std.int(good.width), Std.int(good.height), FlxColor.ORANGE);
		var bad1:FlxSprite = new FlxSprite(good.x, ok1.y + ok1.height).makeGraphic(Std.int(good.width), Std.int(good.height), FlxColor.RED);

		var ok2:FlxSprite = new FlxSprite(good.x, good.y - good.height).makeGraphic(Std.int(good.width), Std.int(good.height), FlxColor.ORANGE);
		var bad2:FlxSprite = new FlxSprite(good.x, ok2.y - ok2.height).makeGraphic(Std.int(good.width), Std.int(good.height), FlxColor.RED);

		for (rating in [bad2, ok2, good, ok1, bad1])
			add(rating);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
