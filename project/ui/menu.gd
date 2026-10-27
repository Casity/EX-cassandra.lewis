extends Control


func _ready() -> void:
	$AnimationPlayer.play("title_screen")
	AudioStreamPlayerGlobal.play_level_music()


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://world/world.tscn")


func _on_how_to_play_pressed() -> void:
	get_tree().change_scene_to_file("res://ui/how_to_play.tscn")
