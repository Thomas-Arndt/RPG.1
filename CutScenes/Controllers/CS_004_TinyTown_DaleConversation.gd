extends "res://CutScenes/Controllers/CutSceneController.gd"

export (NodePath) var door_path

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	register_actor("player", {"is_player": true})
	register_actor("door", {"path": door_path})
	c_enter("player", player_pos)
	c_enter("door", Vector2.ZERO)
	c_wait(0.5)
	c_dialogue(["Wh-who's there?"], "Dale")
	c_dialogue([
		"Loni sent you, huh? Good guy, that Loni.",
		"Is it safe out there? I've had my fill of being chased by mosters since I got back from the caverns.",
		"It is? Then a chat and a breath of fresh air sounds nice.",
	], "Dale")
	c_wait(0.5)
	c_custom("OPENDOOR")
	c_wait(0.5)
	c_dialogue([
		"So, you want me to tell you about what happened at the caverns? Sure! I'll tell ya.",
		"We were all there for the bi-annual Orrelsbad mushroom hunt. They only grow in Orrelsbad Caverns, and only twice a year.",
		"While everyone was inside the caves harvesting, I was keeping an eye on the ones we had drying in the sun.",
		"All of a sudden, the ground started to shake and the entrance to the cavern collapsed.",
		"At the same time, a bunch of glowing monsters appeared around me and chased me darn near all the way back here.",
		"I am not sure what happened to everyone, but I can tell you one thing...you're gonna need to do some digging to find them.",
		"Unfortunately, our digging tools were destroyed in the cave-in. We dont usually need them so we leave them by the entrance.",
		"Now if you'll excuse me, I think that is plenty of fresh air for the time being. Sorry I can't hemp more, and good luck!"
	], "Dale")
	c_wait(0.5)
	c_custom("CLOSEDOOR")
	c_wait(0.5)
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0060.tscn"), "")
	c_release_player()
	c_release("player")
	c_release("door")

func custom_actions(action_name, args):
	match action_name:
		"OPENDOOR":
			actors["door"].open_door()
			run_cut_scene()
		"CLOSEDOOR":
			actors["door"].close_door()
			run_cut_scene()
