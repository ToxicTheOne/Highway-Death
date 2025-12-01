extends Node2D

class_name Gun



# Info


# Components
@onready var bullet_component : PackedScene

# Variables
@onready var can_shoot : bool = true
@export var shoot_wait_time : float
@export var look_at_mouse : bool = true

# Nodes
@export var player_node : CharacterBody2D
@export var bulletname : String

func _ready():
	get_bullet()


func _process(_delta: float) -> void:
	if look_at_mouse == true:
		self.look_at(get_global_mouse_position())


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot") and can_shoot or Input.is_action_pressed("shoot") and can_shoot:
		shoot()



func shoot():
	var bullet = bullet_component.instantiate()
	can_shoot = false
	
	bullet.global_position = self.global_position
	$/root/Main.add_child(bullet)
	
	bullet.bullet_direction = (get_global_mouse_position() - global_position).normalized()
	bullet.look_at(get_global_mouse_position())
	
	await get_tree().create_timer(shoot_wait_time).timeout
	
	can_shoot = true


func get_bullet():
	match bulletname:
		"bullet":
			bullet_component = Autoload.bullet_nodes[0]
