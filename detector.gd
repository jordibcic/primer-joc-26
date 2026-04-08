extends Area2D


var posicio_inicial:Vector2
var temps := 0
var radi := 100

func _ready() -> void:
	posicio_inicial = global_position

func _physics_process(delta: float) -> void:
	#temps += delta
	#global_position = posicio_inicial + radi * Vector2(cos(0.15*temps), sin(0.15*temps))
	global_position += Vector2.RIGHT * 100 * delta

func _on_body_entered(body: Node2D) -> void:
	$ColorRect.color = Color(1.0, 0.0, 0.0, 1.0)
	Global.puntuacio += 1
	Global.EtiquetaPuntuació.text = str(Global.puntuacio)


func _on_body_exited(body: Node2D) -> void:
	$ColorRect.color = Color(0.0, 1.0, 0.0, 1.0)
