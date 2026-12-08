extends Node

@onready var hud: HUD = %HUD
@onready var monster: Monster = %Monster
@onready var laser: AudioStreamPlayer2D = $Laser
@onready var monster_died: AudioStreamPlayer2D = $MonsterDied

var score: int = 0
var lives: int = 5

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		laser.play()
		
func _ready() -> void:
	monster.died.connect(_on_monster_died)
	hud.lives_update(5)

func _on_monster_died() -> void:
	print("Je suis Main, et le monstre est mort!")
	score += 1
	hud.score_update(score)
	monster_died.play()
	
