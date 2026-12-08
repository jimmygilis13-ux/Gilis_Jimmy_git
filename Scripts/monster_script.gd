extends Area2D
class_name Monster

@onready var sprite_2d: Sprite2D = %Sprite2D

@export var speed: float = 200
@export var target: Node2D

func _process(delta: float) -> void:
	if global_position.x < target.global_position.x :
		global_position.x += delta * speed
	else:
		global_position.x += delta * 0


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("shoot"):
		print("clic")
