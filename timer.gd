extends Node2D

@export var coin_scene: PackedScene # Drag your AirCoin scene into this slot in the Inspector!
@onready var timer = $Timer

func _ready():
	timer.wait_time = randf_range(3.0, 6.0) # Spawns a coin every 3 to 6 seconds

func _on_timer_timeout():
	var coin = coin_scene.instantiate()
	
	# Set random spawn coordinates (Adjust these numbers to fit the pixel size of your map)
	var random_x = randf_range(0, 1000) 
	var random_y = randf_range(0, 800)
	
	coin.global_position = Vector2(random_x, random_y)
	add_child(coin)
	
	# Randomize the time for the NEXT coin
	timer.wait_time = randf_range(3.0, 6.0)
