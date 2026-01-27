package play;

import flixel.util.FlxColor;
import flixel.FlxSprite;

class Note extends FlxSprite
{
	public var time:Float = 0;

	override public function new(time:Float, ?y:Float)
	{
		super(y);

		this.time = time;

		makeGraphic(16, 16, FlxColor.WHITE);
		screenCenter(X);
	}
}
