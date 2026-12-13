extends Button

signal attack_pressed

func _ready():
    text = "SALDIR"
    pressed.connect(_on_attack_pressed)

func _on_attack_pressed():
    attack_pressed.emit()
