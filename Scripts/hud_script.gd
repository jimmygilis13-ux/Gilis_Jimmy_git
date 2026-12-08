extends CanvasLayer
class_name HUD

@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart

func score_update(amount: int) -> void:
	label_score.text = "SCORE : %d" % amount
	
func lives_update(amount: int) -> void:
	var singulier: String = "LIFE "
	var pluriel: String = "LIVES "
	if amount == 1 :
		label_lives.text = "%s : %d" % [singulier, amount]
	
	else:
		label_lives.text = "%s : %d" % [pluriel, amount]
