extends Parallax2D


const IMG_W=1920
const IMG_H=1080

@onready var sprite_2d: Sprite2D = $Sprite2D

@export var texture:Texture2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var scal_f=get_viewport_rect().size.y/IMG_H
	SignalManger.on_plane_died.connect(on_plan_die)
	sprite_2d.texture=texture
	sprite_2d.scale=Vector2(scal_f,scal_f)
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func on_plan_die()->void:
	var p=position
	autoscroll=Vector2.ZERO
	position=p
