
extends CharacterBody3D

@export var speed = 4.0
@export var mouse_sensitivity = 0.002

func _ready():
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta):
    var input_dir = Input.get_vector(
        "ui_left", "ui_right",
        "ui_up", "ui_down"
    )
    var direction = Vector3(input_dir.x, 0, input_dir.y)
    direction = transform.basis * direction

    velocity.x = direction.x * speed
    velocity.z = direction.z * speed
    velocity.y -= 9.8 * delta

    move_and_slide()
