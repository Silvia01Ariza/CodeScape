extends CharacterBody2D

var speed = 140

var health = 3

var chasing = false
var player = null

var can_take_damage = true
var is_knockback = false


@onready var anim = $AnimatedSprite2D
@onready var detection_area = $DetectionArea

@onready var hit_sound = $AudioStreamPlayer
@onready var bug_sound = $AudioStreamPlayer2D


func _ready():

	# hacer que sonido ambiente sea infinito
	bug_sound.play()


func _physics_process(delta):

	# gravedad
	if not is_on_floor():

		velocity += get_gravity() * delta


	# perseguir a Fer
	if chasing and player != null and not is_knockback:

		var direction = sign(player.global_position.x - global_position.x)

		velocity.x = direction * speed

		anim.flip_h = direction > 0

		anim.play("Walk")

	else:

		# desaceleración suave durante knockback
		velocity.x = move_toward(velocity.x, 0, 40)

		anim.play("Idle")


	move_and_slide()


func take_hit():

	# evitar múltiples golpes instantáneos
	if not can_take_damage:
		return


	can_take_damage = false


	# sonido de golpe
	hit_sound.play()


	health -= 1

	print("MegaBug vida:", health)


	# activar knockback
	is_knockback = true


	# dirección aleatoria
	var random_side = randi_range(0, 1)

	if random_side == 0:

		velocity.x = -1200

	else:

		velocity.x = 1200


	velocity.y = -300


	# aumentar dificultad
	if health == 2:

		speed = 250


	if health == 1:

		speed = 380


	# muerte final
	if health <= 0:

		print("MegaBug derrotado")


		# detener sonidos
		bug_sound.stop()


		# detener boss
		set_physics_process(false)

		visible = false


		# esperar sonido final
		await hit_sound.finished


		# pequeño tiempo antes de cinematica
		await get_tree().create_timer(1.0).timeout


		# mantener música boss
		var music = get_parent().get_node("BossMusic")

		if music:

			music.reparent(get_tree().root)


		# cambiar escena
		get_tree().change_scene_to_file("res://Scenes/final_cutscene.tscn")

		return


	# duración del knockback
	await get_tree().create_timer(0.5).timeout

	is_knockback = false


	# invulnerabilidad corta
	await get_tree().create_timer(1.0).timeout

	can_take_damage = true


func _on_detection_area_body_entered(body):

	if body.is_in_group("Fer"):

		player = body

		chasing = true


func _on_top_hitbox_body_entered(body):

	if body.is_in_group("Fer"):

		body.bounce()

		take_hit()


func _on_damage_hitbox_body_entered(body):

	if body.is_in_group("Fer"):

		body.die()
