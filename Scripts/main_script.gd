extends Node


@onready var laser: AudioStreamPlayer2D = $Laser
@onready var monster_died: AudioStreamPlayer2D = $MonsterDied
@onready var miam_miam: AudioStreamPlayer2D = $MiamMiam

@onready var target_bonbons: Marker2D = $TargetBonbons
@onready var hud: HUD = %HUD

@export var monster_scene: PackedScene

var score: int = 0
var lives: int = 5

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		laser.play()
		
func _ready() -> void:
	hud.lives_update(5)
	hud.score_update(0)
	monster_spawner()
	
func on_monster_reaches_sweeties() -> void:
	miam_miam.play()
	lives -= 1
	hud.lives_update(lives)

func on_monster_died() -> void:
	score += 1
	hud.score_update(score)
	monster_died.play()

func monster_spawner() -> void:
	var monster : Node2D = monster_scene.instantiate()
	monster.position = Vector2(-100, 525)
	add_child(monster)
	monster.target = target_bonbons
	monster.died.connect(on_monster_died)
	monster.has_reached_sweeties.connect(on_monster_reaches_sweeties)
