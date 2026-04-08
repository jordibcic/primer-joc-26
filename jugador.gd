extends CharacterBody2D


var velocitat: float = 300

func _physics_process(delta: float) -> void:
	var direccio = Input.get_vector("mou_esquerra","mou_dreta","mou_amunt","mou_avall")
	
	velocity = direccio * velocitat
	move_and_slide()
