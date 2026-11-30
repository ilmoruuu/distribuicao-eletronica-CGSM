extends Node2D

@onready var video: VideoStreamPlayer = $VideoStreamPlayer
@onready var thumbnail: TextureButton = $Thumbnail

func _ready():
	video.stop()
	video.hide()

	thumbnail.show()
	thumbnail.pressed.connect(_on_thumbnail_pressed)


func _on_thumbnail_pressed():
	thumbnail.hide()
	video.show()
	video.play()
