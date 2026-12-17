extends Node

@onready var laser: AudioStreamPlayer2D = $Laser
@onready var monster_died: AudioStreamPlayer2D = $MonsterDied
@onready var miam_miam: AudioStreamPlayer2D = $MiamMiam
@onready var vivi_lost: AudioStreamPlayer2D = $ViviLost

@onready var target_bonbons: Marker2D = $TargetBonbons
@onready var laser_origin: Marker2D = $LaserOrigin
@onready var laser_origin_2: Marker2D = $LaserOrigin2
@onready var hud: HUD = %HUD
@onready var timer_spawn: Timer = $TimerSpawn
@onready var laser_line: Line2D = $LaserLine
@onready var laser_line_2: Line2D = $LaserLine2
@onready var timer_laser: Timer = $TimerLaser

@export var monster_scenes: Array[PackedScene]

var score: int = 0
var lives: int = 5
var points_by_monsters: Dictionary[String, int] = {"Dragofeu": 3, "Louve": 2, "Snake" : 1}
var next_treshold: int = 10
var speed_multiplier: float = 1.0

enum GameState { WAITING, RUNNING, LOST }
var game_state: GameState = GameState.WAITING

func set_state(new_state: GameState) -> void:
	game_state = new_state
	match game_state:
		GameState.RUNNING:
			timer_spawn.start()
			#for i in range(5):
			#	monster_spawner(i)
		GameState.LOST:
			hud.game_over_visible()
			vivi_lost.play()
			timer_spawn.stop()
			for child in get_children():
				if child is Monster:
					child.queue_free()
		GameState.WAITING:
			pass
			
func _ready() -> void:
	hud.lives_update(5)
	hud.score_update(0)
	hud.difficulty_update(1)
	#set_state(GameState.RUNNING)
	hud.start_pressed.connect(on_start_pressed)
	timer_spawn.timeout.connect(timer_end)
	timer_laser.timeout.connect(laser_disappeard)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		laser.play()
		laser_line.clear_points()
		laser_line.add_point(laser_origin.global_position)
		laser_line.add_point(laser_origin.get_global_mouse_position())
		laser_line.visible = true
		laser_line_2.clear_points()
		laser_line_2.add_point(laser_origin_2.global_position)
		laser_line_2.add_point(laser_origin.get_global_mouse_position())
		laser_line_2.visible = true
		timer_laser.start()

func laser_disappeard() -> void:
	laser_line.visible = false
	laser_line_2.visible = false

func timer_end() -> void:
	monster_spawner(0)

func monster_spawner(index: int) -> void:
	var monster : Monster = monster_scenes.pick_random().instantiate()
	monster.position = Vector2(- 150 + index * 200, 930)
	monster.target = target_bonbons
	monster.died.connect(on_monster_died)
	monster.has_reached_sweeties.connect(on_monster_reaches_sweeties)
	monster.speed *= speed_multiplier
	add_child(monster)

func on_monster_reaches_sweeties() -> void:
	miam_miam.play()
	lives -= 1
	hud.lives_update(lives)
	if lives <= 0 and game_state != GameState.LOST:
		set_state(GameState.LOST)
	
func on_monster_died(monster_name: String) -> void:
	monster_died.play()
	score += points_by_monsters.get(monster_name, score)
	hud.score_update(score)
	if score >= next_treshold:
		timer_spawn.wait_time /= 1.2
		speed_multiplier *= 1.2
		hud.difficulty_update(speed_multiplier)
		next_treshold += 10
	

func on_start_pressed() -> void:
	set_state(GameState.RUNNING)
	hud.button_start.visible = false
	
	
