extends HSlider

func _process(_delta: float) -> void:
	SoundVolumes.sfxVolume = value

func _ready() -> void:
	value = SoundVolumes.sfxVolume
