extends Node

var waves := [
	# Wave 1–5: basic flies, tutorial pace
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 5, "spawn_rate": 1}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 5, "spawn_rate": 1.2}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 20, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 25, "spawn_rate": 1.8}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 30, "spawn_rate": 2}
	]},

	# Wave 6–10: introduce mosquito (fast)
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 10, "spawn_rate": 1.5},
		{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 15, "spawn_rate": 1.8}
	]},
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 20, "spawn_rate": 2},
		{"type": "res://Enemies/fly.tscn", "count": 10, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 25, "spawn_rate": 2.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 30, "spawn_rate": 2.5},
		{"type": "res://Enemies/mosquito.tscn", "count": 15, "spawn_rate": 2}
	]},

	# Wave 11–15: introduce cockroach (tank)
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 5, "spawn_rate": 0.5},
		{"type": "res://Enemies/fly.tscn", "count": 20, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 8, "spawn_rate": 0.6},
		{"type": "res://Enemies/mosquito.tscn", "count": 10, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 10, "spawn_rate": 0.8}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 30, "spawn_rate": 2.5},
		{"type": "res://Enemies/cockroach.tscn", "count": 10, "spawn_rate": 1}
	]},
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 20, "spawn_rate": 2},
		{"type": "res://Enemies/cockroach.tscn", "count": 8, "spawn_rate": 0.8}
	]},

	# Wave 16–20: introduce silverfish (beefy mid-tier)
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 10, "spawn_rate": 1},
		{"type": "res://Enemies/fly.tscn", "count": 25, "spawn_rate": 3}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 15, "spawn_rate": 1.2}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 20, "spawn_rate": 1.5},
		{"type": "res://Enemies/mosquito.tscn", "count": 20, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 20, "spawn_rate": 1.2},
		{"type": "res://Enemies/cockroach.tscn", "count": 10, "spawn_rate": 0.8}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 25, "spawn_rate": 1.5},
		{"type": "res://Enemies/mosquito.tscn", "count": 25, "spawn_rate": 2.5}
	]},

	# Wave 21–25: introduce snake (fast tank)
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 5, "spawn_rate": 0.6}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 10, "spawn_rate": 0.8},
		{"type": "res://Enemies/fly.tscn", "count": 20, "spawn_rate": 3}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 15, "spawn_rate": 1},
		{"type": "res://Enemies/mosquito.tscn", "count": 25, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 20, "spawn_rate": 1.2},
		{"type": "res://Enemies/silverfish.tscn", "count": 15, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 25, "spawn_rate": 1.5}
	]},

	# Wave 26–35: midgame combos
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 50, "spawn_rate": 4},
		{"type": "res://Enemies/mosquito.tscn", "count": 30, "spawn_rate": 3}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 25, "spawn_rate": 2},
		{"type": "res://Enemies/cockroach.tscn", "count": 15, "spawn_rate": 1}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 20, "spawn_rate": 1.2},
		{"type": "res://Enemies/mosquito.tscn", "count": 25, "spawn_rate": 3}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 60, "spawn_rate": 5},
		{"type": "res://Enemies/silverfish.tscn", "count": 30, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 25, "spawn_rate": 1},
		{"type": "res://Enemies/snake.tscn", "count": 25, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 80, "spawn_rate": 5}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 35, "spawn_rate": 2},
		{"type": "res://Enemies/mosquito.tscn", "count": 40, "spawn_rate": 3}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 30, "spawn_rate": 1.5},
		{"type": "res://Enemies/cockroach.tscn", "count": 20, "spawn_rate": 1}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 100, "spawn_rate": 6}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 40, "spawn_rate": 2},
		{"type": "res://Enemies/snake.tscn", "count": 20, "spawn_rate": 1.5}
	]},

	# Wave 36–45: chaos builds up
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 50, "spawn_rate": 4},
		{"type": "res://Enemies/fly.tscn", "count": 120, "spawn_rate": 6}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 30, "spawn_rate": 2},
		{"type": "res://Enemies/silverfish.tscn", "count": 30, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 25, "spawn_rate": 1.5},
		{"type": "res://Enemies/snake.tscn", "count": 25, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 50, "spawn_rate": 2.5},
		{"type": "res://Enemies/mosquito.tscn", "count": 50, "spawn_rate": 3.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 200, "spawn_rate": 8}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 35, "spawn_rate": 2},
		{"type": "res://Enemies/cockroach.tscn", "count": 30, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/mosquito.tscn", "count": 80, "spawn_rate": 4},
		{"type": "res://Enemies/fly.tscn", "count": 150, "spawn_rate": 6}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 60, "spawn_rate": 2.5},
		{"type": "res://Enemies/snake.tscn", "count": 40, "spawn_rate": 2}
	]},
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 40, "spawn_rate": 1.5},
		{"type": "res://Enemies/fly.tscn", "count": 100, "spawn_rate": 5}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 50, "spawn_rate": 2},
		{"type": "res://Enemies/silverfish.tscn", "count": 50, "spawn_rate": 2}
	]},

	# Wave 46–50: endgame insanity
	{"enemies": [
		{"type": "res://Enemies/fly.tscn", "count": 300, "spawn_rate": 8}
	]},
	{"enemies": [
		{"type": "res://Enemies/silverfish.tscn", "count": 100, "spawn_rate": 3},
		{"type": "res://Enemies/mosquito.tscn", "count": 100, "spawn_rate": 4}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 80, "spawn_rate": 2.5},
		{"type": "res://Enemies/cockroach.tscn", "count": 50, "spawn_rate": 1.5}
	]},
	{"enemies": [
		{"type": "res://Enemies/snake.tscn", "count": 100, "spawn_rate": 3},
		{"type": "res://Enemies/fly.tscn", "count": 200, "spawn_rate": 7}
	]},
	{"enemies": [
		{"type": "res://Enemies/cockroach.tscn", "count": 80, "spawn_rate": 2},
		{"type": "res://Enemies/silverfish.tscn", "count": 120, "spawn_rate": 3},
		{"type": "res://Enemies/snake.tscn", "count": 60, "spawn_rate": 2.5}
	]}
]
