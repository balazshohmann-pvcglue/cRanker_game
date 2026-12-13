extends CanvasLayer

@onready var main=get_tree().current_scene
@onready var label=$RichTextLabel
@onready var dev=$Dev
@onready var bubble=$Speech_bubble
@onready var click=$Label
@onready var sound1=$Dev/Dev1
@onready var sound2=$Dev/Dev2
@onready var sound3=$Dev/Dev3
@onready var sound4=$Dev/Dev4

var character:int
const DEF_TYPING_DELAY=0.02
var typing_delay=DEF_TYPING_DELAY
var text
var line:String
var line_num:int
var writing=false
var random


func _process(delta: float) -> void:
	if not writing:
		if main.screen_number==6:
			dev.visible=false
		label.visible=false
		bubble.visible=false
		click.visible=false
		if random<1: dev.play("Stare")
		elif random<2: dev.play("Sus")
		elif random<3: dev.play("Crazy")
		elif random<4: dev.play("Uwu")
		elif random<8: dev.play("._.")
		else: dev.play("Meh")
	else:
		label.visible=true
		bubble.visible=true
		click.visible=true
		typing_delay-=delta
		if typing_delay<=0: 
			typing_delay=DEF_TYPING_DELAY
			character+=1
		line=text[line_num][1]
		dev.play(text[line_num][0])
		label.text=line
		label.visible_characters=character
		if character<line.length():
			var rand=randi_range(0,3)
			if rand==0: 
				sound1.pitch_scale=randf_range(0.9,1.1)
				sound1.play()
			elif rand==1: 
				sound2.pitch_scale=randf_range(0.9,1.1)
				sound2.play()
			elif rand==2:
				sound3.pitch_scale=randf_range(0.9,1.1)
				sound3.play()
			elif rand==4:
				sound4.pitch_scale=randf_range(0.9,1.1)
				sound4.play()
		if Input.is_action_just_pressed("lmb"):
			if character<line.length(): character=line.length()
			elif line_num>=text.size()-1:
				dev.stop()
				writing=false
				random=randi_range(0,10)
			else: 
				line_num+=1
				character=0

func write(szoveg):
	dev.stop()
	if not writing:
		text=szoveg
		character=1
		line_num=0
		writing=true
	else:
		character=1
		for i in len(szoveg):
			text.insert(line_num,szoveg[i])
		text.insert(line_num+1,["Look","As I was saying:"])
