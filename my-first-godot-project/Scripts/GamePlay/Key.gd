extends Area2D

signal isPicked

var gameManager

func _ready():
	gameManager = get_tree().current_scene.get_node("GameManager")
	var animator = $AnimatedSprite2D
	animator.play("default")

func onBodyEntered(body):
	if body.name == "Player" && gameManager.isPlaying:
		emit_signal("isPicked") # lanceringt isPicked
		queue_free() # verwijdert key
