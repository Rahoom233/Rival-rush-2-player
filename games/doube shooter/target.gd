extends Node2D

var current_speed: int
var is_hit: bool = false
enum sides {Left, Right}
var my_side: sides

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	
	var rand_i = randi_range(0, 2)
	match rand_i:
		0:
			current_speed = 30
		1:
			current_speed = 50
		2:
			current_speed = 70
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position.x += current_speed * _delta
	
	if position.x >= 2000:
		queue_free() 


func hit() -> void:
	if is_hit:
		return
	
	is_hit = true
	var s = current_speed
	current_speed = 0
	$AnimatedSprite2D.play("roll")
	await $AnimatedSprite2D.animation_finished
	await get_tree().create_timer(0.5).timeout
	
	current_speed = s
