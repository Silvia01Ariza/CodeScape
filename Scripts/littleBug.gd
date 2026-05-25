extends CharacterBody2D

const SPEED = 400
const GRAVITY = 900

var direction = -1

@onready var sprite = $AnimatedSprite2D
@onready var ray_left = $RayCast2DLeft
@onready var ray_right = $RayCast2DRight
@onready var hit_sound = $HitSound


func _physics_process(delta):

	# gravedad
	if not is_on_floor():

		velocity.y += GRAVITY * delta

	else:

		velocity.y = 0


	# movimiento
	velocity.x = SPEED * direction

	move_and_slide()


	# detectar paredes
	if direction == 1 and ray_right.is_colliding():

		turn_around()


	if direction == -1 and ray_left.is_colliding():

		turn_around()


func turn_around():

	direction *= -1

	sprite.flip_h = direction < 0


# Fer mata al LittleBug
func _on_area_2d_body_entered(body):

	if body.is_in_group("Fer"):

		# sonido golpe
		hit_sound.play()


		# rebote Fer
		body.bounce()


		# ocultar LittleBug
		visible = false


		# desactivar colision correctamente
		$CollisionShape2D.set_deferred("disabled", true)


		# esperar sonido
		await hit_sound.finished


		# destruir
		queue_free()


# LittleBug daña a Fer
func _on_area_2d_2_body_entered(body):

	if body.is_in_group("Fer"):

		print("LittleBug golpeó a Fer")

		body.take_damage()
