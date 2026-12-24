extends Node2D
class_name CameraRunner

var _camera: Camera2D = null
var _follow_target: Node2D = null
var _tween: Tween = null

signal pan_completed

func _ready():
	_tween = Tween.new()
	add_child(_tween)
	_tween.connect("tween_all_completed", self, "_on_pan_done")

func _process(_delta):
	if _follow_target:
		global_position = _follow_target.global_position
	if _camera:
		_camera.global_position = global_position

func follow(target: Node2D):
	_tween.stop_all()
	_follow_target = target
	if target:
		global_position = target.global_position

func pan_to(target_pos: Vector2, duration: float):
	_follow_target = null
	_tween.stop_all()
	_tween.interpolate_property(self, "global_position", global_position, target_pos, duration, Tween.TRANS_CUBIC, Tween.EASE_IN_OUT)
	_tween.start()

func snap_to(pos: Vector2):
	_tween.stop_all()
	_follow_target = null
	global_position = pos

func release():
	_tween.stop_all()
	_follow_target = null

func is_panning() -> bool:
	return _tween.is_active()

func _on_pan_done():
	emit_signal("pan_completed")
