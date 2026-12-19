extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("shady", {"reference": actor_reference})
	c_enter("shady", Vector2(65, 160))
	c_wait(2.5)
	c_hop_up("shady")
	c_hop_down("shady")
	c_wait(0.75)
	var monologue = [
		"Oh my, oh me, what's this I see?",
		"Someone has followed most tenaciously.",
		"I'll run away and sweep my tracks,",
		"That should keep them off my backs."
	]
	c_dialogue(monologue, "")
	c_wait(0.75)
	c_move_to("shady", Vector2(30, 191), 0.5, "walk_left")
	c_exit("shady")
