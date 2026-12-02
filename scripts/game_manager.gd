extends Node
class_name GameManager

@export var triggers:Array[Trigger] = []

signal all_triggers_pressed(status:bool)

var triggers_pressed := 0

func _ready() -> void:
	for trigger in triggers:
		trigger.is_pressed.connect(_on_trigger_pressed)

func _on_trigger_pressed(pressed:bool):
	if pressed:
		triggers_pressed += 1
	else:
		triggers_pressed -= 1

func _process(delta: float) -> void:
	all_triggers_pressed.emit(triggers_pressed == triggers.size())
