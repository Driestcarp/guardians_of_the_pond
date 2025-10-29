extends Node

# LEVEL 2 - Increased difficulty with faster spawn rates and more mixed waves
var waves := [
	# Wave 1 - Mosquito introduction
	{
		"enemies": [
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 2,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 2,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 2,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 2,
				"spawn_rate": 1
			},


		]
	},
	# Wave 2 - Mixed flies and mosquitos
	{
		"enemies": [
			{
				"type": "res://Enemies/fly.tscn",
				"count": 3,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 3,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 3,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 3,
				"spawn_rate": 1
			},
		]
	},
	# Wave 3 - More mosquitos
	{
		"enemies": [
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 15,
				"spawn_rate": 2
			}
		]
	},
	# Wave 4 - Cockroach introduction with flies
	{
		"enemies": [
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 3,
				"spawn_rate": 0.8
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 5,
				"spawn_rate": 2.5
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 3,
				"spawn_rate": 0.8
			}
		]
	},
	# Wave 5 - Heavy cockroach wave
	{
		"enemies": [
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 8,
				"spawn_rate": 1
			}
		]
	},
	# Wave 6 - Triple threat
	{
		"enemies": [
			{
				"type": "res://Enemies/fly.tscn",
				"count": 4,
				"spawn_rate": 6
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 4,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 4,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 4,
				"spawn_rate": 6
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 4,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 4,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 4,
				"spawn_rate": 3
			}
		]
	},
	# Wave 7 - Silverfish introduction
	{
		"enemies": [
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 20,
				"spawn_rate": 3
			}
		]
	},
	# Wave 8 - Silverfish and mosquitos
	{
		"enemies": [
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 4,
				"spawn_rate": 1.8
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 4,
				"spawn_rate": 2.5
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 4,
				"spawn_rate": 1.8
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 4,
				"spawn_rate": 2.5
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 6,
				"spawn_rate": 1.8
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 6,
				"spawn_rate": 2.5
			}
		]
	},
	# Wave 9 - Heavy fly assault
	{
		"enemies": [
			{
				"type": "res://Enemies/fly.tscn",
				"count": 50,
				"spawn_rate": 5
			}
		]
	},
	# Wave 10 - Mixed heavy wave
	{
		"enemies": [
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 3,
				"spawn_rate": 1.5
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 6,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 8,
				"spawn_rate": 8
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 6,
				"spawn_rate": 3.5
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 3,
				"spawn_rate": 1.2
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 6,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 4,
				"spawn_rate": 2.5
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 3,
				"spawn_rate": 3.5
			}
		]
	},
	# Wave 11 - Snake introduction
	{
		"enemies": [
			{
				"type": "res://Enemies/snake.tscn",
				"count": 8,
				"spawn_rate": 1
			}
		]
	},
	# Wave 12 - Snake and silverfish combo
	{
		"enemies": [
			{
				"type": "res://Enemies/snake.tscn",
				"count": 2,
				"spawn_rate": 1.5
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 4,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/snake.tscn",
				"count": 3,
				"spawn_rate": 1.5
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 4,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/snake.tscn",
				"count": 3,
				"spawn_rate": 1.5
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 4,
				"spawn_rate": 2
			}
		]
	},
	# Wave 13 - Aerial assault
	{
		"enemies": [
			{
				"type": "res://Enemies/fly.tscn",
				"count": 6,
				"spawn_rate": 4.5
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 8,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 6,
				"spawn_rate": 4.5
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 4,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 5,
				"spawn_rate": 4.5
			}
		]
	},
	# Wave 14 - Ground forces
	{
		"enemies": [
			{
				"type": "res://Enemies/snake.tscn",
				"count": 4,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 6,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 10,
				"spawn_rate": 5
			},
			{
				"type": "res://Enemies/snake.tscn",
				"count": 4,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 6,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 10,
				"spawn_rate": 5
			},
			{
				"type": "res://Enemies/snake.tscn",
				"count": 4,
				"spawn_rate": 2
			}
		]
	},
	# Wave 15 - Bird introduction
	{
		"enemies": [
			{
			
				
				"type": "res://Enemies/bird.tscn",
				"count": 1,
				"spawn_rate": 1
				
			}
		]
	},

	# Wave 16 - BOSS WAVE - Everything
	{
		"enemies": [
			{
				"type": "res://Enemies/snake.tscn",
				"count": 5,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 6,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 6,
				"spawn_rate": 3
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 5,
				"spawn_rate": 3.5
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 20,
				"spawn_rate": 10
			},
			{
				"type": "res://Enemies/bird.tscn",
				"count": 1,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/snake.tscn",
				"count": 5,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/cockroach.tscn",
				"count": 6,
				"spawn_rate": 2
			},
			{
				"type": "res://Enemies/silverfish.tscn",
				"count": 5,
				"spawn_rate": 2.5
			},
			{
				"type": "res://Enemies/mosquito.tscn",
				"count": 7,
				"spawn_rate": 3.5
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 20,
				"spawn_rate": 10
			},
			{
				"type": "res://Enemies/bird.tscn",
				"count": 1,
				"spawn_rate": 1
			},
			{
				"type": "res://Enemies/fly.tscn",
				"count": 20,
				"spawn_rate": 5
			}
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/fly.tscn", "count": 200, "spawn_rate": 25},
			{"type": "res://Enemies/bird.tscn", "count": 4, "spawn_rate":1},
			{"type": "res://Enemies/cockroach.tscn", "count": 10, "spawn_rate": 4},
			{"type": "res://Enemies/mosquito.tscn", "count": 80, "spawn_rate": 20},
			{"type": "res://Enemies/snake.tscn", "count": 20, "spawn_rate": 4},
			]
		}

]
