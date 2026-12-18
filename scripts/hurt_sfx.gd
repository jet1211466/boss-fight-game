extends AudioStreamPlayer

func _ready() -> void:
	volume_db = SoundVolumes.sfxVolume - 5.0
