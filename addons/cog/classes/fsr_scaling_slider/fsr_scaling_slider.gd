class_name FSRScalingSlider
extends HSlider



func _ready() -> void:
	
	_setup_slider()
	_on_settings_loaded()
	
	drag_ended.connect(_on_drag_ended)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_slider() -> void:
	max_value = 2.0
	min_value = 0.0;
	step = 0.2


func _on_drag_ended(value_changed: bool) -> void:
	if value_changed:
		VideoSettings.set_fsr_scaling(value)


func _on_settings_loaded() -> void:
	value = VideoSettings.get_fsr_scaling()
