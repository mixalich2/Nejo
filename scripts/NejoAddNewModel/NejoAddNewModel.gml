/// Это самая примитивная фунцкия для добавления модели. Рекомендуется
/// делать самостоятельно через new ___nejo_core(), т.к. это дает
/// большую гибкость, а эта фунцкия с токльо БАЗОВЫМ функционалом
/// @func NejoAddNewModel(soundtracks, transitions_time, priority, model_name)
/// @param {Array<Asset.GMSound>} soundtracks
/// @param {Real} transitions_time В миллисекундах
/// @param {Real} priority
/// @param {String} model_name
function NejoAddNewModel(_array, _transition_time, _priority, _model_name)
{
	var _core = new ___nejo_core();
	_core.sounds = _array;
	_core.sounds_count = array_length(_array);
	_core.transition_time = _transition_time;
	_core.priority = _priority;
	
	___nejo_add_model(_core, string(_model_name));
	___nejo_message("Добавлена новая модель Nejo через NejoAddNewModel(...)");
	
	return _core;
}