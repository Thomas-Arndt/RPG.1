extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	# Cinematic: Epilogue cinematic montage
	# TODO: Implement cinematic sequence
	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0120.tscn"), "")
	c_release_player()
