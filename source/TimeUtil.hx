class TimeUtil
{
	/**
		convert miliseonds to seconds
	**/
	public static function MS_S(ms:Float):Float
		return ms / 1000;

	/**
		convert seconds to miliseconds
	**/
	public static function S_MS(s:Float):Float
		return s * 1000;

	/**
		convert seconds to minutes
	**/
	public static function S_MIN(s:Float):Float
		return s / 60;

	/**
		convert minutes to seconds
	**/
	public static function MIN_S(min:Float):Float
		return min * 60;
}
