extends Node2D
class_name AStarManager

var FACE = preload("res://scenes/face.tscn")
var astar 
var cell_size = 0
var tileMap
# Zbieramy wszystkie węzły Marker2D, które będą naszymi punktami (waypointami)
var graph
@onready var tile_map: TileMapLayer = $"../TileMap"

func _ready():
	astar = AStar2D.new()
	tileMap = get_parent().find_child("TileMap")
	create_map()
	connect_points()


func create_map():
	get_tree().create_timer(5)
	var space_state = get_world_2d().direct_space_state
	print(space_state)
	var cells = tileMap.get_used_cells()
	for cell in cells:
		var type = cell_type(cell)
		
		if (type != null and type != Vector2(0,0)):
			create_points(cell)
			if type[0] == -1:
				# 1. Obliczamy pozycję lokalną kafelka obok, a następnie zamieniamy na globalną dla Raycasta
				var local_pos = tileMap.map_to_local(Vector2(cell[0] - 1, cell[1]))
				var global_pos = tileMap.to_global(local_pos)
				var global_posTo = Vector2(global_pos.x, global_pos.y + 1000)
				# --- RYSOWANIE LINII DEBUG (LEWA STRONA) ---
				var debug_line = Line2D.new()
				debug_line.points = [local_pos, tileMap.to_local(global_posTo)]
				debug_line.default_color = Color(1, 0, 0) # Czerwony
				debug_line.width = 2.0
				tileMap.add_child(debug_line)
				# -------------------------------------------
				print(tile_map.collision_visibility_mode, " xdassadsdfafs")
				var query = PhysicsRayQueryParameters2D.create(global_pos, global_posTo, 1)
				print (query.collision_mask, " maska")
				query.collide_with_areas = true
				query.collide_with_bodies = true
				
				var result = space_state.intersect_ray(query)
				print(result, " REZULTAT")
				if result:
					# Konwersja trafienia z pozycji globalnej na współrzędne siatki TileMap
					var hit_cell = tileMap.local_to_map(tileMap.to_local(result.position))
					create_points(hit_cell)
			elif type[1] == -1:
				# 1. Obliczamy pozycję lokalną kafelka obok, a następnie zamieniamy na globalną dla Raycasta
				var local_pos = tileMap.map_to_local(Vector2(cell[0] + 1, cell[1]))
				var global_pos = tileMap.to_global(local_pos)
				var global_posTo = Vector2(global_pos.x, global_pos.y + 1000)
				# --- RYSOWANIE LINII DEBUG (PRAWA STRONA) ---
				var debug_line = Line2D.new()
				debug_line.points = [local_pos, tileMap.to_local(global_posTo)]
				debug_line.default_color = Color(0, 1, 0) # Zielony (dla odróżnienia stron)
				debug_line.width = 2.0
				tileMap.add_child(debug_line)
				# --------------------------------------------
				var query = PhysicsRayQueryParameters2D.create(global_pos, global_posTo)
				var results = space_state.intersect_ray(query)
				if results:
					print("Trafienie na pozycji: ", results.position)
					var hit_cell = tileMap.local_to_map(tileMap.to_local(results.position))
					print("Utworzono punkt w komórce: ", hit_cell)
					create_points(hit_cell)

func connect_points():
	#var points = graph.get_points()
	#for point in points:
		#var closeRight = -1
		#var pos = graph.get_point_position(point)
		#
		#for newPoint in points:
			#var newPos = graph.get_point_position(newPoint)
			#pass
	pass

func create_points(cell):
	var above = Vector2(cell[0], cell[1] - 1)
	var pos = tileMap.map_to_local(above) + Vector2(cell_size / 2, cell_size / 2)
	var face = FACE.instantiate()
	face.position = pos
	call_deferred("add_child", face)
	#graph.add_point(graph.get_available_point_id(), pos)


func cell_type(pos):
	var cells = tileMap.get_used_cells()
	if(Vector2(pos[0] , pos[1]-1)) in cells:
		#print("null ", pos)
		return null
	var results = Vector2(0,0)
	if(Vector2(pos[0] -1, pos[1] - 1)) in cells:
		results[0] = 1
		#print("left ", pos)
	elif !(Vector2(pos[0] -1, pos[1])) in cells:
		results[0] = -1
		#print("right ", pos)

	if(Vector2(pos[0] +1, pos[1] - 1)) in cells:
		results[1] = 1
	elif !(Vector2(pos[0] +1, pos[1])) in cells:
		results[1] = -1
	return results

func _draw(): 
	for i in astar.get_point_ids():
		for j in astar.get_point_connections(i):
			draw_line(astar.get_point_position(i), astar.get_point_position(j), Color.GREEN, 2.0)

#func _build_astar_graph():
#	# 1. Dodawanie punktów do A*
#	for i in range(waypoints.size()):
#		var wp = waypoints[i]
#		# add_point(id_punktu, pozycja)
#		astar.add_point(i, wp.global_position)
#
#	# 2. Łączenie punktów (Uproszczone: łączymy punkty, które są blisko siebie)
#	for i in range(waypoints.size()):
#		for j in range(waypoints.size()):
#			if i == j: continue
#
#			var dist = waypoints[i].global_position.distance_to(waypoints[j].global_position)
#
#			# Jeśli punkty są w zasięgu skoku/spaceru (np. 150 pikseli), łączymy je.
#			# W prawdziwej grze często definiuje się te połączenia ręcznie lub sprawdza RayCastami!
#			if dist < 150.0:
#				astar.connect_points(i, j, false)
#
## Funkcja dla przeciwnika: Zwraca tablicę punktów od startu do celu
#func get_path_to_target(start_pos: Vector2, target_pos: Vector2) -> PackedVector2Array:
#	var start_id = astar.get_closest_point(start_pos)
#	var target_id = astar.get_closest_point(target_pos)
#
#	return astar.get_point_path(start_id, target_id)
