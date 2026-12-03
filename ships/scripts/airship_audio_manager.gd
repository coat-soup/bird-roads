class_name AirshipAudioManager
extends Node3D

@onready var airship: Airship = $"../.."

@onready var engine_sounds: AudioStreamPlayer3D = $EngineSounds

var engine_intensity : float = 0

func _ready() -> void:
	engine_sounds.play()

func _process(delta: float) -> void:
	var target_intensity : float = abs(airship.movement.thrust_input)
	if airship.thrust_ratio == 0: target_intensity = 0.0
	engine_intensity = lerp(engine_intensity, target_intensity, delta * 2.0)
	engine_sounds.pitch_scale = lerp(0.01, 1.5, engine_intensity)
	engine_sounds.volume_db = lerp(-50.0, 5.0, engine_intensity * lerp(0.5, 1.0, airship.thrust_ratio))
