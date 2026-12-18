//    My side-map layering system
//    The height of the world in pixels
var max_py
var/icon_size = 16

turf
	standing=0
atom
	var/tmp/standing = 1
	proc

		update_layer()
			if(!max_py)
				max_py = world.maxy * 16

			layer = MOB_LAYER + randn(-1e-5, 1e-5)


			if(loc)

				layer -= ((y - 1) * icon_size) / max_py
	New()
		..()
		standing && update_layer()
	//	if(x + y > 150)
	//		color = "blue"
atom/movable
    //    Set this to true if you want the atom to
    //    layer like it's standing up

	Move()
		..()
		standing && update_layer()

	update_layer()
		if(!max_py)
			max_py = world.maxy * 16

		layer = MOB_LAYER + randn(-1e-5, 1e-5)


		if(loc)

			layer -= ((y - 1) * icon_size + step_y + bound_y) / max_py
		//	if(layer)




	New()
		..()
		standing && update_layer()


