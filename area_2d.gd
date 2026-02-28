extends Area2D

func _ready():
	# The coin will wait 5 seconds, then delete itself if not collected
	await get_tree().create_timer(5.0).timeout
	queue_free()

func _on_body_entered(body):
	if body.is_in_group("PlayerGroup"):
		if body.has_method("add_oxygen"):
			body.add_oxygen(25.0)
		queue_free()
