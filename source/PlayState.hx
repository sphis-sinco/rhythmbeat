import play.Note;
import flixel.group.FlxContainer.FlxTypedContainer;
import flixel.util.FlxTimer;
import play.RatingGroup;
import RatingLine.Rating;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	public var ratingGroup:RatingGroup = new RatingGroup();

	public var notes:FlxTypedContainer<Note> = new FlxTypedContainer<Note>();

	override public function create()
	{
		super.create();

		ratingGroup.initRatings();
		add(ratingGroup);

		add(notes);

		new FlxTimer().start(1 / 5, function(t)
		{
			var note = new Note(FlxG.height);
			notes.add(note);
		}, 0);
	}

	var hitNoteh:Bool = false;

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		for (note in notes)
		{
			note.y -= 16;

			if (!hitNoteh && note.y < 300)
				if (FlxG.keys.justReleased.SPACE)
				{
					for (ratingName => ratings in ratingGroup.ratings)
					{
						for (rating in ratings)
						{
							if (note.overlaps(rating))
							{
								trace('NOTE IS ${ratingName}');
								break;
							}
						}
					}

					byeNote(note);
				}

			if (note.y < -64)
				byeNote(note);
		}
	}

	public function byeNote(note:Note)
	{
		note.destroy();
		notes.remove(note);
	}
}
