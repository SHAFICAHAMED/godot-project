extends CharacterBody2D

class_name EnemyBase

const FALL_OF_Y:float=200.0

@export var point:int=1
@export var speed:float=30.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


var _gravitiy:float=800.0
var _player_ref:Player

func  _ready() -> void:
	_player_ref = get_tree().get_first_node_in_group(Constant.PLAYER_GROUP)
	if _player_ref==null:
		queue_free()

func _physics_process(delta: float) -> void:
	pass


func die():
	SingleHub.emit_on_create_object(global_position,Constant.ObjectType.EXPLOSION)
	set_physics_process(false)
	queue_free()

func _on_hit_box_area_entered(area: Area2D) -> void:
	die()

func flip_me():
	animated_sprite_2d.flip_h=\
	_player_ref.global_position.x>global_position.x

func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	pass # Replace with function body.
