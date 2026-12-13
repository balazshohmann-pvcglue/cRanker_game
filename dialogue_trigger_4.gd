extends Area2D

@onready var main=get_tree().current_scene
@onready var player=main.get_node("Player")
var triggered=false

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player) and player.power>0 and not triggered:
		triggered=true
		player.get_node("CanvasLayer").write([["Uwu","Hehe, you accidentally walked into the safe zone.\nSuits you right."]])
