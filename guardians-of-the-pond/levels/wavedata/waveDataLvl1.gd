extends Node

var waves := [
	{
		"enemies": [
			{"type": "res://Enemies/fly.tscn", "count": 1000000, "spawn_rate": 1000},	
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/cockroach.tscn", "count": 2, "spawn_rate": 0.5},
			{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 1.5}
		] 
	},
	{
		"enemies": [
			{"type": "res://Enemies/cockroach.tscn", "count": 1, "spawn_rate": 5},
			{"type": "res://Enemies/cockroach.tscn", "count": 1, "spawn_rate": 0.075},
			{"type": "res://Enemies/fly.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/fly.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/fly.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/fly.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/fly.tscn", "count": 1, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 1, "spawn_rate": 2}
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/cockroach.tscn", "count": 20, "spawn_rate": 1}
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/fly.tscn", "count": 25, "spawn_rate": 4}
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/fly.tscn", "count": 1000, "spawn_rate": 25}
		]
	}
]
