extends Area2D

@onready var player=get_tree().current_scene.get_node("Player")
@onready var bounds=$ColorRect

@export var camera_direction:=Vector2i(-1,-1)

func _ready() -> void:
	bounds.visible=false

func _process(_delta: float) -> void:
	if get_overlapping_bodies().has(player):
		player.camera.level_bounds=Rect2(bounds.global_position,bounds.size)
		player.camera.direction=camera_direction
