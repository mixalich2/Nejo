global.___nejo_models = {};

/// @func ___nejo_add_model(core, name)
/// @param {Struct.___nejo_core} core
/// @param {String} name
function ___nejo_add_model(_core, _name)
{
	if !is_string(_name) throw "the name isn't a string";
	if !is_instanceof(_core, ___nejo_core) throw "the core isn't created with ___nejo_core()";
	
	struct_set(global.___nejo_models, _name, _core);
}