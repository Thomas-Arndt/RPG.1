extends "res://CutScenes/Controllers/CutSceneController.gd"

const void_blob_scene = preload("res://Enemies/VoidBlob.tscn")
const quest_ref = preload("res://QuestSystem/Quests/MQ_01_0040.tscn")

var blob_positions = [
	Vector2(-350, -100),
	Vector2(-300, 30),
	Vector2(-80, 10),
	Vector2(140, 10),
	Vector2(-150, 170),
]

func package_choreography():
	var quest = QuestSystem.active_quests.find(quest_ref.instance())
	if quest == null:
		var trigger = get_parent().get_parent()
		trigger.triggered = false
		trigger.release_player()
		return

	register_actor("player", {"is_player": true})

	c_enter("player", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_wait(0.3)

	c_screen_shake(0.8, 10, 4)
	c_dialogue(["What's happening?!"], WorldStats.player_name)
	c_stop_screen_shake()

	c_wait(0.3)

	for i in range(5):
		c_camera_pan_to(blob_positions[i], 0.5)
		c_wait(0.2)
		c_custom("SPAWN_BLOB", [i])
		c_wait(0.6)

	c_camera_return(0.8)
	c_wait(0.5)

	c_dialogue(["Those creatures are attacking the village! Please, you have to help us!"], "Elder Brynn")

	c_release_player()
	c_release("player")

func _get_slay_objective():
	var quest = QuestSystem.find_by_scene(quest_ref)
	if quest == null:
		return null
	for obj in quest.get_objectives():
		if obj is QuestSlayObjective:
			return obj
	return null

func custom_actions(action_name, args):
	match action_name:
		"SPAWN_BLOB":
			var idx = int(args[0])
			var blob = void_blob_scene.instance()
			blob.global_position = blob_positions[idx]
			var mobs = get_tree().get_nodes_in_group("World")[0].get_node("YSort/MobileEnemies")
			mobs.add_child(blob)
			var objective = _get_slay_objective()
			if objective:
				blob.connect("died", objective, "_on_enemy_died")
			run_cut_scene()
