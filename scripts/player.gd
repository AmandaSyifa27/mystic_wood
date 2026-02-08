extends CharacterBody2D

var enemy_inattack_range = false
var enemy_attack_cooldown = true
var health = 200
#var health = 100
var player_alive = true

var attack_ip = false

const speed = 100
var current_dir = "none"

func _ready():
	$AnimatedSprite2D.play("front_idle")
	#call_deferred("current_camera")
	#$Camera2D.make_current()
	#pass

func _physics_process(delta):
	player_movement(delta)
	enemy_attack()
	attack()
	#current_camera()
	update_healt()
	
	#if health <= 0:
		#player_alive = false
		#health = 0
		#print("player has been killed")
		#self.queue_free()
		
#	DARI GPT
	if health <= 0:
		player_alive = false
		health = 0
		print("player has been killed")
	
		set_physics_process(false)
		velocity = Vector2.ZERO
	
		$AnimatedSprite2D.play("death")
		$CollisionShape2D.disabled = true
# DARI GPT
	
func player_movement(delta):
#	TEMP ERROR BACK_ATTACK
	#if is_attacking:
		#velocity = Vector2.ZERO
		#move_and_slide()
		#return
#	TEMP ERROR BACK_ATTACK

	
	if Input.is_action_pressed("ui_right"):
		current_dir = "right"
		play_anim(1)
		velocity.x = speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_left"):
		play_anim(1)
		current_dir = "left"
		velocity.x = -speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_down"):
		current_dir = "down"
		play_anim(1)
		velocity.y = speed
		velocity.x = 0
	elif Input.is_action_pressed("ui_up"):
		current_dir = "up"
		play_anim(1)
		velocity.y = -speed
		velocity.x = 0
	else  :
		play_anim(0)
		velocity.x = 0
		velocity.y = 0
		
	move_and_slide()

func play_anim(movement):
	var dir = current_dir
	var anim = $AnimatedSprite2D
	
	if dir == "right":
		anim.flip_h = false
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			if attack_ip == false:
				anim.play("side_idle")
	if dir == "left":
		anim.flip_h = true
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			if attack_ip == false:
					anim.play("side_idle")
	if dir == "down":
		anim.flip_h = false
		if movement == 1:
			anim.play("front_walk")
		elif movement == 0:
			if attack_ip == false:
				anim.play("front_idle")
	if dir == "up":
		anim.flip_h = false
		if movement == 1:
			anim.play("back_walk")
		elif movement == 0:
			if attack_ip == false:
				anim.play("back_idle")
			
func player():
	pass

func _on_player_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_inattack_range = true

func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_inattack_range = false

func enemy_attack():
	if enemy_inattack_range and enemy_attack_cooldown == true:
		health = health - 20
		enemy_attack_cooldown = false
		$attack_cooldown.start()
		print("player health: ",health)


func _on_attack_cooldown_timeout():
	enemy_attack_cooldown = true
	
func attack():
	var dir = current_dir
	
	if Input.is_action_just_pressed("attack"):
		global.player_current_attack =  true
		attack_ip = true
		if dir == "right":
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play("side_attack")
			$deal_attack_timer.start()
		if dir == "left":
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play("side_attack")
			$deal_attack_timer.start()
		if dir == "down":
			$AnimatedSprite2D.play("front_attack")
			$deal_attack_timer.start()
		if dir == "up":
			$AnimatedSprite2D.play("back_attack")
			$deal_attack_timer.start()
			
#TEMPPPPPPPPPPPP BACK ATTACK ERROR
#var is_attacking = false
#func attack():
	#if Input.is_action_just_pressed("attack") and not is_attacking:
		#is_attacking = true
		#global.player_current_attack = true
		#attack_ip = true
#
		#match current_dir:
			#"right":
				#$AnimatedSprite2D.flip_h = false
				#$AnimatedSprite2D.play("side_attack")
			#"left":
				#$AnimatedSprite2D.flip_h = true
				#$AnimatedSprite2D.play("side_attack")
			#"down":
				#$AnimatedSprite2D.play("front_attack")
			#"up":
				#$AnimatedSprite2D.play("back_attack")
#
		#$deal_attack_timer.start()


func _on_deal_attack_timer_timeout():
	$deal_attack_timer.stop()
	global.player_current_attack = false
	attack_ip = false
#	TEMP ERROR BACK_ATTACK
	#is_attacking = false


#func current_camera():
	#if global.current_scene == "world":
		#$world_camera.enabled = true
		#$cliffside_camera.enabled = false
	#elif global.current_scene == "cliff_side":
		#$world_camera.enabled = false
		#$cliffside_camera.enabled = true
	
#DARI GPT - CURRENT CAM
#NYOBAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
#func current_camera():
	#if global.current_scene == "world":
		#$world_camera.make_current()
	#elif global.current_scene == "cliff_side":
		#$cliffside_camera.make_current()
# DARI GPT - CURRENT CAM

func update_healt():
	var healthbar = $healthbar
	healthbar.value = health
	
	if health >= 140:
		healthbar.visible = false
	else:
		healthbar.visible = true

#func _on_regin_timer_timeout():
	#if health < 140:
		#health = health + 20
		#if health > 140:
			#health = 140
	#if health <= 0:
		#health = 0

func _on_regin_timer_timeout():
	if health < 200:
		health = health + 20
		if health > 200:
			health = 200
	if health <= 0:
		health = 0



#TAMBAHAN GPT
func _on_animated_sprite_2d_animation_finished():
	if $AnimatedSprite2D.animation == "death":
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
		#get_tree().reload_current_scene()
		global.reset_game()
