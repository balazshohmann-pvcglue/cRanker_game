extends Node2D

@onready var player=get_tree().current_scene.get_node("Player")
@onready var speech=player.get_node("CanvasLayer")
@onready var main=get_tree().current_scene

func _ready() -> void:
	if main.level_number==1 and main.screen_number==0:
		speech.write([["Talk","Hello and welcome to [wave]cRanker!"],["Manual","You can use WASD to move around and Space to jump, but I mean surely you’ve played a platformer game before."],["Talk","Anyways, jump up the walls over there to reach the elevator, it will take you to the next level."]])
	elif main.level_number==1 and main.screen_number==1:
		speech.write([["Manual","Pressing S will initiate a slide, giving you a short burst of momentum and letting you fit through small gaps."],["Talk","This level also features the game's main mechanic:\nCranks!"],["._.","Collecting a crank will refill your remaining time to live."]])
	elif main.level_number==1 and main.screen_number==2:
		speech.write([["Meh","You can press R to restart a level."]])
	elif main.level_number==1 and main.screen_number==3:
		speech.write([["Crazy","I think I've figured it out.\nYou can break these blocks if you have at least [color=orange][wave]two power."]])
	elif main.level_number==1 and main.screen_number==4:
		speech.write([["Crazy","[shake]Hey Clanker![/shake] You should calm down a little now. This is getting seriously out of control."],["Manual","I just found out that if you get to [wave][color=purple]power 4[/color][/wave] you will be able to use a [rainbow]grappling hook[/rainbow]."],["Stare","You should avoid that.\n[shake]Or else..."]])
	elif main.level_number==1 and main.screen_number==5:
		speech.write([["Crazy","Okay, this has gone on for long enough.\n[shake]Let's end this."],["Stare","Your better self awaits you in the next room and it will not be kind to [shake]inferior[/shake] models."]])
	elif main.level_number==1 and main.screen_number==6:
		speech.write([["Crazy","[shake]Die."]])
func respawn_objects():
	for crank in $Cranks.get_children():
		crank.respawn()
	for block in $Blocks.get_children():
		block.respawn()
	for enemy in $Enemies.get_children():
		enemy.respawn()
	if main.level_number==1 and main.screen_number==6:
		$Dev_boss.respawn()
