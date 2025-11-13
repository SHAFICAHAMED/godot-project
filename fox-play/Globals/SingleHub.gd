extends Node

signal on_create_bullet(
	pos:Vector2,dir:Vector2,speed:float,
	ob_type:Constant.ObjectType
)

signal on_create_object(
	pos:Vector2,
	ob_type:Constant.ObjectType
)

func emit_on_create_bullet(pos:Vector2,dir:Vector2,speed:float,
	ob_type:Constant.ObjectType):
		on_create_bullet.emit(pos,dir,speed,ob_type)

func emit_on_create_object(pos:Vector2,ob_type:Constant.ObjectType):
		on_create_object.emit(pos,ob_type)
