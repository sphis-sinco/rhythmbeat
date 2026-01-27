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

	override public function create()
	{
		super.create();

		this.startTime = Date.now().getTime().MS_S();

		ratingGroup.initRatings();
		add(ratingGroup);

		add(notes);

		this.time = Date.now().getTime().MS_S() - startTime;

		new FlxTimer().start(1 / 5, function(t)
		{
			var note = new Note(time + 128, -FlxG.height);
			notes.add(note);
		}, 0);
	}

	var hitNoteh:Bool = false;

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		this.time = Date.now().getTime().MS_S() - startTime;
		FlxG.watch.addQuick('time', time);

		for (note in notes)
		{
			note.y -= (note.time - this.time) * note.height;
			FlxG.watch.addQuick('note_${note.time}.y', note.y);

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
