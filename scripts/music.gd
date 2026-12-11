extends AudioStreamPlayer

func _process(_delta: float) -> void:
	volume_db = SoundVolumes.musicVolume
