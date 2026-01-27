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
		
		var ok1:FlxSprite = new FlxSprite(0, 80).makeGraphic(FlxG.width, 20, FlxColor.ORANGE);
		var bad1:FlxSprite = new FlxSprite(0, 100).makeGraphic(FlxG.width, 20, FlxColor.RED);

		var ok2:FlxSprite = new FlxSprite(0, 40).makeGraphic(FlxG.width, 20, FlxColor.ORANGE);
		var bad2:FlxSprite = new FlxSprite(0, 20).makeGraphic(FlxG.width, 20, FlxColor.RED);

		for (rating in [bad2, ok2, good, ok1, bad1])
			add(rating);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
