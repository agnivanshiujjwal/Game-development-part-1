extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body):
	print("you died")
	Engine.time_scale = 0.5
	
	# Safe check (warna error aa sakta hai agar CollisionShape2D na mile)
	var cs = body.get_node_or_null("CollisionShape2D")
	if cs:
		cs.queue_free()
	
	timer.start()

func _on_timer_timeout():
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
