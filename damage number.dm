mob/player/proc/damage_number(d,c)

	var/obj/O = new/obj
	O.maptext_width = 96
	O.maptext_height = 96
	O.plane = 10
	O.pixel_x = -38
	O.layer = MOB_LAYER+3
	O.blend_mode = null
	O.SetCenter(Cx(),Cy(),z)
	O.pixel_x += rand(-4,4)
	O.pixel_y += rand(-4,4)
	O.maptext_outline()
	O.setmaptext("<center>[d]","<center>[d]",c ? c : rgb(172,50,50))
	O.spawndel(6)
	O.spawnimate(3)

mob/player/proc/heal_number(d)

	damage_number(d,"green")

mob/player/proc/mp_number(d)

	var/obj/O = new/obj
	O.maptext_width = 96
	O.maptext_height = 96
	O.pixel_x = -38
	O.blend_mode = null
	O.layer = MOB_LAYER+3
	O.SetCenter(Cx(),Cy(),z)
	O.pixel_x += rand(-4,4)
	O.pixel_y += rand(-4,4)
	O.maptext_outline()
	O.setmaptext("<center>[round(d)]","<center>[round(d)]","blue")
	O.spawndel(6)
	O.spawnimate(3)
obj
	proc/spawnimate(t)
		spawn(t)
			animate(src,pixel_y=24,transform = matrix()*0.1,alpha=0,time=3)