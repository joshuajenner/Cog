class_name FxaaModeSelect
extends OptionButton


# Edit supported Vsync Modes here
var _fxaa_modes: Dictionary = {
	"Disabled": Viewport.ScreenSpaceAA.SCREEN_SPACE_AA_DISABLED,
	"FXAA": Viewport.ScreenSpaceAA.SCREEN_SPACE_AA_FXAA,
	"SMAA": Viewport.ScreenSpaceAA.SCREEN_SPACE_AA_SMAA,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _fxaa_modes.keys():
		add_item(key, _fxaa_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_fxaa(get_item_id(index))


func _on_settings_loaded() -> void:
	var fxaa_mode = VideoSettings.get_fxaa()
	
	for i: int in item_count:
		if get_item_id(i) == fxaa_mode:
			select(i)
			break
