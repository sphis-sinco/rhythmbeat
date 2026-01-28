package play;

import flixel.util.FlxColor;
import flixel.FlxSprite;

class Note extends FlxSprite
{
	public var time:Float = 0;

	override public function new(time:Float)
	{
		super(y);

		this.time = time;

		makeGraphic(64, 64, FlxColor.WHITE);
		screenCenter(X);
	}
}
