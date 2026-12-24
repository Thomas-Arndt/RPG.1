extends Node2D

signal finished
signal release_player

export (bool) var actor_is_player = false
export (bool) var actor_is_fabio = false
export (PackedScene) var actor_reference = null
export (NodePath) var actor_path = null

var actors : Dictionary = {}
var actor_configs : Dictionary = {}
var active_actor_name : String = ""
var actor : Node2D = null

var choreography : Array = []
var scene_started = false
var is_acting = false
var is_speaking = false
var emote = null
var displacement : Vector2
var hop_start_pos : Vector2
var _npc_running : bool = false
var _camera_runner = null

const exclamation = preload("res://Effects/Emotes/Exclamation.tscn")
const question = preload("res://Effects/Emotes/Question.tscn")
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
	SET_CAMERA_POSITION,
	NPC_RUN_TO,
	FACE_DIRECTION,
	CAMERA_FOLLOW,
	CAMERA_PAN_TO,
	CAMERA_RETURN
}

func _ready():
	UI.TextBox.connect("finished", self, "dialogue_complete")

# --- Multi-actor registration ---

func register_actor(actor_name: String, config: Dictionary):
	actor_configs[actor_name] = config

func register_actor_from_exports(actor_name: String = "default"):
	var config = {}
	if actor_reference != null:
		config = {"reference": actor_reference}
	elif actor_path != null:
		config = {"path": actor_path}
	elif actor_is_player:
		config = {"is_player": true}
	elif actor_is_fabio:
		config = {"is_fabio": true}
	register_actor(actor_name, config)

func set_active_actor(name: String):
	active_actor_name = name
	actor = actors.get(name, null)

func _auto_register_from_exports():
	if not actor_configs.empty():
		return
	var config = {}
	if actor_is_player:
		config = {"is_player": true}
	elif actor_is_fabio:
		config = {"is_fabio": true}
	elif actor_reference != null:
		config = {"reference": actor_reference}
	elif actor_path != null:
		config = {"path": actor_path}
	if not config.empty():
		register_actor("default", config)
		active_actor_name = "default"

# --- Builder methods ---

func c_enter(actor_name: String, pos: Vector2):
	choreography.append({"action": ENTER, "actor": actor_name, "position": pos})

func c_move_to(actor_name: String, dest: Vector2, duration: float, animation: String):
	choreography.append({"action": MOVE_TO, "actor": actor_name, "destination": dest, "duration": duration, "animation": animation})

func c_seek_player(actor_name: String, start: Vector2, distance: int, duration: float, animation: String):
	choreography.append({"action": SEEK_PLAYER, "actor": actor_name, "start": start, "distance": distance, "duration": duration, "animation": animation})

func c_exit(actor_name: String):
	choreography.append({"action": EXIT, "actor": actor_name})

func c_dialogue(text: Array, speaker: String):
	choreography.append({"action": DIALOGUE, "text": text, "speaker": speaker})

func c_wait(duration: float):
	choreography.append({"action": WAIT, "duration": duration})

func c_release(actor_name: String):
	choreography.append({"action": RELEASE_ACTOR, "actor": actor_name})

func c_release_player():
	choreography.append({"action": RELEASE_PLAYER})

func c_visible_on(actor_name: String):
	choreography.append({"action": VISIBLE_ON, "actor": actor_name})

func c_visible_off(actor_name: String):
	choreography.append({"action": VISIBLE_OFF, "actor": actor_name})

func c_delete(actor_name: String):
	choreography.append({"action": DELETE_ACTOR, "actor": actor_name})

func c_pause_for_dialogue():
	choreography.append({"action": PAUSE_FOR_DIALOGUE})

func c_emote(actor_name: String, type: String, action: String):
	choreography.append({"action": EMOTE, "actor": actor_name, "type": type, "emote_action": action})

func c_move_camera(actor_name: String, location: Vector2, duration: float):
	choreography.append({"action": MOVE_CAMERA, "actor": actor_name, "location": location, "duration": duration})

func c_return_camera(duration: float):
	choreography.append({"action": RETURN_CAMERA, "duration": duration})

func c_give_quest(quest: PackedScene, speaker: String):
	choreography.append({"action": GIVE_QUEST, "quest": quest, "speaker": speaker})

func c_deliver_quest(quest: PackedScene, speaker: String):
	choreography.append({"action": DELIVER_QUEST, "quest": quest, "speaker": speaker})

func c_hop_up(actor_name: String, height: float = 11.0, duration: float = 0.2):
	choreography.append({"action": HOP_UP, "actor": actor_name, "height": height, "duration": duration})

func c_hop_down(actor_name: String, duration: float = 0.2):
	choreography.append({"action": HOP_DOWN, "actor": actor_name, "duration": duration})

func c_flip_sprite(actor_name: String, direction):
	choreography.append({"action": FLIP_SPRITE, "actor": actor_name, "direction": direction})

func c_screen_shake(duration = -1, intensity = 15, frequency = 5, offset = 0):
	choreography.append({"action": SCREEN_SHAKE, "duration": duration, "intensity": intensity, "frequency": frequency, "offset": offset})

func c_stop_screen_shake():
	choreography.append({"action": STOP_SCREEN_SHAKE})

func c_close_backpack():
	choreography.append({"action": CLOSE_BACKPACK})

func c_open_portal(actor_name: String):
	choreography.append({"action": OPEN_PORTAL, "actor": actor_name})

func c_close_portal(actor_name: String):
	choreography.append({"action": CLOSE_PORTAL, "actor": actor_name})

func c_toggle_camera_smoothing():
	choreography.append({"action": TOGGLE_CAMERA_SMOOTHING})

func c_set_camera_position(pos: Vector2):
	choreography.append({"action": SET_CAMERA_POSITION, "position": pos})

func c_npc_run_to(actor_name: String, dest: Vector2, duration: float):
	choreography.append({"action": NPC_RUN_TO, "actor": actor_name, "destination": dest, "duration": duration})

func c_face_direction(actor_name: String, direction: Vector2):
	choreography.append({"action": FACE_DIRECTION, "actor": actor_name, "direction": direction})

func c_camera_follow(actor_name: String):
	choreography.append({"action": CAMERA_FOLLOW, "actor": actor_name})

func c_camera_pan_to(target: Vector2, duration: float):
	choreography.append({"action": CAMERA_PAN_TO, "target": target, "duration": duration})

func c_camera_pan_to_actor(actor_name: String, duration: float):
	choreography.append({"action": CAMERA_PAN_TO, "actor": actor_name, "duration": duration})

func c_camera_return(duration: float = 0.0):
	choreography.append({"action": CAMERA_RETURN, "duration": duration})

func c_custom(action_name: String, args: Array = []):
	choreography.append({"action": CUSTOM, "name": action_name, "args": args})

# --- Dispatcher ---

func run_cut_scene():
	if len(choreography) > 0 and not is_acting:
		_auto_register_from_exports()
		var step = choreography.pop_front()
		if step is Array:
			_dispatch_array(step)
		else:
			_dispatch_dict(step)
	else:
		cut_scene_finished()

func _dispatch_array(action: Array):
	set_active_actor(active_actor_name if active_actor_name != "" else "default")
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

func _dispatch_dict(step: Dictionary):
	if step.has("actor"):
		set_active_actor(step["actor"])
	match step["action"]:
		ENTER:
			enter_actor_by_name(step["actor"], step["position"])
		MOVE_TO:
			move_actor_to(step["destination"], step["duration"], step["animation"])
		SEEK_PLAYER:
			seek_player(step["start"], step["distance"], step["duration"], step["animation"])
		EXIT:
			exit_actor()
		DIALOGUE:
			start_dialogue(step["text"], step["speaker"])
		WAIT:
			start_timer(step["duration"])
		RELEASE_ACTOR:
			release_actor()
		RELEASE_PLAYER:
			release_player()
		VISIBLE_ON:
			toggle_visible_on()
		VISIBLE_OFF:
			toggle_visible_off()
		CUSTOM:
			custom_actions(step["name"], step.get("args", []))
		DELETE_ACTOR:
			delete_actor()
		PAUSE_FOR_DIALOGUE:
			pause_for_dialogue()
		EMOTE:
			emote(step["type"], step["emote_action"])
		MOVE_CAMERA:
			set_displacement("set", step["location"])
			move_camera(step["duration"])
		RETURN_CAMERA:
			set_displacement("return")
			move_camera(step["duration"])
		GIVE_QUEST:
			give_quest(step["quest"], step["speaker"])
		DELIVER_QUEST:
			deliver_quest(step["quest"], step["speaker"])
		HOP_UP:
			hop_up(step.get("height", 11.0), step.get("duration", 0.2))
		HOP_DOWN:
			hop_down(step.get("duration", 0.2))
		FLIP_SPRITE:
			flip_actor_sprite(step["direction"])
		SCREEN_SHAKE:
			start_screen_shake(step.get("duration", -1), step.get("intensity", 15), step.get("frequency", 5), step.get("offset", 0))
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
			set_camera_position(step["position"])
		NPC_RUN_TO:
			npc_run_to(step["destination"], step["duration"])
		FACE_DIRECTION:
			face_direction(step["direction"])
		CAMERA_FOLLOW:
			camera_follow_actor()
		CAMERA_PAN_TO:
			if step.has("target"):
				camera_pan_to(step["target"], step["duration"])
			else:
				camera_pan_to(actor.global_position, step["duration"])
		CAMERA_RETURN:
			camera_return(step.get("duration", 0.0))

# --- Actor lifecycle ---

func enter_actor(pos: Vector2) -> void:
	enter_actor_by_name(active_actor_name if active_actor_name != "" else "default", pos)

func enter_actor_by_name(actor_name: String, pos: Vector2) -> void:
	var config = actor_configs.get(actor_name, {})
	var new_actor = null
	if config.get("reference") != null:
		new_actor = config["reference"].instance()
		new_actor.global_position = pos
		get_tree().get_nodes_in_group("Mobs")[0].add_child(new_actor)
	elif config.get("path") != null:
		new_actor = get_node(config["path"])
		new_actor.visible = true
	elif config.get("is_player", false):
		new_actor = get_tree().get_nodes_in_group("Player")[0]
	elif config.get("is_fabio", false):
		new_actor = fabio.instance()
		new_actor.global_position = pos
		get_tree().get_nodes_in_group("Mobs")[0].add_child(new_actor)
	actors[actor_name] = new_actor
	active_actor_name = actor_name
	actor = new_actor
	if new_actor != null and new_actor.has_method("state_machine_pause"):
		new_actor.state_machine_pause()
	run_cut_scene()

func exit_actor():
	actor.get_parent().remove_child(actor)
	actor.queue_free()
	actors.erase(active_actor_name)
	actor = null
	run_cut_scene()

func release_actor():
	actor.position = actor.global_position
	if actor.has_method("state_machine_run"):
		actor.state_machine_run()
	actors.erase(active_actor_name)
	actor = null
	run_cut_scene()

func delete_actor():
	actor.queue_free()
	actors.erase(active_actor_name)
	actor = null
	run_cut_scene()

# --- Movement ---

func move_actor_to(destination: Vector2, duration: float, move_animation_name: String):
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

func npc_run_to(destination: Vector2, duration: float):
	_npc_running = true
	var dir = (destination - actor.global_position).normalized()
	if actor.get("anim_tree"):
		actor.anim_tree.set("parameters/walk/blend_position", dir)
	if actor.get("anim_state"):
		actor.anim_state.travel("walk")
	if actor.get("anim_player"):
		actor.anim_player.playback_speed = 1.8
	tween.interpolate_property(actor, "global_position", actor.global_position, destination, duration, Tween.TRANS_LINEAR, Tween.EASE_IN)
	is_acting = true
	tween.start()

func face_direction(direction: Vector2):
	if actor.get("anim_tree"):
		actor.anim_tree.set("parameters/idle/blend_position", direction)
		actor.anim_tree.set("parameters/walk/blend_position", direction)
	if actor.get("anim_state"):
		actor.anim_state.travel("idle")
	run_cut_scene()

# --- Dialogue & Timing ---

func start_timer(duration: float):
	is_acting = true
	timer.start(duration)

func start_dialogue(text_array, speaker):
	is_acting = true
	is_speaking = true
	UI.TextBox.queue_text(text_array, speaker)

func dialogue_complete():
	if is_speaking:
		is_speaking = false
		is_acting = false
		run_cut_scene()

func pause_for_dialogue():
	is_acting = true
	is_speaking = true

# --- Quests ---

func give_quest(quest_reference: PackedScene, speaker_name: String):
	var quest = QuestSystem.find_by_scene(quest_reference)
	if QuestSystem.find_available(quest) and UI.TextBox.complete:
		is_acting = true
		is_speaking = true
		QuestSystem.start(quest)
		UI.TextBox.queue_text(quest.startText, speaker_name)

func deliver_quest(quest_reference: PackedScene, speaker_name: String):
	var quest = QuestSystem.find_by_scene(quest_reference)
	is_acting = true
	is_speaking = true
	QuestSystem.deliver(quest)
	UI.TextBox.queue_text(quest.deliverText, speaker_name)

# --- Visibility ---

func toggle_visible_on():
	actor.visible = true
	run_cut_scene()

func toggle_visible_off():
	actor.visible = false
	run_cut_scene()

# --- Effects ---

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
			if action == "show":
				emote = question.instance()
				actor.add_child(emote)
				emote.position.y -= 32
				run_cut_scene()
			elif action == "hide":
				if emote != null:
					emote.queue_free()
					run_cut_scene()

func hop_up(height = 11.0, duration = 0.2):
	if actor and actor.get("sprite"):
		hop_start_pos = actor.sprite.position
		var target = hop_start_pos + Vector2(0, -height)
		tween.interpolate_property(actor.sprite, "position", hop_start_pos, target, duration, Tween.TRANS_CUBIC, Tween.EASE_OUT)
		is_acting = true
		tween.start()
	else:
		run_cut_scene()

func hop_down(duration = 0.2):
	if actor and actor.get("sprite"):
		tween.interpolate_property(actor.sprite, "position", actor.sprite.position, hop_start_pos, duration, Tween.TRANS_CUBIC, Tween.EASE_IN)
		is_acting = true
		tween.start()
	else:
		run_cut_scene()

func flip_actor_sprite(direction):
	if actor and actor.has_method("flip_sprite"):
		actor.flip_sprite(direction)
	run_cut_scene()

# --- Camera ---

func get_camera() -> Camera2D:
	return get_tree().get_nodes_in_group("World")[0].get_node("Camera2D")

func get_remote_transform() -> RemoteTransform2D:
	return get_tree().get_nodes_in_group("Player")[0].get_node("RemoteTransform2D")

func _get_camera_runner():
	if _camera_runner == null:
		_camera_runner = CameraRunner.new()
		_camera_runner._camera = get_camera()
		_camera_runner.global_position = get_camera().get_camera_screen_center()
		get_tree().get_nodes_in_group("World")[0].add_child(_camera_runner)
		_camera_runner.connect("pan_completed", self, "_on_camera_pan_completed")
		get_remote_transform().update_position = false
	return _camera_runner

func _cleanup_camera_runner():
	if _camera_runner != null:
		_camera_runner.release()
		var player = get_tree().get_nodes_in_group("Player")[0]
		get_camera().global_position = player.global_position
		get_remote_transform().update_position = true
		_camera_runner.queue_free()
		_camera_runner = null

func camera_follow_actor():
	var runner = _get_camera_runner()
	runner.follow(actor)
	run_cut_scene()

func camera_pan_to(target: Vector2, duration: float):
	var runner = _get_camera_runner()
	runner.pan_to(target, duration)
	is_acting = true

var _camera_returning: bool = false

func camera_return(duration: float = 0.0):
	var player = get_tree().get_nodes_in_group("Player")[0]
	if duration > 0.0:
		_camera_returning = true
		var runner = _get_camera_runner()
		runner.pan_to(player.global_position, duration)
		is_acting = true
	else:
		_cleanup_camera_runner()
		run_cut_scene()

func _on_camera_pan_completed():
	if _camera_returning:
		_camera_returning = false
		_cleanup_camera_runner()
	is_acting = false
	run_cut_scene()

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

func toggle_camera_smoothing():
	var camera = get_camera()
	camera.set_enable_follow_smoothing(!camera.smoothing_enabled)
	run_cut_scene()

func set_camera_position(pos: Vector2):
	get_remote_transform().position = pos
	run_cut_scene()

func start_screen_shake(duration = -1, intensity = 15, frequency = 5, offset = 0):
	SignalBus.emit_signal("screen_shake", duration, intensity, frequency, offset)
	run_cut_scene()

func stop_screen_shake():
	SignalBus.emit_signal("stop_camera_effect", "screen_shake")
	run_cut_scene()

# --- UI ---

func close_backpack():
	UI.Backpack.toggle_backpack()
	if actor and actor.get("is_running") != null:
		actor.is_running = !UI.Backpack.state
	run_cut_scene()

# --- Portal ---

func open_portal():
	if actor and actor.has_method("open_and_hold"):
		actor.open_and_hold()
	run_cut_scene()

func close_portal():
	if actor and actor.has_method("close"):
		actor.close()
	run_cut_scene()

# --- Lifecycle ---

func cut_scene_finished():
	_cleanup_camera_runner()
	SaveManager.mark_dirty("scene")
	SaveManager.mark_dirty("quest_system")
	emit_signal("finished")

func release_player():
	emit_signal("release_player")
	run_cut_scene()

# --- Signal handlers ---

func _on_Tween_tween_all_completed():
	if is_acting:
		if _npc_running and actor != null:
			if actor.get("anim_player"):
				actor.anim_player.playback_speed = 1.0
			if actor.get("anim_state"):
				actor.anim_state.travel("idle")
			_npc_running = false
		elif actor != null:
			for child in actor.get_children():
				if child is AnimationPlayer:
					if not actor == null and actor.anim_player.has_animation("idle"):
						actor.anim_player.play("idle")
		is_acting = false
		run_cut_scene()

func _on_Timer_timeout():
	is_acting = false
	run_cut_scene()

# --- Extension points ---

func package_choreography():
	pass

func custom_actions(action_name, args):
	pass
