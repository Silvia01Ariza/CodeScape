extends Area2D


@onready var pickup_sound = $PickupSound


func _on_body_entered(body):

	if body.is_in_group("Fer"):

		# ocultar fragmento instantáneamente
		visible = false


		# desactivar colisión correctamente
		$CollisionShape2D.set_deferred("disabled", true)


		# reproducir sonido
		pickup_sound.play()


		# sumar fragmento
		GameManager.code_fragments += 1

		print("Fragmentos:", GameManager.code_fragments)


		# actualizar HUD
		var hud = get_tree().get_first_node_in_group("HUD")

		if hud:

			hud.update_fragments()


		# esperar sonido
		await pickup_sound.finished


		# destruir fragmento
		queue_free()
