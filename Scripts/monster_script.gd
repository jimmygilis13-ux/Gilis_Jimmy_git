extends Area2D
class_name Monster

@onready var sprite_2d: Sprite2D = %Sprite2D

@export var speed: float = 200
@export var target: Node2D

func _process(delta: float) -> void:
	position.x += delta * speed
	if Monster 
