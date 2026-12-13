extends Node2D

@onready var player=$"../.."
@onready var key=$Key
@onready var heading=$Name
@onready var timer=$Timer
@onready var screen=$Screen
@onready var egyes=$Egyes
@onready var tizes=$Tizes
#var timer_sheet=preload("res://Visuals/Timer_sheet.png")

const screen_colors=[
	Vector2(4,0),
	Vector2(6,0),
	Vector2(0,1),
	Vector2(2,1),
	Vector2(4,1),
	Vector2(6,1),
	Vector2(0,2)
]
const NUMBERS=[
	Vector2(4,5),
	Vector2(3,4),
	Vector2(4,4),
	Vector2(5,4),
	Vector2(6,4),
	Vector2(7,4),
	Vector2(0,5),
	Vector2(1,5),
	Vector2(2,5),
	Vector2(3,5),
	
	Vector2(2,3),
	Vector2(3,3),
	Vector2(4,3),
	Vector2(5,3),
	Vector2(6,3),
	Vector2(7,3),
	Vector2(0,4),
	Vector2(1,4),
	Vector2(2,4)
]
var color:=0

func _process(_delta: float) -> void:
	timer.texture_progress=load("res://Visuals/Crank_Timer-ezgif-split/Crank_Timer-png-frames/color_"+str((color+1)%7)+".png")
	if color>0:
		timer.texture_under=load("res://Visuals/Crank_Timer-ezgif-split/Crank_Timer-png-frames/color_"+str(color%7)+".png")
	else: timer.texture_under=null
	
	screen.region_rect=Rect2(screen_colors[color%7].x*1500,screen_colors[color%7].y*800,1500,800)
	
	key.rotation=-1*(timer.value/10.0)*TAU
	
	if player.power>0: 
		heading.region_rect=Rect2(3000,0,1500,800)
		display(player.power)
	else: 
		heading.region_rect=Rect2(1500,0,1500,800)
		display(ceil(player.timer))
	
	
func display(stuff:int):
	if stuff<10:
		tizes.visible=false
	else: 
		tizes.visible=true
		tizes.region_rect=Rect2(NUMBERS[floor(stuff/10.0)+9].x*1500,NUMBERS[floor(stuff/10.0)+9].y*800,1500,800)
	egyes.region_rect=Rect2(NUMBERS[stuff%10].x*1500,NUMBERS[stuff%10].y*800,1500,800)
	
