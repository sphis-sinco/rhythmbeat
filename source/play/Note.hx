package play;

import flixel.util.FlxColor;
import flixel.FlxSprite;

class Note extends FlxSprite
{
	override public function new(?y:Float)
	{
		super(y);

		makeGraphic(16, 16, FlxColor.WHITE);
		screenCenter(X);
	}
}
