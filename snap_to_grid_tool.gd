@tool
extends Node3D

@export var x_axis : bool = true
@export var y_axis : bool = true
@export var z_axis : bool = true

@export var positioning_step : Vector3 = Vector3(1, 1, 1)
@export var positioning_offset : Vector3 = Vector3(0.5, 0.5, 0.5)
@export var position_offset : Vector3 = Vector3(0, 0, 0)
@export var scaling_step : Vector3 = Vector3(1, 1, 1)

func _init():
    if Engine.is_editor_hint():
        set_notify_transform(true)

func _notification(what):
    if what == NOTIFICATION_TRANSFORM_CHANGED and Engine.is_editor_hint():
        snap_to_grid()

func snap_to_grid():
    # Snap position
    if x_axis:
        position.x = round((position.x + position_offset.x) / positioning_step.x) * positioning_step.x - position_offset.x
    if y_axis:
        position.y = round((position.y + position_offset.y) / positioning_step.y) * positioning_step.y - position_offset.y
    if z_axis:
        position.z = round((position.z + position_offset.z) / positioning_step.z) * positioning_step.z - position_offset.z
    
    # Snap scale
    var scale_step = positioning_step
    scale.x = round(scale.x / scale_step.x) * scale_step.x
    scale.y = round(scale.y / scale_step.y) * scale_step.y
    scale.z = round(scale.z / scale_step.z) * scale_step.z
