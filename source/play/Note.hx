package play;

import flixel.input.keyboard.FlxKey;
import flixel.util.FlxColor;
import flixel.FlxSprite;

class Note extends FlxSprite
{
	public var time:Float = 0;
	public var id:Int = 0;

	override public function new(time:Float, id:Int = 0)
	{
		super(y);

		this.time = time;

		if (id >= 3)
			id = id % 3;

		this.id = id;

		makeGraphic(64, 64, getColorForID(id));
		screenCenter(X);

		if (id == 0)
			x -= this.width * 2;
		if (id == 2)
			x += this.width * 2;
	}

	function getColorForID(id:Int):FlxColor
	{
		switch (id)
		{
			case 0:
				return FlxColor.RED;
			case 1:
				// return FlxColor.YELLOW;
			case 2:
				return FlxColor.LIME;
		}

		return FlxColor.WHITE;
	}

	public function getInputsForID(id:Int):Array<FlxKey>
	{
		switch (id)
		{
			case 0:
				return [A, LEFT];
			case 1:
				return [S, DOWN];
			case 2:
				return [D, RIGHT];
		}

		return [SPACE];
	}
}
