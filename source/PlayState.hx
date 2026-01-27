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

		var good:FlxSprite = new FlxSprite(FlxG.width / 2, 60).makeGraphic(FlxG.width, 20, FlxColor.GREEN);
		
		var ok1:FlxSprite = new FlxSprite(FlxG.width / 2, 80).makeGraphic(FlxG.width, 20, FlxColor.ORANGE);
		var bad1:FlxSprite = new FlxSprite(FlxG.width / 2, 100).makeGraphic(FlxG.width, 20, FlxColor.RED);

		var ok2:FlxSprite = new FlxSprite(FlxG.width / 2, 40).makeGraphic(FlxG.width, 20, FlxColor.ORANGE);
		var bad2:FlxSprite = new FlxSprite(FlxG.width / 2, 20).makeGraphic(FlxG.width, 20, FlxColor.RED);

		for (rating in [bad2, ok2, good, ok1, bad1])
			add(rating);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
