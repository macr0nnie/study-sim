extends Control

#var current_time := 25 * 60  # default pomodoro length in seconds
#var total_time := 0
#var time_left := 0
#var isRunning := false
#
#@onready var timer_label := $TimerLabel  # Replace with your label path
#
#func _process(delta):
	#if isRunning:
		#time_left -= delta
		#if time_left <= 0:
			#time_left = 0
			#isRunning = false
		#_update_label()
#
#func _start() -> void:
	#isRunning = true       # use =, not ==
	#total_time = current_time
	#time_left = total_time
	#_update_label()
#
#func _stop() -> void:
	#isRunning = false
	#time_left = current_time
	#_update_label()
#
#func _update_label():
	#var minutes = int(time_left) / 60
	#var seconds = int(time_left) % 60
	#timer_label.text = "%02d:%02d" % [minutes, seconds]
