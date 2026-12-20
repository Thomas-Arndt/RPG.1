extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Sit down. This is going to take a moment.", "What I'm about to tell you will sound impossible. I assure you, it is merely improbable.", "Parallel dimensions are real. Layered. Imagine pages in a book.", "A tear has formed in the fabric that separates them. Void energy is leaking through.", "Those blob creatures you've been fighting? Manifestations of that leak."], "Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0110.tscn"), "Dr. Dochteur")
	c_release_player()
	c_release("player")
