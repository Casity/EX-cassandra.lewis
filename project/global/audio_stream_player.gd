extends AudioStreamPlayer


const MUSIC = preload("res://global/no_time_to_waste.ogg")


func play_music(music: AudioStream, volume = 0):
	stream = music
	volume_db = volume
	play()
	
	
func play_level_music():
	play_music(MUSIC)
