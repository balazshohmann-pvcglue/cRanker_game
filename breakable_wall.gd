extends StaticBody2D

@onready var explosion=$Explosion
@onready var sprite=$Sprite2D
@onready var audio=$Explode_audio
var strength=2

func die():
	sprite.visible=false
	collision_layer=0
	explosion.visible=true
	explosion.play("Explode")
	audio.play()

func respawn():
	sprite.visible=true
	explosion.visible=false
	collision_layer=1
