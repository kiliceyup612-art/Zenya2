extends Node

signal attack_requested(damage: int, attack_range: float)

@export var damage: int = 10
@export var attack_range: float = 3.0
@export var cooldown: float = 1.0

var can_attack = true

func attack():
    if not can_attack:
        return

    can_attack = false
    attack_requested.emit(damage, attack_range)

    await get_tree().create_timer(cooldown).timeout
    can_attack = true
