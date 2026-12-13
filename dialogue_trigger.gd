extends Area2D

@onready var main=get_tree().current_scene
@onready var player=main.get_node("Player")
@export var dialogue:String
@export var expression:String
var triggered:=false

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player) and not triggered:
		triggered=true
		player.get_node("CanvasLayer").write([[expression,dialogue]])
