extends Area2D
class_name Monster

@onready var sprite_2d: Sprite2D = %Sprite2D

@export var speed: float = 200
@export var target: Node2D

@export var hp: int = 3
@export var damage: int = 1
@export var monster_name: String

signal died(monster_name: String)
signal has_reached_sweeties

func _process(delta: float) -> void:
	if global_position.x < target.global_position.x :
		moving(delta)
	else:
		has_reached_sweeties.emit()
		queue_free() 

func moving(delta: float) -> void:
	global_position.x += delta * speed

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("shoot"):
		hp -= damage
		if hp <= 0:
			died.emit(monster_name)
			queue_free()
