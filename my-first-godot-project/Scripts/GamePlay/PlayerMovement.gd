extends CharacterBody2D

# variabelen, @export is bijna dezelfde als [SerializeField] in Unity
@export var speed: float = 200
@export var gravity: float = 300
@export var jumpForce: float = -200
@export var jumpHoldTime = 0.4

var gameManager
var animator

func _ready():
	gameManager = get_tree().current_scene.get_node("GameManager")
	animator = $AnimatedSprite2D

# zoals FixedUpdate() in Unity
func _physics_process(delta):
	if gameManager.isPlaying:
		var x :float = HandleInput()
		ApplyGravity(delta)
		move_and_slide()
		PushBox(x)
		StartAnimation(x)

func HandleInput():
	var x: float = Input.get_action_strength("Right") - Input.get_action_strength("Left")
	velocity.x = x * speed;
	
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = jumpForce
	return x

func StartAnimation(pX):
	if !is_on_floor():
		animator.play("jumping")
		animator.flip_h = pX < 0
	elif pX != 0:
		animator.play("walking")
		animator.flip_h = pX < 0
	else:
		animator.play("idle")

func ApplyGravity(pDelta :float):
	if not is_on_floor():
		velocity.y += gravity * pDelta

func PushBox(pX :float):
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider.name == "Box":
			if abs(collision.get_normal().x) > 0.9:
				collider.apply_central_impulse(Vector2(pX * 25, 0))
