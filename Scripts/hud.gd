extends CanvasLayer


func _enter_tree():
	add_to_group("HUD")


@onready var heart1 = $HeartsContainer/Heart1
@onready var heart2 = $HeartsContainer/Heart2
@onready var heart3 = $HeartsContainer/Heart3

@onready var game_over = $GameOver
@onready var fragments_label = $FragmentsLabel

@onready var game_over_music = $GameOverMusic


func _ready():

	game_over.visible = false

	update_hearts()

	update_fragments()

	print("HUD activo correctamente")


func update_hearts():

	heart1.visible = GameManager.lives >= 1
	heart2.visible = GameManager.lives >= 2
	heart3.visible = GameManager.lives >= 3


func update_fragments():

	fragments_label.text = "Fragmentos: " + str(GameManager.code_fragments) + "/3"


func lose_life():

	if GameManager.lives <= 0:
		return


	GameManager.lives -= 1

	update_hearts()

	print("Vida:", GameManager.lives)


	if GameManager.lives <= 0:

		trigger_game_over()


func gain_life():

	if GameManager.lives < GameManager.MAX_LIVES:

		GameManager.lives += 1

		update_hearts()


func trigger_game_over():

	# detener gameplay music
	var gameplay_music = get_tree().root.find_child("GamePlay_music", true, false)

	if gameplay_music:

		gameplay_music.stop()


	# mostrar pantalla Game Over
	game_over.visible = true


	# reproducir musica Game Over
	game_over_music.play()


	# esperar
	await get_tree().create_timer(4.0).timeout


	# detener musica Game Over
	game_over_music.stop()


	# reiniciar valores
	GameManager.lives = GameManager.MAX_LIVES
	GameManager.code_fragments = 0


	update_hearts()
	update_fragments()


	get_tree().change_scene_to_file("res://Personajes/map.tscn")
