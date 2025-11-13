extends Node


const COMPLAX_TRANSITION = preload("res://Scenes/complaxtransition/canvas_layer.tscn")
const MAIN:PackedScene = preload("res://Scenes/Main/main.tscn")
const SIMPLE_TRANSITION:PackedScene = preload("res://Scenes/simpletransition/simple_transition.tscn")
const GAME:PackedScene = preload("res://Scenes/Game/game.tscn")


const SCROLL_SPEED:float=120.0
const GROUP_PLANE:String="Plane"

var next_scene:PackedScene
func load_next_scene(ns:PackedScene)->void:
	next_scene=ns
	#get_tree().change_scene_to_packed(SIMPLE_TRANSITION)
	var cxt=COMPLAX_TRANSITION.instantiate()
	add_child(cxt)
	
	
func load_game_scene()->void:
	#get_tree().change_scene_to_packed(GAME)
	load_next_scene(GAME)


func load_main_scene()->void:
	#get_tree().change_scene_to_packed(MAIN)
	load_next_scene(MAIN)
