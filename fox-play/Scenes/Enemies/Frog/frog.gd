extends EnemyBase

const JUMPL_VELOCITY_R:Vector2=Vector2(100,-150)
const JUMPL_VELOCITY_L:Vector2=Vector2(-100,-150)

var _seen_player:bool=false
var _can_jump:bool=false

@onready var jump_timer: Timer = $JumpTimer

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	velocity.y+=delta*_gravitiy 
	apply_jump()
	move_and_slide()
	flip_me()
	
	if is_on_floor() == true:
		velocity.x=0
		animated_sprite_2d.play("idle")
	
	
	

	
	
	
func apply_jump():
	if is_on_floor() == false or _can_jump == false:
		return
		
	if _seen_player == false:
		return
		
	velocity = JUMPL_VELOCITY_R if animated_sprite_2d.flip_h\
		else JUMPL_VELOCITY_L
		
	_can_jump = false 
	start_timer()
	animated_sprite_2d.play("jump")
	

func start_timer():
	jump_timer.wait_time=randf_range(2.0,3.0)
	jump_timer.start()

func _on_jump_timer_timeout() -> void:
	_can_jump = true 
	print("can_jump")


func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	if _seen_player == false:
		_seen_player = true
		start_timer()
