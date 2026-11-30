
extends Node

var narracao_ativada: bool = true

var audios: Array[String] = [
	"res://assets/audios/Abertura.wav",
	"res://assets/audios/pagina2.wav",
	"res://assets/audios/pagina3.wav",
	"res://assets/audios/pagina4.wav",
	"res://assets/audios/pagina5.wav"
]

var audio_player: AudioStreamPlayer


func _ready() -> void:
	audio_player = AudioStreamPlayer.new()
	audio_player.name = "AudioNavegacao"
	add_child(audio_player)


func alternar() -> void:
	narracao_ativada = not narracao_ativada

	if narracao_ativada:
		return
	else:
		audio_player.stop()


func tocar(indice: int) -> void:
	audio_player.stop()

	if not narracao_ativada:
		return

	if indice < 0 or indice >= audios.size():
		return

	var caminho_audio := audios[indice]
	var arquivo := load(caminho_audio) as AudioStream

	if arquivo == null:
		push_error("Não foi possível carregar o áudio: " + caminho_audio)
		return

	audio_player.stream = arquivo
	audio_player.play()
