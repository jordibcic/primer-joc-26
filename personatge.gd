extends Sprite2D

var direccio: Vector2 = Vector2(0, 0)
var velocitat: float = 200

@export var velocitat_angular: float = 2

@onready var fill: Sprite2D = $Fill

func _process(delta: float) -> void:
	direccio = Input.get_vector("mou_esquerra","mou_dreta","mou_amunt","mou_avall")
	position += direccio * velocitat * delta
	
	fill.rotation += velocitat_angular * delta * direccio.dot(Vector2.RIGHT)
