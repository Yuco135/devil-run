extends Node2D


func _on_timer_timeout() -> void:
	TimerGlobal.timer()
	$Player/Time.text = "Time: %d" %TimerGlobal.time
