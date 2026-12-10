extends Monster
class_name Dragofeu

var elapsed_time: float = 0
var starting_y: float

func _ready() -> void:
	starting_y = (position.y - 90) #-90 pour pas que dragofeu tombe sous le sol

func moving(delta: float) -> void:
	super.moving(delta)
	elapsed_time += delta
	position.y = starting_y + sin(elapsed_time * 3) * 100
