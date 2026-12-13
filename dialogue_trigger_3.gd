extends Area2D

@onready var main=get_tree().current_scene
@onready var player=main.get_node("Player")
var triggered:=false

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player) and not triggered:
		triggered=true
		player.get_node("CanvasLayer").write([["Uwu","Terrifying, I know. It has legs and everything."],["._.","Mostly just legs.\nOh, and it operates on a [rainbow][wave]battery[/wave][/rainbow]."],["Crazy","Way cooler than some [shake]wind-up clanker[/shake]!"]])
		player.cranked_up=true
