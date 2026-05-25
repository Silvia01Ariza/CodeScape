extends CanvasLayer

@onready var flash = $ColorRect
@onready var image = $Sprite2D


func _ready():

	# tamaño inicial normal
	image.scale = Vector2(1, 1)

	# flash blanco
	flash.color = Color(1, 1, 1, 1)

	# esperar un poquito
	await get_tree().create_timer(0.2).timeout

	# fade del flash
	for i in range(100):

		flash.color.a -= 0.01

		await get_tree().create_timer(0.02).timeout


	# zoom lento acercando imagen
	var tween = create_tween()

	tween.tween_property(image, "scale", Vector2(1.3, 1.3), 5.0)


	# esperar cinematica
	await get_tree().create_timer(5.0).timeout


	# detener musica del boss
	var music = get_tree().root.get_node("BossMusic")

	if music:

		music.stop()

		music.queue_free()


	# siguiente escena
	get_tree().change_scene_to_file("res://Scenes/code_puzzle.tscn")
