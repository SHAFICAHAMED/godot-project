extends Control

@onready var score: Label = $Score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalManger.on_score_unpdate.connect(on_score_update)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_score_update(scores:int):
	score.text=str(scores)
