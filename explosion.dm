atom/movable/proc/explode()
	var obj/O = new (loc)

	O.bounds = "96,96"
	O.SetCenter(Cx()-16, Cy()-16)

	O.layer = 50

	O.appearance_flags=0

	flick('explosion.dmi', O)

	O.spawndel(10)
turf/proc/explodei()

	var obj/O = new (src)

	O.bounds = "96,96"
	O.x -= 1
	O.y -= 1

	O.layer = 50

	O.appearance_flags=0

	flick('explosion.dmi', O)

	O.spawndel(10)