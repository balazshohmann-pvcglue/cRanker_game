extends StaticBody2D

@export var value=1
@onready var boss=$"../../Dev_boss"

func _process(_delta: float) -> void:
	if boss.hurt>=value:
		die()

func die():
	collision_layer=0

func respawn():
	collision_layer=1
