extends CharacterBody2D

var speed = 300.0
var rotation_speed = 10.0

# --- Survival Variables ---
var max_oxygen = 100.0
var current_oxygen = 100.0
var drain_rate = 5.0 # Drains 5 oxygen per second

@onready var animated_sprite = $AnimatedSprite2D

# This creates a slot in the Inspector to drop your health bar into
@export var ui_health_bar: TextureProgressBar 

func _physics_process(delta):
	# 1. Movement Logic
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if input_dir != Vector2.ZERO:
		velocity = input_dir * speed
		animated_sprite.play("movement")
		var target_angle = velocity.angle() + deg_to_rad(90.0)
		animated_sprite.rotation = lerp_angle(animated_sprite.rotation, target_angle, rotation_speed * delta)
	else:
		velocity = Vector2.ZERO
		animated_sprite.play("idle")

	move_and_slide()

	# 2. Oxygen Drain Logic
	current_oxygen -= drain_rate * delta
	
	# Update the visual health bar if it's connected
	if ui_health_bar:
		ui_health_bar.value = current_oxygen
		
	if current_oxygen <= 0:
		get_tree().reload_current_scene() # Player drowns! Level resets.

# 3. The Refill Function (Triggered by the coin)
func add_oxygen(amount):
	current_oxygen = min(current_oxygen + amount, max_oxygen)
