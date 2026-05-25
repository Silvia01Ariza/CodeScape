extends Area2D


func _on_body_entered(body):

	if body.is_in_group("Fer"):

		if GameManager.code_fragments >= 3:

			print("Portal desbloqueado")


			# desactivar colisión correctamente
			$CollisionShape2D.set_deferred("disabled", true)


			# cambiar escena
			call_deferred("change_to_boss_room")

		else:

			print("Faltan fragmentos")


func change_to_boss_room():

	get_tree().change_scene_to_file("res://Scenes/boss_room.tscn")
