extends Control


func _ready():

	await get_tree().create_timer(8.0).timeout

	get_tree().quit()
