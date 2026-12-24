extends Node

#Scene Links
signal scene_link_entered(destination_reference)

#Receivers
signal remove_node(signal_code)
signal add_node(signal_code)
signal modify_node_property(signal_code)
signal run_node_function(signal_code)
signal TriggerFromItemFabricated(item)
signal TriggerFromItemReceived(item)

#Switches
signal red_blue_switch_state_changed(signal_code, state, states)
signal floor_switch(signal_code, state)
signal event_switch(signal_code, switch_event)

#Camera Effects
signal stop_camera_effect(signal_code)
signal screen_shake(duration, frequency, amplitude, priority)

#Barriers
signal activate_barrier(signal_code)
signal deactivate_barrier(signal_code)

#ItemContainer
signal drop_item(loc, quantity, direction, distance, item)

#QuestObjectives
signal item_fabricated(item)
signal quest_npc_talked(quest_id, npc_id)
signal enemy_died(enemy)

#QuestSystem
signal quest_available(quest)

#GlobalCutscenes
signal run_global_cutscene(cutscene_name)

#GameMenu
signal return_to_main_menu
