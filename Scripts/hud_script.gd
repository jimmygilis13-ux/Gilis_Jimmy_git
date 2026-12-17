extends CanvasLayer
class_name HUD

@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart
@onready var label_game_over: Label = %LabelGameOver
@onready var label_difficulty: Label = %LabelDifficulty

signal start_pressed

func _ready() -> void:
	button_start.pressed.connect(on_button_start_pressed)
	
func on_button_start_pressed() -> void:
	start_pressed.emit()

func score_update(amount: int) -> void:
	label_score.text = "SCORE : %d" % amount
	
func lives_update(amount: int) -> void:
	var singular: String = "LIFE"
	var plural: String = "LIVES"
	if amount == 1 :
		label_lives.text = "%s : %d" % [singular, amount]
	
	else:
		label_lives.text = "%s : %d" % [plural, amount]

func difficulty_update(multiplier: float) -> void:
	label_difficulty.text ="DIFFICULTY : x %.1f" % multiplier

func game_over_visible() -> void:
	label_game_over.visible = true
