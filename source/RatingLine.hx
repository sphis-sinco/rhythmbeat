import flixel.FlxG;
import flixel.util.FlxColor;
import flixel.FlxSprite;

class RatingLine extends FlxSprite
{
	public static final RATING_HEIGHT:Int = 20;

	public var rating:Rating;

	override public function new(y:Float = 0, rating:Rating, ?altHeight:Null<Int>)
	{
		super(0, y);

		makeGraphic(FlxG.width, altHeight ?? RATING_HEIGHT, rating);
		screenCenter(X);

		alpha = .1;
		#if !debug
		visible = false;
		#end

		this.rating = rating;
	}
}

enum abstract Rating(FlxColor) from FlxColor to FlxColor
{
	var GOOD = FlxColor.LIME;
	var OK = FlxColor.ORANGE;
	var BAD = FlxColor.RED;
	var MISS = FlxColor.GRAY;

	function toString():String { 
		if (this == GOOD) return 'GOOD';
		if (this == OK) return 'OK';
		if (this == BAD) return 'BAD';
		if (this == MISS) return 'MISS';

		return 'UNKNOWN';
	}
}
