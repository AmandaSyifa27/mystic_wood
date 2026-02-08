extends CharacterBody2D

var speed = 40
var player_chase = false
var player = null

var health = 100
var player_innatack_zone = false
var can_take_damage =  true
#var stunned = false

#DARI GPT
func _ready():
	player_chase = false
	player = null
#DARI GPT


#func _physics_process(delta):
	#deal_with_damage()
	#update_health()
	#
	#if player_chase:
		#position += (player.position - position)/speed
		#$AnimatedSprite2D.play("walk")
		#
		#if(player.position.x - position.x) < 0:
			#$AnimatedSprite2D.flip_h = true
		#else:
			#$AnimatedSprite2D.flip_h = false
	#else:
		#$AnimatedSprite2D.play("idle")
	#move_and_slide()
	
#DARI GPT
func _physics_process(delta):
	deal_with_damage()
	update_health()
	
	#if stunned:
		#velocity = Vector2.ZERO
		#move_and_slide()
		#return

	if player_chase and player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		$AnimatedSprite2D.play("walk")

		if direction.x < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.play("idle")

	move_and_slide()
#DARI GPT

func _on_detection_area_body_entered(body):
	player = body
	player_chase = true

func _on_detection_area_body_exited(body: Node2D) -> void:
	player = null
	player_chase = false

func enemy():
	pass


func _on_enemy_hitbox_body_entered(body):
	if body.has_method("player"):
		player_innatack_zone = true

func _on_enemy_hitbox_body_exited(body):
	if body.has_method("player"):
		player_innatack_zone = false
		
func deal_with_damage():
	if player_innatack_zone and global.player_current_attack == true:
		if can_take_damage == true:
			health = health - 20
			$take_damage_cooldown.start()
			can_take_damage = false
			print("slime health = ", health)
#			biar ga nempel (back_attack)
			#stunned = true
			#player_chase = false
			#velocity = Vector2.ZERO
#			biar ga nempel (back_attack)
			if health <= 0:
				self.queue_free()


func _on_take_damage_cooldown_timeout():
	can_take_damage = true
#	biar ga nempel (back_attack)
	#stunned = false
	#player_chase = true
	
	
func update_health():
	var healthbar = $healthbar
	healthbar.value = health
	
	if health >= 100:
		healthbar.visible = false
	else:
		healthbar.visible = true
