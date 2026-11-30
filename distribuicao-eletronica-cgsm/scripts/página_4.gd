
extends Node2D

@onready var oxigenio: Sprite2D = $Sprite2D2
@onready var diagrama_linus: Sprite2D = $Sprite2D3
@onready var eletrons: Sprite2D = $Sprite2D4
@onready var quantidade: Label = $Label12
@onready var configuracao: Label = $Label13

@export var limite_chacoalhada: float = 15
@export var intervalo_chacoalhada: float = 0.4
@export var intensidade_chacoalhada: float = 9.0

var posicao_original_oxigenio: Vector2
var posicao_original_eletron: Vector2
var posicao_original_quantidade: Vector2
var escala_original_eletron: Vector2

var aceleracao_anterior := Vector3.ZERO
var tempo_bloqueio := 0.0

var animacao_iniciada := false
var animacao_concluida := false


func _ready() -> void:
	posicao_original_oxigenio = oxigenio.position
	posicao_original_eletron = eletrons.position
	posicao_original_quantidade = quantidade.position
	escala_original_eletron = eletrons.scale

	eletrons.position = posicao_original_oxigenio
	eletrons.scale = escala_original_eletron * 0.1
	eletrons.modulate.a = 0.0

	quantidade.position = posicao_original_oxigenio
	quantidade.modulate.a = 0.0

	configuracao.modulate.a = 0.0

	if OS.has_feature("mobile"):
		aceleracao_anterior = Input.get_accelerometer()


func _process(delta: float) -> void:
	if animacao_iniciada:
		return

	if tempo_bloqueio > 0.0:
		tempo_bloqueio -= delta

	if OS.has_feature("mobile"):
		detectar_chacoalhada()


func detectar_chacoalhada() -> void:
	var aceleracao_atual: Vector3 = Input.get_accelerometer()

	var variacao := (
		aceleracao_atual - aceleracao_anterior
	).length()

	aceleracao_anterior = aceleracao_atual

	if variacao >= limite_chacoalhada and tempo_bloqueio <= 0.0:
		tempo_bloqueio = intervalo_chacoalhada
		iniciar_animacao()


func _input(event: InputEvent) -> void:
	if animacao_iniciada:
		return

	# Teste no notebook: ESPAÇO ou ENTER
	if event is InputEventKey:
		if event.pressed and not event.echo:
			if event.keycode == KEY_SPACE or event.keycode == KEY_ENTER:
				iniciar_animacao()

	#if event is InputEventMouseButton:
		#if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			#if oxigenio.get_rect().has_point(
				#oxigenio.to_local(event.position)
			#):
				#iniciar_animacao()

	#if event is InputEventScreenTouch:
		#if event.pressed:
			#if oxigenio.get_rect().has_point(
				#oxigenio.to_local(event.position)
			#):
				#iniciar_animacao()


func iniciar_animacao() -> void:
	if animacao_iniciada:
		return

	animacao_iniciada = true

	chacoalhar_oxigenio()


func chacoalhar_oxigenio() -> void:
	var tween := create_tween()

	tween.tween_property(
		oxigenio,
		"position",
		posicao_original_oxigenio + Vector2(intensidade_chacoalhada, 0),
		0.07
	)

	tween.tween_property(
		oxigenio,
		"position",
		posicao_original_oxigenio + Vector2(-intensidade_chacoalhada, 0),
		0.07
	)

	tween.tween_property(
		oxigenio,
		"position",
		posicao_original_oxigenio + Vector2(0, intensidade_chacoalhada),
		0.07
	)

	tween.tween_property(
		oxigenio,
		"position",
		posicao_original_oxigenio + Vector2(0, -intensidade_chacoalhada),
		0.07
	)

	tween.tween_property(
		oxigenio,
		"position",
		posicao_original_oxigenio,
		0.07
	)

	tween.tween_callback(revelar_eletrons)


func revelar_eletrons() -> void:
	var tween := create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		eletrons,
		"position",
		posicao_original_eletron,
		0.8
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	tween.tween_property(
		eletrons,
		"scale",
		escala_original_eletron,
		0.8
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	tween.tween_property(
		eletrons,
		"modulate:a",
		1.0,
		0.5
	)

	tween.tween_property(
		quantidade,
		"position",
		posicao_original_quantidade,
		0.8
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	tween.tween_property(
		quantidade,
		"modulate:a",
		1.0,
		0.5
	)

	# Aguarda a saída dos elétrons
	tween.chain().tween_callback(revelar_configuracao)


func revelar_configuracao() -> void:
	var tween := create_tween()

	tween.tween_property(
		configuracao,
		"modulate:a",
		1.0,
		0.8
	)

	tween.tween_callback(finalizar_animacao)


func finalizar_animacao() -> void:
	animacao_concluida = true
