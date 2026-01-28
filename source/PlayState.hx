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

		new FlxTimer().start(1 / 2, function(t)
		{
			var note = new Note(time + FlxG.random.float(10, 20));
			notes.add(note);

			// trace('new note: ${note.time}');
		}, 0);

		timeOffset = 5.MS_S();
		
		this.time = (startTime - timeOffset).MS_S();
	}

	var hitNoteh:Bool = false;

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		this.time += elapsed;
		FlxG.watch.addQuick('time', time);

		var i = 0;
		for (note in notes)
		{
			// the * _ is so higher scroll speeds actually feel fast
			note.y = ((note.time - this.time) * note.height) * (SONG_SPEED * SONG_SPEED_MULTIPLIER_FOR_SPEED);

			if (this.time > note.time)
				note.alpha = 1 - ((this.time / note.time) / 100);

			i++;
			// FlxG.watch.addQuick('note.$i', note.y);

			if (note.alpha == 0)
				byeNote(note);
		}
	}

	public function byeNote(note:Note)
	{
		note.destroy();
		notes.remove(note);
	}
}
