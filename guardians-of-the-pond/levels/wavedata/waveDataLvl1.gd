extends Node

var waves := [
	{
		"enemies": [


			{"type": "res://Enemies/bird.tscn", "count": 10, "spawn_rate": 0.5},	

		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 1.5}
		] 
	},
	{
		"enemies": [
			{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 5, "spawn_rate": 1.5},
			{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 2},
			{"type": "res://Enemies/mosquito.tscn", "count": 5, "spawn_rate": 1.5},
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/cockroach.tscn", "count": 5, "spawn_rate": 1.2},
			{"type": "res://Enemies/mosquito.tscn", "count": 5, "spawn_rate": 2},
			{"type": "res://Enemies/cockroach.tscn", "count": 5, "spawn_rate": 1.2},
			{"type": "res://Enemies/mosquito.tscn", "count": 5, "spawn_rate": 2},
			{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 2.5},
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/snake.tscn", "count": 4, "spawn_rate":1.5},
			{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 2},
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/snake.tscn", "count": 2, "spawn_rate":2},
			{"type": "res://Enemies/fly.tscn", "count": 5, "spawn_rate": 2.5},
			{"type": "res://Enemies/snake.tscn", "count": 2, "spawn_rate":2},
			{"type": "res://Enemies/fly.tscn", "count": 5, "spawn_rate": 2.5},
			{"type": "res://Enemies/cockroach.tscn", "count": 4, "spawn_rate": 2},
		]
	},
	{
		"enemies": [
			{"type": "res://Enemies/cockroach.tscn", "count": 4, "spawn_rate": 4},
			{"type": "res://Enemies/snake.tscn", "count": 2, "spawn_rate":2},
			{"type": "res://Enemies/cockroach.tscn", "count": 4, "spawn_rate": 4},
			{"type": "res://Enemies/snake.tscn", "count": 2, "spawn_rate":2},
			]
		}
]
