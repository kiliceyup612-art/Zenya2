extends Control

var touch_index = -1
var joystick_vector = Vector2.ZERO
var knob_position = Vector2.ZERO

@export var radius = 80.0

func _ready():
    queue_redraw()

func _gui_input(event):
    if event is InputEventScreenTouch:
        if event.pressed and touch_index == -1:
            touch_index = event.index
            update_joystick(event.position)
        elif not event.pressed and event.index == touch_index:
            touch_index = -1
            joystick_vector = Vector2.ZERO
            knob_position = Vector2.ZERO
            queue_redraw()

    elif event is InputEventScreenDrag and event.index == touch_index:
        update_joystick(event.position)

func update_joystick(pos):
    var center = size / 2
    var offset = pos - center
    joystick_vector = offset.limit_length(radius) / radius
    knob_position = joystick_vector * radius
    queue_redraw()

func _draw():
    var center = size / 2
    draw_circle(center, radius, Color(0.2, 0.2, 0.2, 0.5))
    draw_circle(center + knob_position, radius * 0.4, Color(0.8, 0.8, 0.8, 0.8))
