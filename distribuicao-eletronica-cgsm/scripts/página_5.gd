
extends Node2D

@onready var video: VideoStreamPlayer = $VideoStreamPlayer
@onready var botao_video: Button = $AssistirVideo


func _ready() -> void:
	# Conecta o botão à reprodução do vídeo
	botao_video.pressed.connect(iniciar_video)

	# Detecta quando o vídeo termina
	video.finished.connect(video_finalizado)


func iniciar_video() -> void:
	# Esconde o botão
	botao_video.hide()

	# Mostra o vídeo
	video.show()

	# Inicia a reprodução
	video.play()


func video_finalizado() -> void:
	# Para o vídeo
	video.stop()

	# Esconde o vídeo
	video.hide()

	# Mostra novamente o botão
	botao_video.show()
