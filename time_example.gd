extends Control


func _ready() -> void:
	$Time.text = "Time: %d" %TimerGlobal.time
	print(TimerGlobal.time)
