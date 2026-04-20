extends CharacterBody2D

@export var speed = 200
@export var jump_force = -400
var gravity = 900

var is_attacking = false

func _ready():
	add_to_group("player")

func _physics_process(delta):
	# gravedad
	if not is_on_floor():
		velocity.y += gravity * delta

	# movimiento (flechas)
	if Input.is_key_pressed(KEY_RIGHT):
		velocity.x = speed
	elif Input.is_key_pressed(KEY_LEFT):
		velocity.x = -speed
	else:
		velocity.x = 0

	# salto (espacio)
	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = jump_force

	# ataque (Z)
	if Input.is_key_pressed(KEY_Z):
		attack()

	move_and_slide()


func attack():
	is_attacking = true
	$Attack.monitoring = true
	await get_tree().create_timer(0.2).timeout
	$Attack.monitoring = false
	is_attacking = false


func _on_attack_body_entered(body):
	if is_attacking and body.has_method("die"):
		body.die()


func die():
	print("GAME OVER")
