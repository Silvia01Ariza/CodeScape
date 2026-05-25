extends CharacterBody2D

const SPEED = 300
const JUMP_VELOCITY = -550

var spawn_position

@onready var anim = $Sprite2D
@onready var hud = get_parent().get_node("HUD")

# sonidos
@onready var footstep_sound = $FootstepSound
@onready var jump_sound = $JumpSound
@onready var hurt_sound = $HurtSound


func _ready() -> void:

	add_to_group("Fer")

	spawn_position = position


func _physics_process(delta: float) -> void:

	# gravedad
	if not is_on_floor():

		velocity += get_gravity() * delta


	# salto
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():

		velocity.y = JUMP_VELOCITY

		jump_sound.play()


	# movimiento
	var direction := Input.get_axis("ui_left", "ui_right")


	if direction != 0:

		velocity.x = direction * SPEED

		anim.flip_h = direction < 0

	else:

		velocity.x = move_toward(velocity.x, 0, SPEED)


	move_and_slide()


	# sonido pasos
	if direction != 0 and is_on_floor():

		if !footstep_sound.playing:

			footstep_sound.play()

	else:

		footstep_sound.stop()


	# animaciones
	if not is_on_floor():

		anim.play("Jump")

	elif direction != 0:

		anim.play("Walk")

	else:

		anim.play("Idle")


	# caída al vacío
	if position.y > 2200:

		fall_death()


func fall_death():

	take_damage()

	respawn()


func respawn():

	position = spawn_position

	velocity = Vector2.ZERO


func take_damage():

	# sonido daño
	hurt_sound.play()


	if hud:

		hud.lose_life()

	else:

		print("ERROR: HUD no encontrado")


func die():

	take_damage()

	# rebote fuerte hacia arriba
	velocity.y = -500

	# empujón horizontal fuerte
	if anim.flip_h:

		velocity.x = 700

	else:

		velocity.x = -700


func bounce():

	velocity.y = -500


func heal():

	if hud:

		hud.gain_life()
