extends Node2D

const ENEMY_BULLET = preload("res://Scenes/Bullets/enemy_bullet.tscn")
const PLAYER_BULLET = preload("res://Scenes/Bullets/player_bullet.tscn")


func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("test") == true:
		var b=PLAYER_BULLET.instantiate()
		print(b)
		add_child(b)
