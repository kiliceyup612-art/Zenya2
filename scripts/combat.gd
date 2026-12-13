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

    var player = get_parent()
    var target = player.get_node_or_null("../TrainingDummy")

    if target:
        var distance = player.global_position.distance_to(target.global_position)

        if distance <= attack_range:
            print("EĞİTİM KUKLASINA 10 HASAR!")

    await get_tree().create_timer(cooldown).timeout
    can_attack = true
