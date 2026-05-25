extends Node2D


@onready var gameplay_music = $GamePlay_music


func _ready():

	# detener Game Over music
	var game_over_music = get_tree().root.find_child("GameOverMusic", true, false)

	if game_over_music:

		game_over_music.stop()


	# pequeño delay
	await get_tree().process_frame


	# reproducir gameplay music
	gameplay_music.play()
