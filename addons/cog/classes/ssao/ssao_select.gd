class_name SSAOSelect
extends OptionButton


# Edit supported ssao Modes here
var _ssao_modes: Dictionary = {
	"Off": 5,
	"Very low": 0,
	"Low": 1,
	"Medium": 2,
	"High": 3,
	"Ultra": 4,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _ssao_modes.keys():
		add_item(key, _ssao_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_ssao(get_item_id(index))


func _on_settings_loaded() -> void:
	var ssao_mode = VideoSettings.get_ssao()
	
	for i: int in item_count:
		if get_item_id(i) == ssao_mode:
			select(i)
			break
