package play;

import flixel.FlxSprite;
import flixel.group.FlxContainer.FlxTypedContainer;
import flixel.FlxState;
import RatingLine;

class RatingGroup extends FlxTypedContainer<FlxSprite>
{
	public var bad_before:RatingLine;
	public var ok_before:RatingLine;

	public var good:RatingLine;

	public var ok_after:RatingLine;
	public var bad_after:RatingLine;

	public function initRatings()
	{
		var height = 80;

		good = new RatingLine(200, GOOD, height);

		ok_after = new RatingLine(good.y - good.height, OK, height);
		bad_after = new RatingLine(ok_after.y - ok_after.height, BAD, height);

		ok_before = new RatingLine(good.y + good.height, OK, height);
		bad_before = new RatingLine(ok_before.y + ok_before.height, BAD, height);

		for (rating in [
			bad_after,
			bad_before,
			good,
			ok_after,
			ok_before
		])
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
