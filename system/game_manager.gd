extends Node

@export var ui : UIManager
@export var player : Player
@export var camera_shake : CameraShake

func _input(_event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_ESCAPE): get_tree().quit()

func _process(delta: float) -> void:
	pass
	#print("fps: %.2f" % (1.0/delta))
