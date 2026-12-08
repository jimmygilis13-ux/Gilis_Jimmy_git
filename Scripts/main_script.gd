extends Node

@onready var hud: HUD = %HUD
@onready var monster: Monster = %Monster
@onready var laser: AudioStreamPlayer2D = $Laser
@onready var monster_died: AudioStreamPlayer2D = $MonsterDied

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		laser.play()
		
func _ready() -> void:
	monster.died.connect(_on_monster_died)

func _on_monster_died() -> void:
	print("Je suis Main, et le monstre est mort!")
	monster_died.play()
