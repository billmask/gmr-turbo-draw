extends Resource

var id := 1
var duration_ticks := 1
var layers: Array[Resource] = []
var active_layer_id := 1

func _init(identifier := 1) -> void:
	id = identifier
