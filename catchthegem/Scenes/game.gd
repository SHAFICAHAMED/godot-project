extends Node2D

const EXPLODE = preload("res://assets/explode.wav")

@export var gem_scene:PackedScene

@onready var timer: Timer = $Timer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var score_lable:Label=$Label
var _score:int=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_gem()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawn_gem() -> void:
	var new_gem=gem_scene.instantiate()
	var xpos:float=randf_range(50,1200)
	new_gem.on_gem_off_screen.connect(game_over)
	new_gem.position=Vector2(xpos,-50)
	
	add_child(new_gem)

func stop_all():
	timer.stop()
	for child in get_children():
		child.set_process(false)

func game_over():
	#print("game over")
	stop_all()
	play_dead()
func _on_timer_timeout() -> void:
	#print("Timei==i am working")
	spawn_gem()

func play_dead():
	audio_stream_player_2d.stop()
	audio_stream_player_2d.stream=EXPLODE
	audio_stream_player_2d.play()
func _on_area_2d_area_entered(area: Area2D) -> void:
	_score+=1
	score_lable.text="%04d" % _score
	audio_stream_player_2d.position=area.position
	audio_stream_player_2d.play()
	area.queue_free()
