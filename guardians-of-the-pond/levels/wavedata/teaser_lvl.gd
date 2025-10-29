extends Node


var waves := [
	# Wave 1 - Mosquito introduction
	{
		"enemies": [
			{
				"type": "res://Enemies/fly.tscn",
				"count": 10,
				"spawn_rate": 5
			}
		]
	},
	{
		"enemies": [
			{
				"type": "res://Enemies/fly.tscn",
				"count": 1000,
				"spawn_rate": 5
			}
		]
	}
]
