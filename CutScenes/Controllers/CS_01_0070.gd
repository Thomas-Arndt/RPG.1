extends "res://CutScenes/Controllers/CutSceneController.gd"

const npc_scene = preload("res://NPC/NPC.tscn")
const quest_0060 = preload("res://QuestSystem/Quests/MQ_01_0060.tscn")
const quest_0070 = preload("res://QuestSystem/Quests/MQ_01_0070.tscn")

var _player_pos: Vector2
var _hanna_node = null

func package_choreography():
	var quest = QuestSystem.find_by_scene(quest_0060)
	if quest == null or quest.get_parent() != QuestSystem.delivered_quests:
		_abort()
		return

	_player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})

	c_enter("player", _player_pos)
	c_wait(0.5)

	# Player reacts
	c_emote("player", "exclamation", "show")
	c_custom("PLAYER_HOP")
	c_wait(0.5)
	c_emote("player", "exclamation", "hide")

	# Hanna runs in from west
	c_custom("SPAWN_HANNA")
	c_npc_run_to("hanna", _player_pos + Vector2(-24, 0), 0.8)
	c_face_direction("hanna", Vector2(1, 0))
	c_wait(0.2)

	c_dialogue([
		"Please, you have to help me!",
		"My friend Wren went out foraging hours ago and hasn't come back.",
		"They headed south into the deep woods. I told them not to go alone...",
		"With all these creatures around, I'm terrified something happened.",
		"I'd go myself but I'm no good in a fight. Please, can you look for them?"
	], "Hanna")

	# Hanna runs east offscreen
	c_custom("HANNA_RUN_OFF")
	c_wait(0.8)

	# Fabio appears
	register_actor("fabio", {"is_fabio": true})
	c_enter("fabio", _player_pos + Vector2(20, 10))
	c_wait(0.3)

	c_dialogue([
		"That was quite urgent.",
		"The southern forest is dense and void creature activity has been high in that area.",
		"Should we assist in the search?"
	], "Fabio")

	c_give_quest(quest_0070, "")

	c_exit("fabio")
	c_release_player()
	c_release("player")

func _abort():
	var trigger = get_parent().get_parent()
	trigger.triggered = false
	trigger.release_player()

func custom_actions(action_name, args):
	match action_name:
		"SPAWN_HANNA":
			_hanna_node = npc_scene.instance()
			_hanna_node.skin_tone = 1
			_hanna_node.hair_style = 2
			_hanna_node.hair_color = 3
			_hanna_node.chest_color = 6
			_hanna_node.legs_color = 11
			_hanna_node.foot_color = 3
			_hanna_node.is_stationary = true
			var spawn_pos = Vector2(_player_pos.x - 200, _player_pos.y)
			_hanna_node.global_position = spawn_pos
			get_tree().get_nodes_in_group("Mobs")[0].add_child(_hanna_node)
			actors["hanna"] = _hanna_node
			active_actor_name = "hanna"
			actor = _hanna_node
			_hanna_node.state_machine_pause()
			run_cut_scene()
		"PLAYER_HOP":
			is_acting = true
			var player = actors["player"]
			var start_pos = player.global_position
			var hop_tween = Tween.new()
			add_child(hop_tween)
			hop_tween.interpolate_property(player, "global_position",
				start_pos, start_pos + Vector2(0, -8), 0.15,
				Tween.TRANS_CUBIC, Tween.EASE_OUT)
			hop_tween.interpolate_property(player, "global_position",
				start_pos + Vector2(0, -8), start_pos, 0.15,
				Tween.TRANS_CUBIC, Tween.EASE_IN, 0.15)
			hop_tween.connect("tween_all_completed", self, "_on_hop_done", [hop_tween])
			hop_tween.start()
		"HANNA_RUN_OFF":
			active_actor_name = "hanna"
			actor = _hanna_node
			var dest = Vector2(_hanna_node.global_position.x + 250, _hanna_node.global_position.y)
			npc_run_to(dest, 1.0)

func _on_hop_done(hop_tween):
	hop_tween.queue_free()
	is_acting = false
	run_cut_scene()
