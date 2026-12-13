extends Area2D

@onready var player=get_tree().current_scene.get_node("Player")
@onready var level=$".."/".."

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player):
		player.timer=10
		level.respawn_objects()
