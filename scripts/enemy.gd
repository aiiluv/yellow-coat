extends RigidBody2D

@onready var game_manager = %gameManager

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name == "player"):
		# Menghitung jarak vertikal: posisi musuh dikurangi posisi player
		# Jika player di atas musuh, y_delta akan bernilai POSITIF yang besar
		var y_delta = position.y - body.position.y
		var x_delta = body.position.x - position.x
		
		# Jika player berada di atas musuh dengan jarak vertikal lebih dari 20 pixel
		if (y_delta > 20):
			print("destroy enemy")
			queue_free()
			body.jump() # Membuat player membal melompat
		else:
			# Jika disentuh dari samping atau bawah
			print("decrease player health")
			game_manager.hati_kurang()
			if (x_delta > 0):
				body.jump_side(500)
			else:
				body.jump_side(-500)
