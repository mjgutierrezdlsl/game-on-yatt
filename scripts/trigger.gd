extends Area2D

class_name Trigger

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var pressed:bool = false

signal is_pressed(pressed:bool)

func _on_body_entered(body: Node2D) -> void:
	animation_player.play("pressed")
	pressed = true
	is_pressed.emit(pressed)
	


func _on_body_exited(body: Node2D) -> void:
	animation_player.play("idle")
	pressed = false
	is_pressed.emit(pressed)
