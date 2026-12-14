/// @func ___nejo_core()
function ___nejo_core() constructor
{
	sounds = [];
	sounds_count = 0;
	
	state = 0;
	transition_time = 0; // in milliseconds.
	
	model = []; // - создается при NejoStartModel(...)
	
	// - не особо важные функции
	emmiter = undefined;
	priority = 0;
	gain = 1;
	offset = 0;
	pitch = 1;
	
	/// @func addSound(index)
	/// @param {GMSound.Asset} index
	static addSound = function(_index)
	{
		sounds_count++;
		array_push(sounds, _index);
	}
}