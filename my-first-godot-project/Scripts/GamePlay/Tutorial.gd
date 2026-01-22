extends Label

@export var tutorialTileMap : TileMapLayer

func KeyIsPicked():
	text = "Press     \n to enter"
	tutorialTileMap.set_cell(Vector2i(33,10), 0, Vector2i(0,0))
