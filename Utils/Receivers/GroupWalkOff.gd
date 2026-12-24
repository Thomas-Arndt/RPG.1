extends Node
class_name GroupWalkOff

export var quest_reference: PackedScene
export var walk_direction: Vector2 = Vector2(0, -1)
export var walk_distance: float = 200.0
export var walk_duration: float = 3.0
export var stagger_delay: float = 0.4

func _ready():
	if quest_reference == null:
		return
	var quest = QuestSystem.find_by_scene(quest_reference)
	if quest != null:
		quest.connect("delivered", self, "_on_quest_delivered")

func _on_quest_delivered():
	UI.TextBox.connect("finished", self, "_on_textbox_closed", [], CONNECT_ONESHOT)

func _on_textbox_closed():
	var parent = get_parent()
	var delay = 0.0
	for child in parent.get_children():
		if child is KinematicBody2D:
			_walk_npc_delayed(child, delay)
			delay += stagger_delay
	yield(get_tree().create_timer(walk_duration + delay + 0.5), "timeout")
	parent.visible = false

func _walk_npc_delayed(npc, delay: float):
	if delay > 0.0:
		yield(get_tree().create_timer(delay), "timeout")
	_walk_npc(npc)

func _walk_npc(npc):
	if "is_stationary" in npc:
		npc.is_stationary = false
	var dir = walk_direction.normalized()
	if npc.get("anim_tree"):
		npc.anim_tree.set("parameters/walk/blend_position", dir)
	if npc.get("anim_state"):
		npc.anim_state.travel("walk")
	var dest = npc.global_position + walk_direction * walk_distance
	var tween = Tween.new()
	npc.add_child(tween)
	tween.interpolate_property(npc, "global_position", npc.global_position, dest, walk_duration, Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.start()
