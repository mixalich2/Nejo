function NejoModelInterract(_name, _state)
{
	var _model = global.___nejo_models[$ string(_name)];
	
	if (_model.state != _state)
	{
		___nejo_message($"Переход из {_model.state} состояния в {_state}");
		
		audio_sound_gain(_model.model[_model.state], 0, _model.transition_time);
		audio_sound_gain(_model.model[_state], _model.gain, _model.transition_time);
		
		_model.state = _state;
	}
}