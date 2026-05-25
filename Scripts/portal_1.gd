extends Area2D

@export var portal_destino: NodePath

var puede_teleportar: bool = true

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Fer" and puede_teleportar:
		var destino = get_node(portal_destino)
		
		# Desactiva AMBOS portales brevemente
		puede_teleportar = false
		destino.puede_teleportar = false
		
		body.global_position = destino.global_position
		
		# Reactiva después de 0.5 segundos
		await get_tree().create_timer(0.5).timeout
		puede_teleportar = true
		destino.puede_teleportar = true
