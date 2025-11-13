extends Node2D

const PIPES:PackedScene = preload("res://Scenes/Pipes/pipes.tscn")

@onready var timer: Timer = $Timer
@onready var spawn_u: Marker2D = $SpawnU
@onready var spawn_l: Marker2D = $SpawnL
@onready var pipes_holder: Node = $PipesHolder



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ScoreManger.set_score(0)
	SignalManger.on_plane_died.connect(_on_plane_died)
	spawn_pipes()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_pipes()->void:
	var new_pipes=PIPES.instantiate()
	var yp:float=randf_range(spawn_u.position.y,spawn_l.position.y)
	new_pipes.position=Vector2(spawn_l.position.x,yp)
	pipes_holder.add_child(new_pipes)


#func stop_pipes()->void:
	#timer.stop() 
	#for pipe in pipes_holder.get_children():
		#pipe.set_process(false)

func _on_timer_timeout() -> void:
	spawn_pipes()


func _on_plane_died() -> void:
	#stop_pipes()
	timer.stop()
