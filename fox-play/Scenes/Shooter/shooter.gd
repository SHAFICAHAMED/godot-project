extends Node2D

class_name Shooter

@export var speed:float=50.0
@export var shoot_delay:float=0.7
@export var bullet_type:Constant.ObjectType  =\
			 Constant.ObjectType.BULLET_PLAYER

var _can_shoot:bool=true

@onready var shooter_timer: Timer = $ShooterTimer
@onready var sound: AudioStreamPlayer2D = $Sound



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shooter_timer.wait_time=shoot_delay

func shoot(direction:Vector2) -> void:
	if _can_shoot==false:
		return
	_can_shoot=false
	SingleHub.emit_on_create_bullet(
		global_position,
		direction,
		speed,
		bullet_type
	)
	shooter_timer.start()


func _on_shooter_timer_timeout() -> void:
	_can_shoot=true
