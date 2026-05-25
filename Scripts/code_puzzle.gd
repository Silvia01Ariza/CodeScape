extends Control


var attempts = 2

@onready var last_chance_image = $LastChanceImage
@onready var fail_sound = $FailSound


func _on_check_button_pressed():

	var correct = true


	# amarillo -> slot2
	if $Fragment2.current_slot != "slot2":

		correct = false


	# morado -> slot1
	if $Fragment1.current_slot != "slot1":

		correct = false


	# verde -> slot3
	if $Fragment3.current_slot != "slot3":

		correct = false


	if correct:

		get_tree().change_scene_to_file("res://Scenes/victory_scene.tscn")


	else:

		attempts -= 1


		# última oportunidad
		if attempts == 1:

			# mostrar imagen
			last_chance_image.visible = true


			# reproducir sonido
			fail_sound.play()


			# esperar
			await get_tree().create_timer(2.0).timeout


			# ocultar imagen
			last_chance_image.visible = false


		# perder completamente
		if attempts <= 0:

			GameManager.code_fragments = 0
			GameManager.lives = GameManager.MAX_LIVES

			get_tree().change_scene_to_file("res://Personajes/map.tscn")
