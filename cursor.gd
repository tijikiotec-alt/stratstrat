extends Node2D

var pos = Vector2i(self.position[0]/64, self.position[1]/64)

@export var tile_map: TileMapLayer
@export var maxenergy: int
@export var energybar: ProgressBar

var objectToMove: Node2D

@export var teamID: int

var isMoving

var energy

var prevMove = []

func _ready() -> void:
	energy = maxenergy
	energybar.max_value = maxenergy
	isMoving = false

func checkPrevious(dir) -> void:
	print(prevMove)
	if prevMove.is_empty() or prevMove[-1] != dir * -1:
		prevMove.append(dir)
		energy -= 1
	else:
		prevMove.pop_back()
		energy += 1
	

func _input(event):
	var oldpos = pos
	

	if not isMoving && event.is_action_pressed("ui_accept"):
		var objectsToMove = get_node("%GameObjects")
		for n in objectsToMove.get_children():
			print("===========")
			print(n.position)
			print(self.position)
			if n.position == self.position:
				print("SUCC")
				objectToMove = n
				isMoving = true
		
	#End Turn
	elif isMoving && event.is_action_pressed("ui_accept"):
		energy = maxenergy
		prevMove = []
		print("move this")
		objectToMove.position = self.position
		isMoving = false
		objectToMove = null
		
	#Reset Movement
	if event.is_action_pressed("ui_cancel"):
		energy = maxenergy
		prevMove = []
		isMoving = false
		objectToMove = null
	
	if event.is_action_pressed("ui_right"):
		pos[0] += 1
		checkPrevious(1)
		
	if event.is_action_pressed("ui_down"):
		pos[1] += 1
		checkPrevious(2)
		
	if event.is_action_pressed("ui_left"):
		pos[0] -= 1
		checkPrevious(-1)
		
	if event.is_action_pressed("ui_up"):
		pos[1] -= 1
		checkPrevious(-2)
	
	if isMoving and (energy < 0 or tile_map.check_for_water(pos)):
		pos = oldpos
		prevMove.pop_back()
		energy += 1
		
	if not tile_map.check_for_tile(pos):
		pos = oldpos
		prevMove.pop_back()
		energy += 1
	
	print(energy)

	energybar.value = energy
	
	self.position = Vector2(pos) * 64
