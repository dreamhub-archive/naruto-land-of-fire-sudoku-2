world
	icon_size=16

var/dirs = list(NORTH,EAST,SOUTH,WEST,NORTHEAST,SOUTHEAST,SOUTHWEST,NORTHWEST)
mob/player/var/tmp/can_travel=0
obj
	tree
		icon = 'tree.dmi'
		bound_width = 16
		bound_x = 8
		bound_y = 0
		bound_height = 16
		standing=1
		density=1



	warp
		Cross(mob/player/M)
			if(istype(M) && M.client && M.can_travel < world.time)

				M.can_travel = world.time+4

				if(findtext(name,"2")==0)
					M.loc = locate("[name]2")
					M.y++
				else
					M.loc = locate("[copytext(name,1,length(name))]")
					M.y--

			return 1
		New()
			..()
			var/turf/T = loc
			if(T)
				T.tag = name
		bound_width = 32
		q
		q2
		w
		w2
		e
		e2
		r
		r2
		t
		t2
		y
		y2
		u
		u2
		i
		i2
		o
		o2
		p
		p2
		a
		a2
		s
		s2
		d
		d2
		f
		f2
		g
		g2
		h
		h2
		j
		j2
		k
		k2
		l
		l2
		z
		z2
		x
		x2
		c
		c2
		v
		v2
		b
		b2
		n
		n2
		m
		m2

turf
	icon= 'turfs.dmi'
	grass
		icon_state = "light grass"
		icon = 'tilestuff.dmi'
		layer = TURF_LAYER+0.005

	stone
		icon_state = "stone"
		layer = TURF_LAYER+0.0001

	moss
		icon = 'tilestuff.dmi'
		icon_state = "grass"
		layer = TURF_LAYER+0.004

	New()
		..()
		dir = pick(dirs)
		underlays += image('tiles.dmi',pixel_x = -8,pixel_y = -8,layer = layer-0.0001)
	stone_2
		icon_state = "stone 2"
		layer = TURF_LAYER+0.003
	rock
		icon_state = "rock"
		density=1
		layer = TURF_LAYER+0.1
	tile
		icon_state = "tile"
		layer = TURF_LAYER+0.007
	water
		layer = TURF_LAYER+0.01
		w1
		w2
		w3
		w4
		w5
		w6
		w7
		w8
		w9
	lava
		icon_state = "lava"
		layer = TURF_LAYER+0.011
	sand
		icon_state = "sand"
		layer = TURF_LAYER+0.002
	wall_1
		icon_state = "wall 1"
		density=1
	wall_2
		icon_state = "wall 2"
		density=1
	wall_top
		icon_state = "wall top"
		density=1
	iwall
		invisibility=1
		opacity=1
		icon_state = "wall top"
		color = "red"
	wood_floor
		icon_state = "wood floor"
	exit_1
		icon_state = "exit 1"
	exit_2
		icon_state = "exit 2"