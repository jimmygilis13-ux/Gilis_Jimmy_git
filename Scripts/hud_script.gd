extends CanvasLayer
class_name HUD

@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart

func score_update(amount: int) -> void:
	label_score.text = "SCORE : %d" % amount
	
func lives_update(amount: int) -> void:
	label_lives.text = "LIVES : %d" % amount
