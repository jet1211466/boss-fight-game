extends HSlider

func _process(_delta: float) -> void:
	SoundVolumes.musicVolume = value

func _ready() -> void:
	value = SoundVolumes.musicVolume
