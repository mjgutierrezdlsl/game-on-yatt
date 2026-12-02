extends Area2D

@onready var game_manager: GameManager = %GameManager
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_manager.all_triggers_pressed.connect(_on_all_triggers_pressed)

func _on_all_triggers_pressed(status:bool):
	if status == true:
		animated_sprite.play("open")
	else:
		animated_sprite.play("closed")
