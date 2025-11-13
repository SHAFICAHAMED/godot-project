extends CharacterBody2D

class_name Tappy





const GRAVITY:float = 1000.0
const POWER:float = -350.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var sound: AudioStreamPlayer2D = $Sound

func _ready() -> void:
	velocity=Vector2(0,POWER)

func _physics_process(delta: float) -> void:
	velocity.y+= GRAVITY *delta
	fly()
	move_and_slide()
	if is_on_floor():
		die()

func fly()->void:
	if Input.is_action_just_pressed("fly"):
		velocity.y=POWER
		anim_player.play("POWER")

func die()-> void:
	animated_sprite_2d.stop()
	sound.stop()
	set_physics_process(false)
	SignalManger.on_plane_died.emit()
