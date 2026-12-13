extends Button

signal attack_pressed

func _ready():
    text = "SALDIR"
    pressed.connect(_on_attack_pressed)

func _on_attack_pressed():
    var player = get_node_or_null("/root/World/Player")

    if player:
        player.attack()
