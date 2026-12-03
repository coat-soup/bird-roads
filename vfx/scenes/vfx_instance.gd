class_name VFXInstance
extends Node3D

@export var play_on_awake : bool = true
@export var lod_dist : float = 200

@export var anim : AnimationPlayer
@export var lod_anim : AnimationPlayer


func _ready() -> void:
	if play_on_awake:
		await get_tree().process_frame
		start_vfx()

func start_vfx():
	var do_lod : bool = global_position.distance_to(GameManager.player.global_position) >= lod_dist
	
	if !do_lod:
		$LowLOD.visible = false
		anim.play("vfx_play")
	else:
		$HighLOD.visible = false
		lod_anim.play("vfx_play")
