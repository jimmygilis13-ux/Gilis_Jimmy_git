extends Area2D
class_name Monster

@onready var sprite_2d: Sprite2D = %Sprite2D

@export var speed: float = 200
@export var target: Node2D
@export var hp: int = 3
@export var damage: int = 1

signal died

func _process(delta: float) -> void:
	if global_position.x < target.global_position.x :
		global_position.x += delta * speed
	else:
		global_position.x += delta * 0


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("shoot"):
		hp -= damage
		print("PV restants : ", hp)
		if hp <= 0:
			died.emit()
			queue_free()
