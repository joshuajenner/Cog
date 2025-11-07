class_name MeshLODThreshold
extends OptionButton


# Edit supported Vsync Modes here
var mesh_lods_mode: Dictionary = {
	"Very Low": 0,
	"Low": 1,
	"Medium": 2,
	"High(Default)": 3,
	"Ultra": 4,
}
var _mesh_lods_values := [8.0, 4.0, 2.0, 1.0, 0.0];


func _ready() -> void:
	_setup_options()
	_on_settings_loaded()
	
	item_selected.connect(_on_item_selected)
	VideoSettings.settings_loaded.connect(_on_settings_loaded)


func _setup_options() -> void:
	for key: String in mesh_lods_mode.keys():
		add_item(key, mesh_lods_mode[key])


func _on_item_selected(index: int) -> void:
	VideoSettings.set_mesh_lod(_mesh_lods_values[index])


func _on_settings_loaded() -> void:
	var mesh_lod = VideoSettings.get_mesh_lod()
	
	for i: int in item_count:
		if _mesh_lods_values[get_item_id(i)] == mesh_lod:
			select(i)
			break
