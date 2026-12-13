extends Area2D


@onready var main=get_tree().current_scene
@onready var player=main.get_node("Player")
var timer=0.3
var triggered=false

func _process(delta: float) -> void:
	if get_overlapping_bodies().has(player) and visible and not triggered:
		triggered=true
		timer=0.1
	if triggered:
		timer-=delta
		player.timer+=800*delta
	if timer<=0:
		main.cutscene()
