extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
#	PLAYER CAMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMM NYOBAAAAAAAAAAAAAAAAAAAAAAAAA
	$player/world_camera.make_current()
	if global.game_first_loadin == true:
		$player.position.x = global.player_start_posx
		$player.position.y = global.player_start_posy
	else:
		$player.position.x = global.player_exit_cliffside_posx
		$player.position.y = global.player_exit_cliffside_posy
	if has_node("/root/GlobalUI"):
		get_node("/root/GlobalUI").visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
#	DARI GPT - CHANGE SCENE
	if global.transition_scene:
		global.transition_scene = false
		global.current_scene = "cliff_side"
		global.game_first_loadin = false
		get_tree().change_scene_to_file("res://scenes/cliffside.tscn")
	#change_scene()
	#pass


func _on_cliffside_trasition_point_body_entered(body):
#	DARI GPT
	#if body.has_method("player"):
		#global.current_scene = "cliff_side"
		#global.game_first_loadin = false
		#get_tree().change_scene_to_file("res://scenes/cliffside.tscn")
	if body.has_method("player"):
		global.transition_scene = true
	
func _on_cliffside_trasition_point_body_exited(body):
	if body.has_method("player"):
		global.transition_scene = false
		
func change_scene():
	if global.transition_scene == true:
		if global.current_scene =="world":
			get_tree().change_scene_to_file("res://scenes/cliffside.tscn")
			global.game_first_loadin = false
			global.finish_changescenes()


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
	#pass # Replace with function body.
