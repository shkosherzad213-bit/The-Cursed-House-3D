
extends CharacterBody3D

@export var speed = 4.0

func _ready():
    add_to_group("player")

func _physics_process(delta):
    var input_dir = Input.get_vector(
        "ui_left", "ui_right",
        "ui_up", "ui_down"
    )

    var direction = Vector3(input_dir.x, 0, input_dir.y)
    direction = transform.basis * direction

    velocity.x = direction.x * speed
    velocity.z = direction.z * speed

    if not is_on_floor():
        velocity.y -= 9.8 * delta

    move_and_slide()

