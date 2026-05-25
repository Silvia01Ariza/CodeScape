extends CharacterBody2D

@export var rotation_speed = 3.0


func _physics_process(delta):

	rotation += rotation_speed * delta


func _on_area_2d_body_entered(body):

	if body.is_in_group("Fer"):

		body.take_damage()
