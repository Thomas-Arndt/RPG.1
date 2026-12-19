extends Node2D

signal finished
signal release_player

export (bool) var actor_is_player = false
export (bool) var actor_is_fabio = false
export (PackedScene) var actor_reference = null
export (NodePath) var actor_path = null

var actor : Node2D = null
var choreography : Array = []
var scene_started = false
var is_acting = false
var is_speaking = false
var emote = null
var displacement : Vector2
var hop_start_pos : Vector2

const exclamation = preload("res://Effects/Emotes/Exclamation.tscn")
const fabio = preload("res://Player/Fabio.tscn")

onready var tween : Tween = $Tween
onready var timer = $Timer

enum {
	ENTER,
	MOVE_TO,
	SEEK_PLAYER,
	EXIT,
	DIALOGUE,
	WAIT,
	RELEASE_ACTOR,
	RELEASE_PLAYER,
	VISIBLE_OFF,
	VISIBLE_ON,
	CUSTOM,
	DELETE_ACTOR,
	PAUSE_FOR_DIALOGUE,
	EMOTE,
	MOVE_CAMERA,
	RETURN_CAMERA,
	GIVE_QUEST,
	DELIVER_QUEST,
	HOP_UP,
	HOP_DOWN,
	FLIP_SPRITE,
	SCREEN_SHAKE,
	STOP_SCREEN_SHAKE,
	CLOSE_BACKPACK,
	OPEN_PORTAL,
	CLOSE_PORTAL,
	TOGGLE_CAMERA_SMOOTHING,
	SET_CAMERA_POSITION
}

func _ready():
	assert(not(actor_is_player and actor_is_fabio))
	UI.TextBox.connect("finished", self, "dialogue_complete")

func run_cut_scene():
	if len(choreography) > 0 and not is_acting:
		var action = choreography.pop_front()
		match action[0]:
			ENTER:
				enter_actor(action[1])
			MOVE_TO:
				move_actor_to(action[1], action[2], action[3])
			SEEK_PLAYER:
				seek_player(action[1], action[2], action[3], action[4])
			EXIT:
				exit_actor()
			DIALOGUE:
				start_dialogue(action[1], action[2])
			WAIT:
				start_timer(action[1])
			RELEASE_ACTOR:
				release_actor()
			RELEASE_PLAYER:
				release_player()
			VISIBLE_ON:
				toggle_visible_on()
			VISIBLE_OFF:
				toggle_visible_off()	
			CUSTOM:
				custom_actions(action[1], action[2])
			DELETE_ACTOR:
				delete_actor()
			PAUSE_FOR_DIALOGUE:
				pause_for_dialogue()
			EMOTE:
				emote(action[1], action[2])
			MOVE_CAMERA:
				set_displacement("set", action[1])
				move_camera(action[2])
			RETURN_CAMERA:
				set_displacement("return")
				move_camera(action[1])
			GIVE_QUEST:
				give_quest(action[1], action[2])
			DELIVER_QUEST:
				deliver_quest(action[1], action[2])
			HOP_UP:
				if len(action) > 1:
					hop_up(action[1])
				else:
					hop_up()
			HOP_DOWN:
				hop_down()
			FLIP_SPRITE:
				flip_actor_sprite(action[1])
			SCREEN_SHAKE:
				if len(action) > 1:
					start_screen_shake(action[1], action[2], action[3], action[4])
				else:
					start_screen_shake()
			STOP_SCREEN_SHAKE:
				stop_screen_shake()
			CLOSE_BACKPACK:
				close_backpack()
			OPEN_PORTAL:
				open_portal()
			CLOSE_PORTAL:
				close_portal()
			TOGGLE_CAMERA_SMOOTHING:
				toggle_camera_smoothing()
			SET_CAMERA_POSITION:
				set_camera_position(action[1])

	else:
		cut_scene_finished()

func enter_actor(pos : Vector2) -> void:
	if actor_reference != null:
		actor = null
		actor = actor_reference.instance()
		actor.global_position = pos
		get_tree().get_nodes_in_group("Mobs")[0].add_child(actor)
	elif actor_path != null:
		actor = get_node(actor_path)
		toggle_visible_on()
	elif actor_is_player:
		actor = get_tree().get_nodes_in_group("Player")[0]
	elif actor_is_fabio:
		actor = null
		actor = fabio.instance()
		actor.global_position = pos
		get_tree().get_nodes_in_group("Mobs")[0].add_child(actor)
	if actor != null and actor.has_method("state_machine_pause"):
		actor.state_machine_pause()
	run_cut_scene()

func move_actor_to(destination : Vector2, duration: float, move_animation_name: String):
	if actor.anim_player:
		actor.anim_player.play(move_animation_name)
	if actor.has_method("flip_sprite"):
		actor.flip_sprite(destination.x - global_position.x)
	tween.interpolate_property(actor, "global_position", actor.global_position, destination, duration, Tween.TRANS_LINEAR, Tween.EASE_IN)
	is_acting = true
	tween.start()

func seek_player(start_position: Vector2, distance: int, duration: float, move_animation_name: String):
	var destination = start_position.move_toward(get_tree().get_nodes_in_group("Player")[0].position, distance)
	if actor.anim_player:
		actor.anim_player.play(move_animation_name)
	if actor.has_method("flip_sprite"):
		actor.flip_sprite(destination.x - global_position.x)
	tween.interpolate_property(actor, "global_position", actor.global_position, destination, duration, Tween.TRANS_LINEAR, Tween.EASE_IN)
	is_acting = true
	tween.start()

func exit_actor():
	actor.get_parent().remove_child(actor)
	actor.queue_free()
	run_cut_scene()
	
func release_actor():
	actor.position = actor.global_position
	if actor.has_method("state_machine_run"):
		actor.state_machine_run()
	actor = null
	run_cut_scene()

func delete_actor():
	actor.queue_free()
	actor = null
	run_cut_scene()
	
func start_timer(duration : float):
	is_acting = true
	timer.start(duration)

func start_dialogue(text_array, speaker):
	is_acting = true
	is_speaking = true
	UI.TextBox.queue_text(text_array, speaker)

func give_quest(quest_reference:PackedScene, speaker_name:String):
	var quest = QuestSystem.find_by_scene(quest_reference)
	if QuestSystem.find_available(quest) and UI.TextBox.complete:
		is_acting = true
		is_speaking = true
		QuestSystem.start(quest)
		UI.TextBox.queue_text(quest.startText, speaker_name)
		#yield(UI.TextBox, "finished")
	#run_cut_scene()

func deliver_quest(quest_reference:PackedScene, speaker_name:String):
	var quest = QuestSystem.find_by_scene(quest_reference)
	is_acting = true
	is_speaking = true
	QuestSystem.deliver(quest)
	UI.TextBox.queue_text(quest.deliverText, speaker_name)
	#run_cut_scene()

func toggle_visible_on():
	actor.visible = true
	run_cut_scene()

func toggle_visible_off():
	actor.visible = false
	run_cut_scene()
	
func cut_scene_finished():
	get_tree().get_nodes_in_group("World")[0].save_scene()
	QuestSystem.save_quest_progress()
	emit_signal("finished")

func release_player():
	emit_signal("release_player")
	run_cut_scene()

func emote(type, action):
	match type:
		"exclamation":
			if action == "show":
				emote = exclamation.instance()
				actor.add_child(emote)
				emote.position.y -= 32
				run_cut_scene()
			elif action == "hide":
				if emote != null:
					emote.queue_free()
					run_cut_scene()
		"question":
			pass

func set_displacement(mode, location = Vector2.ZERO):
	if mode == "set":
		displacement = (location - (actor.global_position)) * .75
	elif mode == "return":
		displacement = -displacement

func move_camera(duration):
	var player = get_tree().get_nodes_in_group("Player")[0]
	var remote_transform : RemoteTransform2D = player.get_node("RemoteTransform2D")
	tween.interpolate_property(remote_transform, "position", remote_transform.position, remote_transform.position + displacement, duration, Tween.TRANS_LINEAR, Tween.EASE_IN)
	is_acting = true
	tween.start()

func dialogue_complete():
	if is_speaking:
		is_speaking = false
		is_acting = false
		run_cut_scene()

func pause_for_dialogue():
	is_acting = true
	is_speaking = true

func _on_Tween_tween_all_completed():
	if is_acting:
		if actor != null:
			for child in actor.get_children():
				if child is AnimationPlayer:
					if not actor == null and actor.anim_player.has_animation("idle"):
						actor.anim_player.play("idle")
		#elif not actor == null and actor.anim_player.has_animation("idle_down"):
		#	actor.anim_player.play("idle_down")
		is_acting = false
		run_cut_scene()
	
func _on_Timer_timeout():
	is_acting = false
	run_cut_scene()

func get_camera() -> Camera2D:
	return get_tree().get_nodes_in_group("World")[0].get_node("Camera2D")

func get_remote_transform() -> RemoteTransform2D:
	return get_tree().get_nodes_in_group("Player")[0].get_node("RemoteTransform2D")

func start_screen_shake(duration = -1, intensity = 15, frequency = 5, offset = 0):
	SignalBus.emit_signal("screen_shake", duration, intensity, frequency, offset)
	run_cut_scene()

func stop_screen_shake():
	SignalBus.emit_signal("stop_camera_effect", "screen_shake")
	run_cut_scene()

func close_backpack():
	UI.Backpack.toggle_backpack()
	if actor and actor.get("is_running") != null:
		actor.is_running = !UI.Backpack.state
	run_cut_scene()

func open_portal():
	if actor and actor.has_method("open_and_hold"):
		actor.open_and_hold()
	run_cut_scene()

func close_portal():
	if actor and actor.has_method("close"):
		actor.close()
	run_cut_scene()

func toggle_camera_smoothing():
	var camera = get_camera()
	camera.set_enable_follow_smoothing(!camera.smoothing_enabled)
	run_cut_scene()

func set_camera_position(pos: Vector2):
	get_remote_transform().position = pos
	run_cut_scene()

func hop_up(height = 11.0):
	if actor and actor.get("sprite"):
		hop_start_pos = actor.sprite.position
		var target = hop_start_pos + Vector2(0, -height)
		tween.interpolate_property(actor.sprite, "position", hop_start_pos, target, 0.2, Tween.TRANS_CUBIC, Tween.EASE_OUT)
		is_acting = true
		tween.start()
	else:
		run_cut_scene()

func hop_down():
	if actor and actor.get("sprite"):
		tween.interpolate_property(actor.sprite, "position", actor.sprite.position, hop_start_pos, 0.2, Tween.TRANS_CUBIC, Tween.EASE_IN)
		is_acting = true
		tween.start()
	else:
		run_cut_scene()

func flip_actor_sprite(direction):
	if actor and actor.has_method("flip_sprite"):
		actor.flip_sprite(direction)
	run_cut_scene()

func package_choreography():
	pass

func custom_actions(action_name, args):
	pass
