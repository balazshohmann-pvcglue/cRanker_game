extends Node2D

@onready var earth_cam=$Earth_cam
@onready var player_cam=$Player_cam
@onready var circle=$Earth_cam/TextureProgressBar
@onready var rainbow=$Earth_cam/Rainbow
@onready var thx=$Earth_cam/Thx

var timer=0.0
var progress=0.0
var color=0

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	timer+=delta
	if timer<0.3:
		print(progress)
		earth_cam.make_current()
		earth_cam.zoom=lerp(earth_cam.zoom,Vector2(0.3,0.3),0.6)
	elif timer<2: pass
	elif timer<4:
		player_cam.make_current()
	elif timer<5:
		earth_cam.make_current()
		if progress==0: progress=2
		else: progress+=0.1*delta
	elif timer<6:
		player_cam.make_current()
	elif timer<7:
		earth_cam.make_current()
		if progress<5: progress=5
		else: progress+=0.6*delta
	elif timer<8:
		player_cam.make_current()
	elif timer<9:
		earth_cam.make_current()
		if progress<9.5: progress=9.5
		else: progress+=1*delta
	elif timer<9.5:
		player_cam.make_current()
	elif timer<10:
		earth_cam.make_current()
		if progress<14: progress=14
		else: progress+=7*delta
	elif timer<10.5:
		player_cam.make_current()
	elif timer<11:
		earth_cam.make_current()
		if progress<32: progress=32
		else: progress+=7*delta
	elif timer<11.3:
		player_cam.make_current()
	elif timer<11.6:
		earth_cam.make_current()
		if progress<56: progress=56
		else: progress+=10*delta
	elif timer<11.9:
		player_cam.make_current()
	elif timer<13:
		earth_cam.make_current()
		if progress<70: progress=70
		else: progress+=100*delta
	elif timer<15:
		rainbow.visible=true
	else:
		thx.visible=true
		thx.modulate.a=clampf((timer - 15.0) / 2.0, 0.0, 1.0)
		
	@warning_ignore("integer_division")
	color=int(progress)/10
	circle.texture_progress=load("res://Visuals/Crank_Timer-ezgif-split/Crank_Timer-png-frames/color_"+str((color+1)%7)+".png")
	if color>0:
		circle.texture_under=load("res://Visuals/Crank_Timer-ezgif-split/Crank_Timer-png-frames/color_"+str(color%7)+".png")
	else: circle.texture_under=null
	circle.value=progress-color*10
