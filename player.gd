extends CharacterBody2D

const SPEED := 300.0
const JUMP_VELOCITY := -400.0

@onready var _animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
# Add gravity (apply to Y only using a float gravity value)
	if not is_on_floor():
		var gravity_val := ProjectSettings.get_setting("physics/2d/default_gravity") as float
		velocity.y += gravity_val * delta

# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor_only():
		velocity.y = JUMP_VELOCITY

# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("Left", "Right")
	if direction != 0.0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

# Apply movement (Godot 4 CharacterBody2D style)
	move_and_slide()

# Play "Fly" when moving; stop when idle
	if direction != 0.0:
		_animated_sprite.play("Fly")
		_animated_sprite.flip_h = direction < 0.0  # optional: face the movement direction
	else:
		_animated_sprite.stop()

func win(): 
	print("You Won!")
