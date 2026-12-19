extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"is_player": true})
	c_enter("player", Vector2(267, 154))
	c_visible_off("player")
	c_toggle_camera_smoothing()
	c_set_camera_position(Vector2(-375, 100))
	c_toggle_camera_smoothing()
	c_wait(0.5)
	c_custom("MOVE_CAMERA", [Vector2(-375, 100), Vector2(0, 0), 10])
	c_wait(2.5)
	c_visible_on("player")
	c_wait(3)
	c_dialogue([
		"What just happened?",
		"And where am I? This looks just like the MacHenry Orchard, but...",
		"...",
		"...things look different.",
	], WorldStats.player_name)
	c_wait(1)
	c_hop_up("player", 9)
	c_hop_down("player")
	c_dialogue([
		"Bzzzt bzzzt bzzzt...",
	], "?????")
	c_wait(0.5)
	c_dialogue([
		"..bzzzt bzzzt...",
	], "?????")
	c_wait(0.5)
	c_dialogue([
		"Hello there! I'm FABIO, your Fantastic All-Purpose Builder & Installation Omnitool.",
		"It seems as though we have experienced a dimensional shift in the local universal zone.",
		"Unfortunately, it appears that the interdimensional traverse has corrupted my higher level functions.",
		"I am currently limited to survival schematics and sensors. I appologize for any inconvenince.",
		"Thankfully, the brilliant engineers at Fabrio-Tech, Inc. designed me with the ability for self-repair.",
		"My systems are already working on restoring the corrupted files. I will be fully functioning before you know it.",
	], "FABIO")
	c_wait(1)
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0010.tscn"), "FABIO")
	c_release("player")

func custom_actions(action_name, args):
	match action_name:
		"MOVE_CAMERA":
			var player = get_tree().get_nodes_in_group("Player")[0]
			var remote_transform = player.get_node("RemoteTransform2D")
			tween.interpolate_property(remote_transform, "position", args[0], args[1], args[2], Tween.TRANS_LINEAR, Tween.EASE_IN)
			is_acting = true
			tween.start()
