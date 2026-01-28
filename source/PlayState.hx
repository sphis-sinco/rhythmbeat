import flixel.tweens.FlxTween;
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

	var totalNote:Int = 0;

	var leftTopNote:Note = new Note(0, 0);
	var downTopNote:Note = new Note(0, 1);
	var rightTopNote:Note = new Note(0, 2);

	override public function create()
	{
		super.create();

		this.startTime = Date.now().getTime();

		ratingGroup.initRatings();
		add(ratingGroup);

		add(notes);

		for (topnote in [leftTopNote, downTopNote, rightTopNote])
		{
			topnote.y = ratingGroup.good.y;
			add(topnote);
		}

		this.time = timeOffset.S_MS();
	}

	var hitNoteh:Bool = false;

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		this.time += elapsed;
		FlxG.watch.addQuick('time', time);

		if (noteInputTick[0] > 0)
			noteInputTick[0]--;

		if (noteInputTick[1] > 0)
			noteInputTick[1]--;

		if (noteInputTick[2] > 0)
			noteInputTick[2]--;

		if (FlxG.keys.justReleased.R)
			addNote(time + elapsed * 100, FlxG.random.int(0, 2));

		checkNotes();
	}

	public function addNote(time:Float, id:Int = 0)
	{
		totalNote++;
		var n = new Note(time, id);
		n.ID = totalNote;
		notes.add(n);
	}

	public function checkNotes()
	{
		var inputQueue:Array<Note> = [];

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

			var input_JP = FlxG.keys.anyJustPressed(note.getInputsForID(note.id));

			if (input_JP && noteInputTick[note.ID] == 0)
			{
				noteInputTick[note.ID] = 2;

				if (note.alpha != 0)
					inputQueue.push(note);
			}

			if (note.alpha == 0)
			{
				scoreOnRating(Rating.MISS);
				byeNote(note);
			}
		}

		for (note in inputQueue)
		{
			var hitnote:Bool = false;

			for (rating_enum => rating_array in ratingGroup.ratings)
			{
				if (hitnote)
					break;

				for (rating_line in rating_array)
					if (note.overlaps(rating_line))
					{
						rating_line.alpha += .2;
						FlxTween.cancelTweensOf(rating_line);
						FlxTween.tween(rating_line, {alpha: .1}, .1);

						scoreOnRating(rating_enum);
						hitnote = true;
					}
			}

			if (!hitnote)
			{
				scoreOnRating(Rating.MISS);
				hitnote = true;
			}

			if (hitnote)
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
