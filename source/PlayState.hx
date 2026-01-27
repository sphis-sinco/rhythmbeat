import RatingLine.Rating;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	override public function create()
	{
		super.create();

		initRatings();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}

	var rating_good:RatingLine;
	var rating_ok1:RatingLine;
	var rating_bad1:RatingLine;
	var rating_ok2:RatingLine;
	var rating_bad2:RatingLine;

	public function initRatings()
	{
		rating_good = new RatingLine(80, GOOD);

		rating_ok1 = new RatingLine(rating_good.y - rating_good.height, OK);
		rating_bad1 = new RatingLine(rating_ok1.y - rating_ok1.height, BAD);

		rating_ok2 = new RatingLine(rating_good.y + rating_good.height, OK);
		rating_bad2 = new RatingLine(rating_ok2.y + rating_ok2.height, BAD);

		for (rating in [rating_bad1, rating_bad2, rating_good, rating_ok1, rating_ok2])
			newRating(rating);
	}

	public var ratings:Map<Rating, Array<RatingLine>> = [];

	public function newRating(ratingLine:RatingLine)
	{
		if (ratingLine == null)
			return;

		var rating:Array<RatingLine> = ratings.get(ratingLine.rating) ?? [];
		rating.push(ratingLine);
		ratings.set(ratingLine.rating, rating);

		add(ratingLine);

		trace(ratingLine.ID + ' : ' + ratingLine.rating);
	}
}
