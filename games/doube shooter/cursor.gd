extends Node2D

var turn: bool = false
var touching_banner: bool = false

@export var cursor: Texture2D

@export_enum("Left", "Right") var side: int
@export var input: Key

@export var speed: int = 30

var start_position: Vector2
var area: Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_position = global_position
	
	$Sprite2D.texture = cursor


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_key_pressed(input):
		turn = true
	
	if turn:
		position.y += -speed * delta
	elif side == 0:
		position.x += speed * delta
	elif side == 1:
		position.x += -speed * delta
	
	
	if turn and touching_banner and Input.is_key_pressed(input) and area:
		var parent = area.get_parent()
		
		if parent.has_method("hit"):
			parent.hit()

func restart() -> void:
	var old_speed = speed
	speed = 0
	
	self_modulate = Color(0.16, 0.16, 0.16, 1.0)
	global_position = start_position
	turn = false
	await get_tree().create_timer(1).timeout
	self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	speed = old_speed
	
	

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	await get_tree().create_timer(0.2).timeout
	restart()


func _on_area_2d_area_entered(a: Area2D) -> void:
	touching_banner = true
	area = a


func _on_area_2d_area_exited(a: Area2D) -> void:
	touching_banner = false
	area = null
