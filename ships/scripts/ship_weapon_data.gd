class_name ShipWeaponData
extends Resource

@export var name : String
@export var prefab_path : String

enum ShipWeaponType {HEAVY_CANON, LIGHT_CANNON, ROCKET}
@export var type : ShipWeaponType

@export_enum("Small", "Medium", "Large", "Extra Large") var size : int

@export var damage : int = 20
@export var damage_radius : float = 0 ## 0 for direct impact, >0 for explosion
@export var turn_speed : float = 4
@export var fire_rate : float = 3
@export var shell_speed : float = 100

@export var knockback : float = 20

@export var pilot_controlled : bool = false
@export var continuous_fire : bool = false
