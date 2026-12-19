extends "res://CutScenes/Controllers/CutSceneController.gd"

var pos: Vector2

func package_choreography():
	register_actor("fabio", {"is_fabio": true})
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_wait(0.5)
	c_enter("fabio", get_tree().get_nodes_in_group("Player")[0].global_position + Vector2(22, 12))
	c_pause_for_dialogue()
	c_wait(1)
	c_emote("fabio", "exclamation", "show")
	c_custom("HOP_UP")
	c_custom("HOP_DOWN")
	c_wait(1)
	c_emote("fabio", "exclamation", "hide")
	c_pause_for_dialogue()
	c_exit("fabio")

func custom_actions(action_name, args):
	match action_name:
		"HOP_UP":
			pos = actor.position
			tween.interpolate_property(actor, "position", pos, pos + Vector2(0, -6), 0.2, Tween.TRANS_CUBIC, Tween.EASE_OUT)
			is_acting = true
			tween.start()
		"HOP_DOWN":
			tween.interpolate_property(actor, "position", pos + Vector2(0, -6), pos, 0.2, Tween.TRANS_CUBIC, Tween.EASE_IN)
			is_acting = true
			tween.start()
