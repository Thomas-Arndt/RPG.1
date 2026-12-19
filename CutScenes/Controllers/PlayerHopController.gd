extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"is_player": true})
	c_enter("player", Vector2.ZERO)
	c_emote("player", "exclamation", "show")
	c_hop_up("player")
	c_hop_down("player")
	c_emote("player", "exclamation", "hide")
	c_wait(0.15)
	c_release("player")
	c_release_player()
