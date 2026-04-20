extends CharacterBody2D

@export var speed = 100
var gravity = 900
var player = null

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	# gravedad
	if not is_on_floor():
		velocity.y += gravity * delta

	# si no encuentra player, NO se mueve
	if player == null:
		velocity.x = 0
		move_and_slide()
		return

	var dx = player.global_position.x - global_position.x

	if abs(dx) > 5:
		velocity.x = sign(dx) * speed
	else:
		velocity.x = 0

	move_and_slide()


func die():
	queue_free()
