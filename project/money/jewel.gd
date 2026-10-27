extends Area2D


signal collected (id:String)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		collected.emit("jewel")
		queue_free()
