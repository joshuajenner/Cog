class_name ResolutionSelect
extends OptionButton


# Edit supported resolutions here
# Refer to the Steam Hardware survey for resolutions to support
# https://store.steampowered.com/hwsurvey/Steam-Hardware-Software-Survey-Welcome-to-Steam
var _resolutions: Array[Vector2i] = [
	# 16:9
	Vector2i(3840, 2160),
	Vector2i(2560, 1440),
	Vector2i(1920, 1080),
	Vector2i(1366, 768),
	Vector2i(1360, 768),
	Vector2i(1280, 720),
	# 16:10
	Vector2i(2560, 1600),
	Vector2i(1920, 1200),
	Vector2i(1680, 1050),
	Vector2i(1440, 900),
	Vector2i(1280, 800),
	#4:3
	Vector2i(1024, 768),
	Vector2i(800, 600),
	Vector2i(640, 480),
	# 5:4? According to Steam
	Vector2i(1280, 1024),
	# I think this is Steam Deck related?
	Vector2i(800, 1280)
]


func _ready():
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _on_item_selected(index: int) -> void:
	VideoSettings.set_resolution(_resolutions[index])


func _setup_options() -> void:
	for i: int in _resolutions.size():
		add_item(_res_string(_resolutions[i]))


func _on_settings_loaded() -> void:
	var selected_resolution: Vector2i = VideoSettings.get_resolution()
	var selected_index: int = -1
	
	for i: int in _resolutions.size():
		if _resolutions[i] == selected_resolution:
			selected_index = i
	
	selected = selected_index


func _res_string(vec: Vector2i) -> String:
	var format: String = "%s x %s"
	return format % [vec.x, vec.y]
