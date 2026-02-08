extends Node2D

func _process(delta):
#	DARI GPT
	#if global.transition_scene == true:
		#if global.current_scene == "cliff_side":
			#get_tree().change_scene_to_file("res://scenes/world.tscn")
			#global.finish_changescenes()
	if global.transition_scene:
		global.transition_scene = false
		global.current_scene = "world"
		get_tree().change_scene_to_file("res://scenes/world.tscn")
	#if has_node("/root/GlobalUI"):
		#get_node("/root/GlobalUI").visible = true
	#change_scenes()
	#pass

func _on_cliffside_exitpoint_body_entered(body):
#	DARI GPT
	if body.has_method("player"):
		global.transition_scene = true
	#print("MASUK AREA")
	#if body.has_method("player"):
		#global.transition_scene = true

func _on_cliffside_exitpoint_body_exited(body):
	print("KELUAR AREA")
	if body.has_method("player"):
		global.transition_scene = false
		
func change_scenes():
	if global.transition_scene == true:
		if global.current_scene == "cliff_side":
			get_tree().change_scene_to_file("res://scenes/world.tscn")
			global.finish_changescenes()


func _on_ready() -> void:
#	CURRENT CAM NYOBAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
	$player/world_camera.make_current()
	#pass # Replace with function body.
