package play;

import flixel.FlxSprite;
import flixel.group.FlxContainer.FlxTypedContainer;
import flixel.FlxState;
import RatingLine;

class RatingGroup extends FlxTypedContainer<FlxSprite>
{
	var rating_bad_before:RatingLine;
	var rating_ok_before:RatingLine;

	var rating_good:RatingLine;

	var rating_ok_after:RatingLine;
	var rating_bad_after:RatingLine;

	public function initRatings()
	{
		var height = 80;

		rating_good = new RatingLine(120, GOOD, height);
		rating_good.screenCenter(Y);

		rating_ok_after = new RatingLine(rating_good.y - rating_good.height, OK, height);
		rating_bad_after = new RatingLine(rating_ok_after.y - rating_ok_after.height, BAD, height);

		rating_ok_before = new RatingLine(rating_good.y + rating_good.height, OK, height);
		rating_bad_before = new RatingLine(rating_ok_before.y + rating_ok_before.height, BAD, height);

		for (rating in [
			rating_bad_after,
			rating_bad_before,
			rating_good,
			rating_ok_after,
			rating_ok_before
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
