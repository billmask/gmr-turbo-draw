extends Node

signal changed
signal frame_shown(identifier: int)
var document: Resource
var playing := false
var position_ticks := 0.0
var displayed_frame_id := -1
var last_usec := 0

func bind(value: Resource) -> void:
	stop()
	document = value

func start() -> void:
	if document == null:
		return
	position_ticks = 0
	for frame in document.frames:
		if frame.id == document.active_frame_id:
			break
		position_ticks += frame.duration_ticks
	playing = true
	last_usec = Time.get_ticks_usec()
	displayed_frame_id = document.active_frame_id
	frame_shown.emit(displayed_frame_id)
	changed.emit()

func stop() -> void:
	if not playing:
		return
	playing = false
	displayed_frame_id = -1
	changed.emit()

func advance(seconds: float) -> void:
	if not playing or not is_finite(seconds) or seconds < 0:
		return
	position_ticks += seconds * document.fps
	var total: int = document.total_ticks()
	if document.loop:
		position_ticks = fposmod(position_ticks, total)
	elif position_ticks + 0.0000001 >= total:
		stop()
		return
	var frame: Resource = document.frame_at_tick(position_ticks + 0.0000001)
	if frame.id != displayed_frame_id:
		displayed_frame_id = frame.id
		frame_shown.emit(frame.id)

func _process(_delta: float) -> void:
	if playing:
		var now := Time.get_ticks_usec()
		var seconds := float(now - last_usec) / 1000000.0
		last_usec = now
		advance(seconds)
