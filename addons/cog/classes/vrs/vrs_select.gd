class_name VRSSelect
extends OptionButton


# Edit supported ssao Modes here
var _vrs_modes: Dictionary = {
	"Off": 0,
	"On": 1,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _vrs_modes.keys():
		add_item(key, _vrs_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_vrs(get_item_id(index))


func _on_settings_loaded() -> void:
	var vrs = VideoSettings.get_vrs()
	
	for i: int in item_count:
		if get_item_id(i) == vrs:
			select(i)
			break
