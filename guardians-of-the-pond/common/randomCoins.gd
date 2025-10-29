extends Object
class_name RandomCoins

static func get_random_coins():
	var temp = randi_range(1, 10)
	if temp == 10:
		return 2
	else:
		return 1
	
