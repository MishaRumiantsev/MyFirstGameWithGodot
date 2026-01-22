extends Node

var currentLevel : int
var levelsIsCompleted : Array[bool] = [false, false, false, false, false]

func IsLevelExist(levelNumber) -> bool:
	var path = "res://Scenes/Level" + str(levelNumber).pad_zeros(2) + ".tscn" 
	return	ResourceLoader.exists(path)
