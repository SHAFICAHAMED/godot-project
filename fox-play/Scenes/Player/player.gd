extends CharacterBody2D

class_name  Player

@export var fall_off_Y:float=800.0

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var debug_label: Label = $DebugLabel
@onready var shooter: Shooter = $Shooter


const GRAVITY:float=690.0
const JUMP_SPEED:float=-270.0
const RUN_SPEED:float=120.0
const MAX_FALL:float=350.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _enter_tree() -> void:
	add_to_group(Constant.PLAYER_GROUP)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot"):
		var dir:=Vector2.LEFT if sprite_2d.flip_h else Vector2.RIGHT
		shooter.shoot(dir)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity.y+=GRAVITY*delta
	
	
	if is_on_floor() and Input.is_action_just_pressed("jump")== true:
		velocity.y = JUMP_SPEED
	velocity.x = RUN_SPEED * Input.get_axis("left","right")
	#sprite_2d.flip_h=true if velocity.x<0 else false
	if is_equal_approx(velocity.x,0.0)==false:
		sprite_2d.flip_h=velocity.x<0
	
	velocity.y = clampf(velocity.y,JUMP_SPEED,MAX_FALL)
	move_and_slide()
	updat_debug_label()
	fallen_off()
func updat_debug_label()->void:
		var ds:String=""
		ds+="Flaoor:%s\n" %[is_on_floor()]
		ds+="V:%.1f,%.1f\n" %[velocity.x,velocity.y]
		ds+="P:%.1f,%.1f" %[global_position.x,global_position.y]
		debug_label.text=ds 
		pass
		
func fallen_off():
	if global_position.y>fall_off_Y:
		queue_free()
