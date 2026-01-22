extends Node

class_name SceneManager

var path = "res://Scenes/"

func SwitchScene(sceneName):
	var pathToScene = path + sceneName + ".tscn"
	get_tree().change_scene_to_file(pathToScene)

func MainMenu():
	SwitchScene("MainMenu")

func PlayButton():
	for i in range(LevelsManager.levelsIsCompleted.size()):
		if not LevelsManager.levelsIsCompleted[i]:
			if LevelsManager.IsLevelExist(i):
				LoadLevel(i)
			else:
				LoadLevel(i - 1)
			break

func LevelMenu():
	SwitchScene("LevelsMenu")

func NextButton():
	LevelsManager.currentLevel += 1
	var sceneName = "Level" + str(LevelsManager.currentLevel).pad_zeros(2)
	SwitchScene(sceneName)

func LoadLevel(levelNumber):
	var sceneName = "Level" + str(levelNumber).pad_zeros(2)
	LevelsManager.currentLevel = levelNumber
	SwitchScene(sceneName)

func ReloadCurrentScene():
	get_tree().reload_current_scene()

func QuitButton():
	get_tree().quit()
