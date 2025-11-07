class_name CameraFOVSlider
extends HSlider



func _ready() -> void:
	
	_setup_slider()
	_on_settings_loaded()
	
	drag_ended.connect(_on_drag_ended)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_slider() -> void:
	max_value = 110
	min_value = 30.0;
	step = 1.0


func _on_drag_ended(value_changed: bool) -> void:
	if value_changed:
		VideoSettings.set_camera_fov(value)


func _on_settings_loaded() -> void:
	value = VideoSettings.get_camera_fov()
