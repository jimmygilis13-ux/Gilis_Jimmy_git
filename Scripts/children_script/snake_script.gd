extends Monster
class_name Snake

var elapsed_time: float = 0

func moving(delta: float) -> void:
	elapsed_time += delta
	var speed_factor: float = (sin(elapsed_time * 3) +1) / 2
	global_position.x += speed_factor * delta * speed
