extends Control

@onready var game_over_label: Label = $GameOverLabel
@onready var space_label: Label = $SpaceLabel
@onready var game_over_sound: AudioStreamPlayer = $GameOverSound
@onready var timer: Timer = $Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	SignalManger.on_plane_died.connect(_on_player_die)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if space_label.visible and Input.is_action_just_released("fly"):
		GameManager.load_main_scene()
	
func _on_player_die()->void:
	show()
	timer.start()
	game_over_sound.play()
	ScoreManger.stor_high_score_in_file()

func _on_timer_timeout() -> void:
	game_over_label.hide()
	space_label.show()
