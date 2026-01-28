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
			notes.add(new Note(time + .2.S_MS()));

		checkNotes();
	}

	public function checkNotes()
	{
		for (note in notes)
		{
			// the * _ is so higher scroll speeds actually feel fast
			note.y = ((note.time - this.time) * note.height) * (SONG_SPEED * SONG_SPEED_MULTIPLIER_FOR_SPEED);

			if (this.time > note.time)
				note.alpha = 1 - ((this.time / note.time) / 100);

			var input_JR = FlxG.keys.justReleased.SPACE;
			var hitnote:Bool = false;

			for (rating_enum => rating_array in ratingGroup.ratings)
			{
				if (hitnote)
					break;

				for (rating_line in rating_array)
					if (note.overlaps(rating_line) && input_JR)
					{
						trace('u got a : ' + rating_enum);
						hitnote = true;
					}
			}

			if (input_JR && !hitnote)
			{
				trace('u got a : ' + Rating.BAD);
				hitnote = true;
			}

			if (note.alpha == 0 || hitnote)
				byeNote(note);
		}
	}

	public function scoreOnRating(rating:Rating)
	{
		switch (rating)
		{
			case MISS:
			case BAD:
			case OK:
			case GOOD:
		}
	}

	public function byeNote(note:Note)
	{
		note.destroy();
		notes.remove(note);
	}
}
