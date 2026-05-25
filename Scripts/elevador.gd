extends AnimatableBody2D

@export var velocidad: float = 200.0
@export var distancia: float = 284.0

var direccion: int = 1
var origen: float
var meta: float

func _ready():
	origen = position.y
	meta = origen + distancia

func _physics_process(delta):
	position.y += velocidad * direccion * delta
	
	if direccion == 1 and position.y >= meta:
		position.y = meta
		direccion = -1
	elif direccion == -1 and position.y <= origen:
		position.y = origen
		direccion = 1
