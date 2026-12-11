extends HSlider

func _process(_delta: float) -> void:
	SoundVolumes.musicVolume = value
