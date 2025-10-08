extends Node

@onready var tile = $tile  # or get_node("Tile") if your tile is a child

var current_index = 0
var data_rows = []

func _ready():
	var path = "res://nasa-data.csv"

	if FileAccess.file_exists(path):
		var file = FileAccess.open(path, FileAccess.READ)
		
		var first = true
		while not file.eof_reached():
			var line = file.get_line()
			if first:
				first = false  # Skip header
				continue
			var parts = line.split(",")
			data_rows.append(parts)  # Save each row
		file.close()

		# Start a timer to update the tile every second
		var timer = Timer.new()
		timer.wait_time = .3
		timer.autostart = true
		timer.timeout.connect(_on_timer_timeout)
		add_child(timer)
	else:
		print("CSV file not found.")

func _on_timer_timeout():
	if current_index >= data_rows.size()-1:
		current_index = 0
		print("All data shown.")
		return
	


	var row = data_rows[current_index]
	var moisture = row[10].to_float()  # Adjust index if needed
	var datetime = row[4]
	tile.moisture = moisture
	tile.update_visual()
	$DateLabel.text = "Date: " + datetime
	$MoistureLabel.text = "Moisture: " + str(moisture)

	current_index += 1
