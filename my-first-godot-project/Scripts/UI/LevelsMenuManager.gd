extends Node

@export var levelsButtons : Array[TextureButton]
@export var sceneManager : SceneManager

func _ready():
	for i in range(levelsButtons.size()):
		levelsButtons[i].pressed.connect(Callable(sceneManager, "LoadLevel").bind(i))
		if i != 0:
			levelsButtons[i].disabled = !LevelsManager.levelsIsCompleted[i - 1] && !LevelsManager.IsLevelExist(i)
