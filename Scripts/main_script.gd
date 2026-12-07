extends Node

@onready var hud: HUD = %HUD
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		audio_stream_player_2d.play()
