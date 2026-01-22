extends Area2D

var isOpen : bool = false
var isPlayerInExit : bool = false
var gameManager

@export var portalSprite : Sprite2D

func _ready():
	gameManager = get_tree().current_scene.get_node("GameManager")

func OpenExit():
	isOpen = true
	portalSprite.texture = load("res://Assets/Sprites/World/PortalOpen.png")

func onBodyEntered(body):
	if body.name == "Player":
		isPlayerInExit = true

func onBodyExit(body):
	if body.name == "Player":
		isPlayerInExit = false

func _process(delta):
	if isOpen && isPlayerInExit && Input.is_action_just_pressed("Exit") && gameManager.isPlaying:
		gameManager.ShowEndMenu()
		LevelsManager.levelsIsCompleted[LevelsManager.currentLevel] = true
