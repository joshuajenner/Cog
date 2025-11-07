extends Node


signal settings_changed
signal settings_loaded

const _SECTION: String = "video_settings"
const _WINDOW_MODE_KEY: String = "window_mode"
const _RESOLUTION_KEY: String = "resolution"
const _VSYNC_KEY: String = "vsync"
const _TAA_KEY: String = "taa"
const _FXAA_KEY: String = "fxaa"
const _MSAA_KEY: String = "msaa"
const _DISPLAY_FILTER_KEY: String = "display_filter"
const _DISPLAY_SCALE_KEY: String = "display_scale"
const _SSAO_KEY: String = "ssao"
const _SDFGI_KEY: String = "sdfgi"
const _FSR_SCALING_KEY: String = "fsr"
const _MESH_LOD_KEY: String = "mesh_lod"
const _CAMERA_FOV_KEY: String = "camera_fov"
const _BRIGHTNESS_KEY: String = "brightness"
const _CONTRAST_KEY: String = "contrast"
const _SATURATION_KEY: String = "saturation"
const _FPS_KEY: String = "max_fps"
const _VRS_KEY: String = "vrs"

@export var environment: Environment = null: 
	set(value):
		environment = value
		if !environment:
			return
		environment.ssao_enabled = _ssao
		environment.sdfgi_enabled = _sdfgi
@export var camera3D: Camera3D = null:
	set(value):
		camera3D = value
		if !camera3D:
			return
		camera3D.fov = _camera_fov;

@export var _window_mode: DisplayServer.WindowMode
@export var _resolution: Vector2i
@export var _vsync: DisplayServer.VSyncMode = DisplayServer.VSyncMode.VSYNC_DISABLED
@export var _taa := false
@export var _fxaa: Viewport.ScreenSpaceAA= Viewport.ScreenSpaceAA.SCREEN_SPACE_AA_FXAA
@export var _msaa: Viewport.MSAA= Viewport.MSAA.MSAA_DISABLED
@export var _display_filter: Viewport.Scaling3DMode = Viewport.Scaling3DMode.SCALING_3D_MODE_BILINEAR
@export var _display_scale: float = 1.0;
@export var _ssao := 3;
@export var _sdfgi: int = 7;
@export var _fsr_scaling := 1.0;
@export var _mesh_lod := 1.0;
@export var _camera_fov := 90.0;
@export var _brightness := 1.0;
@export var _contrast := 1.0;
@export var _saturation := 1.0;
@export var _fps: int = 300;
@export var _vrs: int = 0;

func _ready() -> void:
	_save_default_settings()
	var config: ConfigFile = ConfigFile.new()
	var load_user_settings: Error = config.load(Cog.VIDEO_SETTINGS_USER_PATH)
	
	if load_user_settings == OK:
		_apply_config(config)
	else:
		save_user_settings()


func load_default_settings() -> void:
	_load_settings(Cog.VIDEO_SETTINGS_DEFAULT_PATH)


func load_user_settings() -> void:
	_load_settings(Cog.VIDEO_SETTINGS_USER_PATH)


func save_user_settings() -> void:
	_save_settings(Cog.VIDEO_SETTINGS_USER_PATH)


func set_resolution(value: Vector2i) -> void:
	_resolution = value
	get_window().size = value
	get_window().move_to_center()
	
	settings_changed.emit()


func get_resolution() -> Vector2i:
	return _resolution

func set_fps(value: float) -> void:
	_fps = value
	if _fps >= 299.5:
		Engine.max_fps = 0
	else:
		Engine.max_fps = int(_fps)
	settings_changed.emit()
		
func get_fps() -> float:
	return _fps


func set_window_mode(value: DisplayServer.WindowMode) -> void:
	_window_mode = value
	DisplayServer.window_set_mode(value)
	get_window().move_to_center()
	
	settings_changed.emit()


func get_window_mode() -> DisplayServer.WindowMode:
	return _window_mode

func get_vsync() -> DisplayServer.VSyncMode:
	return _vsync

func set_vsync(value: DisplayServer.VSyncMode) -> void:
	_vsync = value
	DisplayServer.window_set_vsync_mode(value)
	
	settings_changed.emit()

func get_taa() -> bool:
	return _taa;
	
func set_taa(value: bool) -> void:
	_taa = value
	get_viewport().use_taa = _taa
	
	settings_changed.emit()

func get_fxaa() -> Viewport.ScreenSpaceAA:
	return _fxaa;
	
func set_fxaa(value: Viewport.ScreenSpaceAA) -> void:
	_fxaa = value
	get_viewport().screen_space_aa = _fxaa;
	
	settings_changed.emit()

func get_msaa() -> Viewport.MSAA:
	return _msaa;
	
func set_msaa(value: Viewport.MSAA) -> void:
	_msaa = value
	get_viewport().msaa_3d = _msaa;
	get_viewport().msaa_2d = _msaa;
	
	settings_changed.emit()

func get_display_filter() -> Viewport.Scaling3DMode:
	return _display_filter;
	
func set_display_filter(value: Viewport.Scaling3DMode) -> void:
	_display_filter = value
	get_viewport().scaling_3d_mode = _display_filter;
	
	settings_changed.emit()

func get_display_scale() -> float:
	return _display_scale;
	
func set_display_scale(value: float) -> void:
	_display_scale = value
	get_viewport().scaling_3d_scale = _display_scale;
	
	settings_changed.emit()

func get_mesh_lod() -> float:
	return _mesh_lod;
	
func set_mesh_lod(value: float) -> void:
	_mesh_lod = value
	get_viewport().mesh_lod_threshold = _mesh_lod;
	
	settings_changed.emit()

func get_ssao() -> int:
	return _ssao;
	
func set_ssao(value: int) -> void:
	_ssao = value
	if environment:
		if _ssao == 5:
			environment.ssao_enabled = (_ssao != 5)
	if _ssao == 5:
		RenderingServer.environment_set_ssao_quality(RenderingServer.ENV_SSAO_QUALITY_LOW, true, 0.5, 2, 50, 300)
	else:
		RenderingServer.environment_set_ssao_quality(_ssao as RenderingServer.EnvironmentSSAOQuality, true, 0.5, 2, 50, 300)

	settings_changed.emit()

func get_sdfgi() -> int:
	return _sdfgi;
	
func set_sdfgi(value: int) -> void:
	_sdfgi = value
	if environment:
		environment.sdfgi_enabled = (_sdfgi != 7)
	if _sdfgi != 7:
		if _sdfgi <= 3:
			RenderingServer.gi_set_use_half_resolution(true);
		# Value on left, frames to converge on right
		# 0 = 5, 1 = 10, 2 = 15, 3 = 20, 4 = 25, 5 = 30
		#RenderingServer.environment_set_sdfgi_frames_to_converge(5-_sdfgi)
		# 0 = 8, 1 = 16, 2 = 32, 3 = 64, 4 = 96, 5 = 128
		RenderingServer.environment_set_sdfgi_ray_count(5-_sdfgi)
		# 0 = 1, 1 = 2, 2 = 4, 3 = 8, 4 = 16
		RenderingServer.environment_set_sdfgi_frames_to_update_light(clamp(5-_sdfgi, 0, 4));
	
	settings_changed.emit()

func get_fsr_scaling() -> float:
	return _fsr_scaling;
	
func set_fsr_scaling(value: float) -> void:
	_fsr_scaling = value
	# Invert it because that's what people will expect...
	get_viewport().fsr_sharpness = 2.0 - value;
	
	settings_changed.emit()

func get_camera_fov() -> float:
	return _camera_fov;
	
func set_camera_fov(value: float) -> void:
	_camera_fov = value
	if camera3D:
		camera3D.fov = _camera_fov
	
	settings_changed.emit()

func get_brightness() -> float:
	return _brightness

func set_brightness(value:float) -> void:
	_brightness = value
	if environment:
		environment.adjustment_brightness = _brightness
		
	settings_changed.emit()

func get_contrast() -> float:
	return _contrast

func set_contrast(value:float) -> void:
	_contrast = value
	if environment:
		environment.adjustment_contrast = _contrast
		
	settings_changed.emit()

func get_saturation() -> float:
	return _saturation

func set_saturation(value:float) -> void:
	_saturation = value
	if environment:
		environment.adjustment_saturation = _saturation
	settings_changed.emit()

func get_vrs() -> int:
	return _vrs

func set_vrs(value:int) -> void:
	_vrs = value
	if value == 0:
		pass
		#RenderingServer.viewport_set_vrs_mode(get_viewport().get_viewport_rid(),RenderingServer.VIEWPORT_VRS_DISABLED)
	else:
		pass
		#RenderingServer.viewport_set_vrs_mode(get_viewport().get_viewport_rid(),RenderingServer.VIEWPORT_VRS_TEXTURE)
		#RenderingServer.viewport_set_vrs_texture(get_viewport().get_viewport_rid(), vrsDensityMap.get_rid())
		#RenderingServer.viewport_set_vrs_update_mode(get_viewport().get_viewport_rid(),RenderingServer.VIEWPORT_VRS_UPDATE_ALWAYS)
	# VRS seems to black screen when making full screen. Unacceptable.
	
	settings_changed.emit()

func _apply_config(config: ConfigFile) -> void:
	set_window_mode(config.get_value(_SECTION, _WINDOW_MODE_KEY))
	set_resolution(config.get_value(_SECTION, _RESOLUTION_KEY))
	set_vsync(config.get_value(_SECTION, _VSYNC_KEY, DisplayServer.VSyncMode.VSYNC_DISABLED))
	set_taa(config.get_value(_SECTION, _TAA_KEY, false))
	set_fxaa(config.get_value(_SECTION, _FXAA_KEY, Viewport.ScreenSpaceAA.SCREEN_SPACE_AA_FXAA))
	set_msaa(config.get_value(_SECTION, _MSAA_KEY, Viewport.MSAA.MSAA_DISABLED))
	set_display_filter(config.get_value(_SECTION, _DISPLAY_FILTER_KEY, Viewport.Scaling3DMode.SCALING_3D_MODE_BILINEAR))
	set_display_scale(config.get_value(_SECTION, _DISPLAY_SCALE_KEY, 1.0))
	set_ssao(config.get_value(_SECTION, _SSAO_KEY, 3))
	set_sdfgi(config.get_value(_SECTION, _SDFGI_KEY, 7))
	set_fsr_scaling(config.get_value(_SECTION, _FSR_SCALING_KEY, 1.0));
	set_mesh_lod(config.get_value(_SECTION, _MESH_LOD_KEY, 1.0));
	set_camera_fov(config.get_value(_SECTION, _CAMERA_FOV_KEY, 90.0));
	set_brightness(config.get_value(_SECTION, _BRIGHTNESS_KEY, 1.0));
	set_contrast(config.get_value(_SECTION, _CONTRAST_KEY, 1.0));
	set_saturation(config.get_value(_SECTION, _SATURATION_KEY, 1.0));
	set_fps(config.get_value(_SECTION, _FPS_KEY, 120.0));
	set_vrs(config.get_value(_SECTION, _VRS_KEY, 0));
	 
	settings_loaded.emit()
	settings_changed.emit()


func _load_settings(path: String) -> void:
	var config: ConfigFile = ConfigFile.new()
	var load_settings: Error = config.load(path)
	
	if load_settings == OK:
		_apply_config(config)


func _save_default_settings() -> void:
	_save_settings(Cog.VIDEO_SETTINGS_DEFAULT_PATH)


func _save_settings(path: String) -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value(_SECTION, _WINDOW_MODE_KEY, _window_mode)
	config.set_value(_SECTION, _RESOLUTION_KEY, _resolution)
	config.set_value(_SECTION, _VSYNC_KEY, _vsync)
	config.set_value(_SECTION, _TAA_KEY, _taa)
	config.set_value(_SECTION, _FXAA_KEY, _fxaa)
	config.set_value(_SECTION, _MSAA_KEY, _msaa)
	config.set_value(_SECTION, _DISPLAY_FILTER_KEY, _display_filter)
	config.set_value(_SECTION, _DISPLAY_SCALE_KEY, _display_scale)
	config.set_value(_SECTION, _SSAO_KEY, _ssao)
	config.set_value(_SECTION, _SDFGI_KEY, _sdfgi)
	config.set_value(_SECTION, _FSR_SCALING_KEY, _fsr_scaling)
	config.set_value(_SECTION, _MESH_LOD_KEY, _mesh_lod)
	config.set_value(_SECTION, _CAMERA_FOV_KEY, _camera_fov);
	config.set_value(_SECTION, _BRIGHTNESS_KEY, _brightness)
	config.set_value(_SECTION, _CONTRAST_KEY, _contrast)
	config.set_value(_SECTION, _SATURATION_KEY, _saturation)
	config.set_value(_SECTION, _FPS_KEY, _fps);
	config.set_value(_SECTION, _VRS_KEY, _vrs);
	
	config.save(path)
