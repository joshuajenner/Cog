class_name DisplayFilterSelect
extends OptionButton


var _display_filter_modes: Dictionary = {
	"Bilinear": Viewport.Scaling3DMode.SCALING_3D_MODE_BILINEAR,
	"FSR 1.0": Viewport.Scaling3DMode.SCALING_3D_MODE_FSR,
	"FSR 2.2": Viewport.Scaling3DMode.SCALING_3D_MODE_FSR2,
	# Only relevant on devices supporting Metal! Only MacOS/IOS!
	#"Metal Spatial": Viewport.Scaling3DMode.SCALING_3D_MODE_METALFX_SPATIAL,
	#"Metal Temporal": Viewport.Scaling3DMode.SCALING_3D_MODE_METALFX_TEMPORAL,
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _display_filter_modes.keys():
		add_item(key, _display_filter_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_display_filter(get_item_id(index))


func _on_settings_loaded() -> void:
	var display_filter_mode = VideoSettings.get_display_filter()
	
	for i: int in item_count:
		if get_item_id(i) == display_filter_mode:
			select(i)
			break
