extends Node
class_name gameManager  # Tambahkan ini di baris 2

@onready var points_label: Label = %pointsLabel
@export var hearts : Array[Node]

var points = 0
var lives = 3

func hati_kurang():
	# JIKA NYAWA SUDAH 0 ATAU SEDANG RELOAD, JANGAN LAKUKAN APA-APA LAGI
	if lives <= 0:
		return
	lives -= 1
	print("lives: ", lives)
	for h in 3:
		if (h < lives):
			hearts[h].show()
		else:
			hearts[h].hide()
	if (lives == 0):
		get_tree().reload_current_scene()

func add_point():
	points += 1
	print("points")
	points_label.text = "Points = " + str(points)
