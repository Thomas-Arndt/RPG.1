extends "res://CutScenes/Controllers/CutSceneController.gd"

const bat_scene = preload("res://Enemies/Bat.tscn")
const void_blob_scene = preload("res://Enemies/VoidBlob.tscn")
const quest_0050 = preload("res://QuestSystem/Quests/MQ_01_0050.tscn")
const quest_0060 = preload("res://QuestSystem/Quests/MQ_01_0060.tscn")

var _player_pos: Vector2
var _tova_node = null

var mob_spawns = [
	{"scene": "bat", "pos": Vector2(610, -1060)},
	{"scene": "bat", "pos": Vector2(730, -1040)},
	{"scene": "bat", "pos": Vector2(650, -950)},
	{"scene": "bat", "pos": Vector2(710, -930)},
	{"scene": "bat", "pos": Vector2(680, -990)},
	{"scene": "blob", "pos": Vector2(640, -1000)},
	{"scene": "blob", "pos": Vector2(720, -980)},
]

func package_choreography():
	var quest = QuestSystem.find_by_scene(quest_0050)
	if quest == null:
		_abort()
		return
	var container = quest.get_parent()
	if container != QuestSystem.active_quests and container != QuestSystem.completed_quests:
		_abort()
		return

	_player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	_tova_node = get_tree().get_nodes_in_group("World")[0].get_node("YSort/NPCs/RoadClearingGroup/Tova")
	if _tova_node == null:
		_abort()
		return

	register_actor("player", {"is_player": true})
	register_actor("tova", {"path": _tova_node.get_path()})

	c_enter("player", _player_pos)
	c_enter("tova", _tova_node.global_position)
	c_wait(1.2)

	# Pan to mob area and spawn creatures
	c_camera_pan_to(Vector2(675, -990), 0.8)
	c_wait(0.5)

	for i in range(mob_spawns.size()):
		c_custom("SPAWN_MOB", [i])
		c_wait(0.3)

	c_wait(0.8)

	# Follow Tova — she reacts
	c_camera_follow("tova")
	c_wait(0.3)
	c_custom("TOVA_HOP")
	c_wait(0.5)

	# Tova runs to player — camera follows automatically
	var tova_dest = _player_pos + Vector2(-15, 24)
	c_npc_run_to("tova", tova_dest, 0.7)
	c_wait(0.2)

	# Face north toward the player
	c_face_direction("tova", Vector2(0, -1))

	# Return camera to player
	c_camera_return()
	c_wait(0.2)

	# Deliver MQ_01_0050
	c_deliver_quest(quest_0050, "Tova")
	c_wait(0.2)

	# Tova asks for help
	c_dialogue([
		"Wait! You there!",
		"We saw what you did with those creatures back in town. You can really handle yourself!",
		"The road south is completely blocked by more of them. We've been stuck here for days.",
		"Our group was heading to the market when they swarmed in. We can't get through.",
		"If you could clear them out, you'd be doing all of us a huge favor."
	], "Tova")

	# Give MQ_01_0060
	c_give_quest(quest_0060, "Tova")
	c_wait(0.3)

	c_custom("TOVA_EMOTE_HIDE")
	c_release_player()
	c_release("player")
	c_release("tova")

func _on_tova_hop_done(hop_tween):
	if hop_tween != null:
		hop_tween.queue_free()
	is_acting = false
	run_cut_scene()

func _abort():
	var trigger = get_parent().get_parent()
	trigger.triggered = false
	trigger.release_player()

func _get_slay_objectives() -> Array:
	var quest = QuestSystem.find_by_scene(quest_0060)
	if quest == null:
		return []
	var objectives = []
	for obj in quest.get_objectives():
		if obj is QuestSlayObjective:
			objectives.append(obj)
	return objectives

func custom_actions(action_name, args):
	match action_name:
		"SPAWN_MOB":
			var idx = int(args[0])
			var spawn = mob_spawns[idx]
			var mob
			if spawn.scene == "bat":
				mob = bat_scene.instance()
			else:
				mob = void_blob_scene.instance()
			mob.global_position = spawn.pos
			var mobs = get_tree().get_nodes_in_group("World")[0].get_node("YSort/MobileEnemies")
			mobs.add_child(mob)
			for objective in _get_slay_objectives():
				if not objective.completed and mob.filename == objective.target_to_slay.resource_path:
					mob.connect("died", objective, "_on_enemy_died")
			run_cut_scene()
		"TOVA_HOP":
			is_acting = true
			var excl = exclamation.instance()
			_tova_node.add_child(excl)
			excl.position.y -= 32
			var start_pos = _tova_node.global_position
			var hop_tween = Tween.new()
			_tova_node.add_child(hop_tween)
			hop_tween.interpolate_property(_tova_node, "global_position", start_pos, start_pos + Vector2(0, -8), 0.15, Tween.TRANS_CUBIC, Tween.EASE_OUT)
			hop_tween.interpolate_property(_tova_node, "global_position", start_pos + Vector2(0, -8), start_pos, 0.15, Tween.TRANS_CUBIC, Tween.EASE_IN, 0.15)
			hop_tween.connect("tween_all_completed", self, "_on_tova_hop_done", [hop_tween])
			hop_tween.start()
		"TOVA_EMOTE_HIDE":
			var excl_node = _tova_node.get_node_or_null("Exclamation")
			if excl_node:
				excl_node.queue_free()
			run_cut_scene()
