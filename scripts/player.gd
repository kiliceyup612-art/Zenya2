extends CharacterBody3D

@export var speed: float = 5.0
@export var gravity: float = 9.8

@onready var combat = $Combat

func _physics_process(delta):
    var direction = Vector3.ZERO

    if Input.is_key_pressed(KEY_W):
        direction.z -= 1
    if Input.is_key_pressed(KEY_S):
        direction.z += 1
    if Input.is_key_pressed(KEY_A):
        direction.x -= 1
    if Input.is_key_pressed(KEY_D):
        direction.x += 1

    var joystick = get_node_or_null("/root/World/MobileControls/HUD/Joystick")

    if joystick and joystick.joystick_vector.length() > 0:
        direction.x = joystick.joystick_vector.x
        direction.z = joystick.joystick_vector.y

    direction = direction.normalized()

    velocity.x = direction.x * speed
    velocity.z = direction.z * speed

    if not is_on_floor():
        velocity.y -= gravity * delta

    move_and_slide()

func attack():
    combat.attack()
