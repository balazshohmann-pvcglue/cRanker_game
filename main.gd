extends Node2D

var slow_audio=preload("res://Sounds/Oszlop - dszem 2B (slow thingy loopin).mp3")
var medium_audio=preload("res://Sounds/Oszlop - dszem  3B (medium thingy loopin).mp3")
var fast_audio=preload("res://Sounds/Oszlop - dszem 1B (fast thingy loopin).mp3")
var boss_intro_audio=preload("res://Sounds/Oszlop - BOSS the fight (intro).mp3")
var boss_audio=preload("res://Sounds/Oszlop - BOSS the fight (loopin).mp3")
@onready var slow=$Slow
@onready var medium=$Medium
@onready var fast=$Fast
@onready var intro=$Boss_intro
@onready var boss=$Boss
var music_time:=0.0

var current_level
var level_number:=1
var screen_number:=0
var pause=false
var intro_played=false
var play_boss=false

var player
var camera

func _ready() -> void:
	slow.stream=slow_audio
	medium.stream=medium_audio
	fast.stream=fast_audio
	intro.stream=boss_intro_audio
	boss.stream=boss_audio

func cutscene():
	current_level.queue_free()
	camera.queue_free()
	player.queue_free()
	var ending=load("res://cutscene.tscn").instantiate()
	add_child(ending)

func make_player():
	player=load("res://player.tscn").instantiate()
	add_child(player)
	camera=load("res://camera_2d.tscn").instantiate()
	add_child(camera)
	player.camera=camera
	camera.player=player

func enter_level(number:int,screen=0)->void:
	level_number=number
	screen_number=screen
	if current_level:
		current_level.queue_free()
	var new_level=load("res://level_"+str(number)+("_"+str(screen) if screen!=0 else "")+".tscn").instantiate()
	add_child(new_level)
	current_level=new_level
	player.spawn()

func _process(delta: float) -> void:
	var bpm:float
	if player==null:
		if not screen_number==6:
			bpm=114
			if pause:
				slow.stop()
			if not slow.playing and not pause:
				slow.play(fmod(music_time*60/114,slow.stream.get_length()))
	elif screen_number==6:
		fast.stop()
		medium.stop()
		slow.stop()
		if not play_boss:
			if not intro.playing:
				if not intro_played:
					intro_played=true
					intro.play()
				else: play_boss=true
		else:
			if not boss.playing:
				boss.play()
	elif player.timer<=10:
		bpm=114
		if not slow.playing:
			fast.stop()
			medium.stop()
			slow.play(fmod(music_time*60/114,slow.stream.get_length()))
	elif player.power<4:
		bpm=135
		if not medium.playing:
			fast.stop()
			slow.stop()
			medium.play(fmod(music_time*60/135,medium.stream.get_length()))
	elif not fast.playing:
		slow.stop()
		medium.stop()
		fast.play(fmod(music_time*60/170,fast.stream.get_length()))
		bpm=170
	
	music_time+=delta*bpm/60
