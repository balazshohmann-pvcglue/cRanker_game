extends AnimatedSprite2D

var sprite_time=0.0

func _process(delta: float) -> void:
	sprite_time+=delta
	position.y=sin(sprite_time * 20) * 6.0
