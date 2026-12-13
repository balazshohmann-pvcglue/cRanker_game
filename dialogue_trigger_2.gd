extends Area2D

@onready var main=get_tree().current_scene
@onready var player=main.get_node("Player")
var triggered:=false

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player) and not triggered:
		triggered=true
		player.get_node("CanvasLayer").write([["Surprised","What just happened?\nWhy is your timer [color=blue]blue[/color] now???"],["._.","Did you just [shake]grow in power??!"]])
		player.cranked_up=true
