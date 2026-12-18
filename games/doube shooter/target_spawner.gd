extends Marker2D

const TARGET = preload("uid://dw6uppdnhgkwc")
@export_enum("Left", "Right") var my_side: int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	$Timer.wait_time = randi_range(1, 4)
	var target = TARGET.instantiate()
	target.global_position = global_position
	
	if my_side == 0:
		target.my_side = 0
	elif my_side == 1:
		target.my_side = 1
	
	get_tree().current_scene.add_child(target)
	$Timer.start()
	
