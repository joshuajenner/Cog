class_name VsyncModeSelect
extends OptionButton


# Edit supported Vsync Modes here
var _vsync_modes: Dictionary = {
	"Disabled": DisplayServer.VSYNC_DISABLED,
	"Enabled": DisplayServer.VSYNC_ENABLED,
	"Adaptive": DisplayServer.VSYNC_ADAPTIVE,
	"Mailbox": DisplayServer.VSYNC_MAILBOX
}


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in _vsync_modes.keys():
		add_item(key, _vsync_modes[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_vsync(get_item_id(index))


func _on_settings_loaded() -> void:
	var vsync_mode = VideoSettings.get_vsync()
	
	for i: int in item_count:
		if get_item_id(i) == vsync_mode:
			select(i)
			break
