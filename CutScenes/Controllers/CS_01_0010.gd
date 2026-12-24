extends "res://CutScenes/Controllers/CutSceneController.gd"

const portal_scene = preload("res://World/Portals/Portal.tscn")

var _cam_lerp_active = false
var _cam_lerp_start : Vector2
var _cam_lerp_end : Vector2
var _cam_lerp_elapsed : float = 0.0
var _cam_lerp_duration : float = 0.0
var _cam_camera : Camera2D = null

func _process(delta):
	if _cam_lerp_active:
		_cam_lerp_elapsed += delta
		var t = clamp(_cam_lerp_elapsed / _cam_lerp_duration, 0.0, 1.0)
		_cam_camera.offset = _cam_lerp_start.linear_interpolate(_cam_lerp_end, t)
		if t >= 1.0:
			_cam_lerp_active = false
			_cam_camera.offset = Vector2.ZERO
			is_acting = false
			run_cut_scene()

func package_choreography():
	register_actor("player", {"is_player": true})
	register_actor("portal", {"reference": portal_scene})
	register_actor("fabio", {"is_fabio": true})

	c_enter("player", Vector2(267, 154))
	c_visible_off("player")
	c_custom("SETUP_CAMERA")
	c_wait(0.5)
	c_custom("MOVE_CAMERA", [Vector2(-375, 100), Vector2(0, 0), 10])

	c_enter("portal", Vector2(267, 145))
	c_custom("portal_initialize")
	c_wait(0.5)
	c_custom("portal_open")
	c_wait(2)
	c_visible_on("player")
	c_wait(0.7)
	c_custom("portal_close")
	c_wait(1)
	c_exit("portal")

	c_wait(1.3)
	c_dialogue([
		"What just happened?",
		"And where am I? This looks just like the MacHenry Orchard, but...",
		"...",
		"...things look different.",
	], WorldStats.player_name)

	c_wait(1)
	c_hop_up("player", 9)
	c_hop_down("player")

	c_dialogue(["Bzzzt bzzzt bzzzt..."], "?????")
	c_wait(0.5)
	c_dialogue(["..bzzzt bzzzt..."], "?????")
	c_wait(0.5)

	c_enter("fabio", Vector2(267, 154) + Vector2(22, 12))
	c_wait(0.5)

	c_dialogue([
		"Hello there! I'm FABIO, your Fantastic All-Purpose Builder & Installation Omnitool.",
		"Designed, engineered, and lovingly assembled by the incomparable team at Fabrio-Tech, Inc.",
		"Winner of the Trans-Dimensional Innovation Award three years running, I might add.",
	], "FABIO")

	c_wait(0.5)

	c_dialogue([
		"It seems as though we have experienced a dimensional shift in the local universal zone.",
		"Unfortunately, the interdimensional traverse has corrupted my higher level functions.",
		"I am currently limited to survival schematics and sensors. I apologize for any inconvenience.",
	], "FABIO")

	c_wait(0.5)

	c_dialogue([
		"Thankfully, the brilliant engineers at Fabrio-Tech, Inc. designed me with redundant self-repair capability.",
		"A truly inspired piece of engineering, if I do say so myself.",
		"My systems are already working on restoring the corrupted files. I will be fully functioning before you know it.",
	], "FABIO")

	c_wait(1)
	c_emote("fabio", "exclamation", "show")
	c_custom("PAUSE_FABIO_ANIM")
	c_hop_up("fabio", 9)
	c_hop_down("fabio")
	c_custom("RESUME_FABIO_ANIM")
	c_wait(1)
	c_emote("fabio", "exclamation", "hide")

	c_dialogue([
		"Oh! Before I forget — the Fabrio-Tech, Inc. Standard Survival Package includes one complimentary blade.",
		"Forged from a patented Fabrio-Tech, Inc. nano-alloy. Lifetime warranty included, naturally.",
		"Well... warranty terms may vary across dimensional boundaries. But I'm sure it will be fine!",
	], "FABIO")

	c_wait(0.3)
	c_custom("give_weapon")
	c_wait(0.5)

	c_dialogue([
		"There you are! One Survival Knife, courtesy of Fabrio-Tech, Inc.",
		"Now then — my sensors are picking up signs of habitation nearby.",
		"I would recommend we investigate. Shall we?",
	], "FABIO")

	c_wait(0.5)
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0010.tscn"), "FABIO")

	c_exit("fabio")
	c_release("player")

func custom_actions(action_name, args):
	match action_name:
		"SETUP_CAMERA":
			_cam_camera = get_camera()
			_cam_camera.offset = Vector2(-375, 100)
			run_cut_scene()
		"MOVE_CAMERA":
			_cam_camera = get_camera()
			_cam_lerp_start = args[0]
			_cam_lerp_end = args[1]
			_cam_lerp_duration = float(args[2])
			_cam_lerp_elapsed = 0.0
			_cam_lerp_active = true
			is_acting = true
		"PAUSE_FABIO_ANIM":
			actors["fabio"].anim_player.stop(false)
			run_cut_scene()
		"RESUME_FABIO_ANIM":
			actors["fabio"].anim_player.play("Hover")
			run_cut_scene()
		"portal_initialize":
			var portal = actors["portal"]
			portal.get_parent().move_child(portal, 0)
			portal.match_dimension(WorldStats.DIMENSION)
			portal.anim_player.play("RESET")
			portal.visible = false
			run_cut_scene()
		"portal_open":
			var portal = actors["portal"]
			portal.visible = true
			portal.open_and_hold()
			run_cut_scene()
		"portal_close":
			actors["portal"].close()
			run_cut_scene()
		"give_weapon":
			var knife = preload("res://Inventory/Items/Weapons/Knives/SurvivalKnife.tres")
			Inventory.pick_up_item(knife)
			run_cut_scene()
