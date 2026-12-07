extends Area2D
class_name Monster

@onready var sprite_2d: Sprite2D = %Sprite2D

@export var speed: float = 200

func _process(delta: float) -> void:
	position.x += delta * speed
