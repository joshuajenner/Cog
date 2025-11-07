class_name TAAModeSelect
extends OptionButton


# Edit supported Taa Modes here
var _taa_modes: Dictionary = {
	"Off": false,
	"On": true,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _taa_modes.keys():
		add_item(key, _taa_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_taa(get_item_id(index == 1))


func _on_settings_loaded() -> void:
	var taa_mode = VideoSettings.get_taa()
	
	for i: int in item_count:
		if get_item_id(i) == int(taa_mode):
			select(i)
			break
