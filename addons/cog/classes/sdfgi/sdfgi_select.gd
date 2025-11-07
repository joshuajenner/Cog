class_name SDFGISelect
extends OptionButton


# Edit supported sdfgi Modes here
var _sdfgi_mode: Dictionary = {
	"Off": 7,
	"Very Low": 0,
	"Low": 1,
	"Medium": 2,
	"High": 3,
	"Ultra": 4,
	"Ultra++":5,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _sdfgi_mode.keys():
		add_item(key, _sdfgi_mode[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_sdfgi(get_item_id(index))


func _on_settings_loaded() -> void:
	var sdfgi_mode = VideoSettings.get_sdfgi()
	
	for i: int in item_count:
		if get_item_id(i) == sdfgi_mode:
			select(i)
			break
