class_name MsaaModeSelect
extends OptionButton


# Edit supported Vsync Modes here
var _msaa_modes: Dictionary = {
	"Disabled": Viewport.MSAA.MSAA_DISABLED,
	"MSAA 2x": Viewport.MSAA.MSAA_2X,
	"MSAA 4x": Viewport.MSAA.MSAA_4X,
	"MSAA 8x": Viewport.MSAA.MSAA_8X,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _msaa_modes.keys():
		add_item(key, _msaa_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_msaa(get_item_id(index))


func _on_settings_loaded() -> void:
	var msaa_mode = VideoSettings.get_msaa()
	
	for i: int in item_count:
		if get_item_id(i) == msaa_mode:
			select(i)
			break
