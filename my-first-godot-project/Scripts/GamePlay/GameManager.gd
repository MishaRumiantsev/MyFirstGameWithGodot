extends Node

var isPlaying : bool

@export var endMenu : Node
@export var pauseMenu : Node
@export var nextButton : TextureButton

func _ready():
	isPlaying = true
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	nextButton.disabled = !LevelsManager.IsLevelExist(LevelsManager.currentLevel + 1)

func _process(delta):
	if Input.is_action_just_pressed("Pause"):
		if isPlaying:
			OpenPauseMenu()
		else :
			ClosePauseMenu()

func ShowEndMenu():
	isPlaying = false
	endMenu.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func OpenPauseMenu():
	pauseMenu.visible = true
	isPlaying = false;
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func ClosePauseMenu():
	pauseMenu.visible = false
	isPlaying = true;
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
