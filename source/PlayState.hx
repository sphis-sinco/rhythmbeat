import play.Note;
import flixel.group.FlxContainer.FlxTypedContainer;
import flixel.util.FlxTimer;
import play.RatingGroup;
import RatingLine.Rating;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

using TimeUtil;

class PlayState extends FlxState
{
	public var ratingGroup:RatingGroup = new RatingGroup();

	public var notes:FlxTypedContainer<Note> = new FlxTypedContainer<Note>();

	public var startTime:Float = 0;
	public var time:Float = 0;
	public var timeOffset:Float = 0;

	public var SONG_SPEED:Float = 2;
	public final SONG_SPEED_MULTIPLIER_FOR_SPEED:Float = 20;

	public var SCORE:Int = 0;

	override public function create()
	{
		super.create();

		this.startTime = Date.now().getTime();

		ratingGroup.initRatings();
		add(ratingGroup);

		add(notes);

		this.time = timeOffset.S_MS();
	}

	var hitNoteh:Bool = false;

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		this.time += elapsed;
		FlxG.watch.addQuick('time', time);

		if (FlxG.keys.justReleased.R)
			notes.add(new Note(time + elapsed * 20));

		checkNotes();
	}

	public function checkNotes()
	{
		for (note in notes)
		{
			var getNoteYWithMultOffset = function(off:Float = 1.0)
			{
				return (((note.time * off) - this.time) * note.height) * (SONG_SPEED * SONG_SPEED_MULTIPLIER_FOR_SPEED);
			}

			// the * _ is so higher scroll speeds actually feel fast
			note.y = getNoteYWithMultOffset(1.0);

			if (this.time > note.time)
				note.alpha -= 1 / 100;

			var input_JR = FlxG.keys.justReleased.SPACE;
			var hitnote:Bool = false;

			for (rating_enum => rating_array in ratingGroup.ratings)
			{
				if (hitnote)
					break;

				for (rating_line in rating_array)
					if (note.overlaps(rating_line) && input_JR)
					{
						scoreOnRating(rating_enum);
						hitnote = true;
					}
			}

			if (input_JR && !hitnote || note.alpha == 0)
			{
				scoreOnRating(Rating.MISS);

				if (note.alpha != 0)
					hitnote = true;
			}

			if (note.alpha == 0 || hitnote)
				byeNote(note);
		}
	}

	public function scoreOnRating(rating:Rating)
	{
		trace('u got a : ' + rating);
		switch (rating)
		{
			case MISS:
				SCORE -= 50;
			case BAD:
				SCORE += 50;
			case OK:
				SCORE += 100;
			case GOOD:
				SCORE += 200;
		}
	}

	public function byeNote(note:Note)
	{
		note.destroy();
		notes.remove(note);
	}
}
