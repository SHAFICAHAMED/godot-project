extends Control

@onready var higcorelabel: Label = $MarginContainer/Label4

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	higcorelabel.text=str(ScoreManger.get_high_score())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("fly"):
		GameManager.load_game_scene()
