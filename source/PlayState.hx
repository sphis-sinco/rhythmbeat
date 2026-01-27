import play.RatingGroup;
import RatingLine.Rating;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	public var ratingGroup:RatingGroup = new RatingGroup();

	override public function create()
	{
		super.create();

		ratingGroup.initRatings();
		add(ratingGroup);
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
