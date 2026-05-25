extends Node2D


@onready var heal_sound = $HealSound


func _on_area_2d_body_entered(body):

	if body.is_in_group("Fer") and GameManager.lives < GameManager.MAX_LIVES:

		# ocultar corazón
		visible = false


		# desactivar colisión correctamente
		$Area2D/CollisionShape2D.set_deferred("disabled", true)


		# reproducir sonido
		heal_sound.play()


		# curar Fer
		body.heal()


		# esperar sonido
		await heal_sound.finished


		# destruir corazón
		queue_free()
