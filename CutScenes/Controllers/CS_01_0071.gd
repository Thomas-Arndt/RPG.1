extends "res://CutScenes/Controllers/CutSceneController.gd"

const quest_0070 = preload("res://QuestSystem/Quests/MQ_01_0070.tscn")
const quest_0080 = preload("res://QuestSystem/Quests/MQ_01_0080.tscn")

var _wren_node = null

func package_choreography():
	var quest = QuestSystem.find_by_scene(quest_0070)
	if quest == null or quest.get_parent() != QuestSystem.active_quests:
		_abort()
		return

	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	_wren_node = get_tree().get_nodes_in_group("World")[0].get_node("YSort/NPCs/Wren")
	if _wren_node == null:
		_abort()
		return

	register_actor("player", {"is_player": true})
	register_actor("wren", {"path": _wren_node.get_path()})

	c_enter("player", player_pos)
	c_enter("wren", _wren_node.global_position)

	c_dialogue([
		"Oh! Another person! I thought I'd be stuck out here forever.",
		"Those creatures had me cornered. I dropped my basket and everything.",
		"Thank you for finding me. Hanna must be worried sick."
	], "Wren")

	c_deliver_quest(quest_0070, "Wren")
	c_wait(0.3)

	c_dialogue([
		"You know, since you helped me out, let me show you something useful.",
		"See those red berries right there? They grow all over these woods.",
		"There are all kinds of things to gather out in the world. Herbs, berries, minerals...",
		"Each region has its own resources if you know where to look.",
		"Those red berries can be used to make a healing potion. Here, I'll give you the recipe."
	], "Wren")

	c_wait(0.3)

	register_actor("fabio", {"is_fabio": true})
	c_enter("fabio", player_pos + Vector2(20, 10))
	c_wait(0.3)

	c_dialogue([
		"Interesting. I can record that recipe and fabricate these items for you.",
		"My systems are still rebuilding, but basic fabrication is functional.",
		"As we travel, keep an eye out for other recipes. People, shops, even old chests may hold formulas I can learn.",
		"I will also restore my own internal recipes over time as my systems repair.",
		"Try gathering some of those berries and we will put the recipe to use."
	], "Fabio")

	c_custom("UNLOCK_CRAFTING")

	c_give_quest(quest_0080, "")

	c_exit("fabio")
	c_release_player()
	c_release("player")
	c_release("wren")

func _abort():
	var trigger = get_parent().get_parent()
	trigger.triggered = false
	trigger.release_player()

func custom_actions(action_name, _args):
	match action_name:
		"UNLOCK_CRAFTING":
			PlayerStats.crafting_unlocked = true
			SaveManager.mark_dirty("player_stats")
			run_cut_scene()
