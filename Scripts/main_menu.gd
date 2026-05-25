extends Control


func _on_play_button_pressed():
	$MenuMusic.stop()
	get_tree().change_scene_to_file("res://Personajes/map.tscn")
