/// Эту функцию нужно использовать в начале комнаты.
/// Она включает все треки из модели, так, чтобы они совпадали.
/// @func NejoStartModel(model_name)
/// @param {String} model_name
function NejoStartModel(_model_name)
{
	if !struct_exists(global.___nejo_models, string(_model_name)) throw "model isn't exists";
	var _model = global.___nejo_models[$ string(_model_name)];
	var _emmiter = _model.emmiter;
	
	array_delete(_model.model, 0, _model.sounds_count-1);
	
	if is_undefined(_emmiter) {
		var _track;
		for (var i = 0; i < _model.sounds_count; i++)
		{
			_model.model[i] = audio_play_sound(_model.sounds[i], _model.priority, true, _model.gain, _model.offset, _model.pitch);
			audio_sound_gain(_model.model[i], 0, 0);
		}
	} else {
		if !audio_emitter_exists(_emmiter) throw "provided audio emmiter isn't exists";
		
		var _track;
		for (var i = 0; i < _model.sounds_count; i++)
		{
			_model.model[i] = audio_play_sound_on(_emmiter, _model.sounds[i], true, _model.priority, _model.gain, _model.offset, _model.pitch);
			audio_sound_gain(_model.model[i], 0, 0);
		}
	}
	
	audio_sound_gain(_model.model[_model.state], _model.gain, 0);
	___nejo_message("Запущена модель Nejo через NejoStartModel(...)");
}

