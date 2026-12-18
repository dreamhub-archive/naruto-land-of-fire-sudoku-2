
hud
	ammo
		sx = "EAST-1:8"
		sy = "SOUTH+1:-8"
		maptext_x = -16
		maptext_width = 32
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				switch(mob_owner.weapon)
					if("kunai")
						setmaptext("[mob_owner.kunais]")
					if("shuriken")
						setmaptext("[mob_owner.shurikens]")
					if("senbon")
						setmaptext("[mob_owner.senbons]")
client
	New()
		..()
		// Deferred: at New() the map control has no size yet, so winget
		// returns nothing and the view would be sized from null.
		spawn(2) onResize()
mob/player
	var
		kunais=0
		shurikens=5
		senbons=0
		weapon = "shuriken"

	proc/use_weapon()

		if(can_move())

			switch(weapon)

				if("kunai")
					if(kunais)
						kunais--
						Shoot("kunai",client.mouse.angle)
						updateHud("weapon")
						can_move=0
						if(kunais==0)
							update_overlays()

						flick("attack",src)
						spawn(2)
							can_move=1

				if("shuriken")
					if(shurikens)
						shurikens--
						Shoot("shuriken",client.mouse.angle)
						updateHud("weapon")
						flick("attack",src)
						can_move=0
						spawn(2)
							can_move=1

				if("senbon")
					if(senbons)
						senbons--
						Shoot("senbon",client.mouse.angle)
						updateHud("weapon")

						flick("attack",src)
						can_move=0
						spawn(2)
							can_move=1