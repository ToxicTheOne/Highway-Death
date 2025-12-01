extends CharacterBody2D

# Left = 0, Center = 1, Right = 2
enum Lanes {LEFT, CENTER, RIGHT} 

var current_lane = Lanes.CENTER

var speed = 1000


func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if Input.is_action_pressed("ui_left") and Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_right") and Input.is_action_pressed("ui_up"):                                           
		velocity = input_direction * speed * 0.8
	
	elif Input.is_action_pressed("ui_left") and Input.is_action_pressed("ui_down") or Input.is_action_pressed("ui_right") and Input.is_action_pressed("ui_down"):
		velocity = input_direction * speed * 0.8

	elif Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right"):
		velocity = input_direction * speed * 0.7
	
	else:
		velocity = input_direction * speed

func _physics_process(_delta: float) -> void:
	get_input()
	move_and_slide()
