extends "res://CutScenes/Controllers/CutSceneController.gd"

export (Array, String) var monologue
export (String) var speaker

func package_choreography():
	register_actor("player", {"is_player": true})
	c_enter("player", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_custom("move_away")
	c_dialogue(monologue, speaker)
	c_release_player()
	c_release("player")
	c_custom("reset_trigger")
	c_custom("repackage_choreography")

func custom_actions(action_name, args):
	var trigger = get_parent().get_parent()
	match action_name:
		"move_away":
			var direction = trigger.trigger_area.global_position.direction_to(actor.global_position)
			actor.global_position += direction*7
			run_cut_scene()
		"reset_trigger":
			trigger.reset()
			run_cut_scene()
		"repackage_choreography":
			package_choreography()
