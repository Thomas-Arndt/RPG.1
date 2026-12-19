extends "res://CutScenes/Controllers/CutSceneController.gd"

var pickaxe_recipe = preload("res://Crafting/Recipes/Tools/IronPickaxe.tres")

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_wait(1.5)
	c_dialogue(["Bzzzt bzzzt bzzzt..."], "Fabio")
	c_wait(0.4)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.3)
	c_dialogue([
		"Hey there! I couldn't help but hear that you require a hand-held excavation device.",
		"As it just so happens, my self-repair systems have just restored the schematics for an iron pickaxe.",
		"That is just one of the many useful tools that are awaiting recovery from my databanks.",
		"If you can locate two iron bars and some wood, I can fabricate you one in a jiffy.",
	], "Fabio")
	c_custom("add_pickaxe_recipe")
	c_wait(0.3)
	c_exit("fabio")
	c_wait(0.4)
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0070.tscn"), "Loni Jaro")
	c_release_player()
	c_release("player")

func custom_actions(action_name, args):
	match action_name:
		"add_pickaxe_recipe":
			UI.Backpack.recipe_list.add_recipe_to_list(pickaxe_recipe)
			run_cut_scene()
