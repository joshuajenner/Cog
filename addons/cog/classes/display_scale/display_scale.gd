class_name DisplayScaleSelect
extends OptionButton


# Edit supported Vsync Modes here
var _display_scales: Dictionary = {
	"0.5x": 0,
	"0.67x": 1,
	"0.75x": 2,
	"0.85x": 3,
	"Native": 4,
	"1.33x (Supersample)": 5,
	"1.5x (Supersample)": 6,
	"2.0x (Supersample)": 7,
}
var _display_scales_values := [0.5, 0.67, 0.75, 0.85, 1.0, 1.33, 1.5, 2.0];


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _display_scales.keys():
		add_item(key, _display_scales[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_display_scale(_display_scales_values[index])


func _on_settings_loaded() -> void:
	var display_Scale = VideoSettings.get_display_scale()
	
	for i: int in item_count:
		if _display_scales_values[get_item_id(i)] == display_Scale:
			select(i)
			break
