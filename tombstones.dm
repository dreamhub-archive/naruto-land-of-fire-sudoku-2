mob
	player
		var/tmp/tombstone_drop
		var/tmp/tombstones = list()

atom/var
	tmp/tooltip_priority=0

obj
	tombstone2
		icon = 'tilestuff.dmi'
		icon_state = "gilded tombstone"
	tombstone

		icon = 'tilestuff.dmi'
		icon_state = "tombstone"
		var/gold = 0
		var/image/gold_image
		var/make_time
		var/mob/owner
		var/deleting=0

		projectile_crossed()

			if(!deleting && gold <=0)
				deleting=1
				icon_state = "tombstone rubble"
				flick("tombstone break",src)
				spawn(10)
					del(src)

		Cross(mob/player/m)
			if((istype(m) && has_tooltip == "E - retrieve" && owner == m) || gold <=0)
				if(!deleting)

					if(gold > 0)
						m.gold += gold
						m.heal_number("retrieved")
					gold = 0
					tooltip_priority=0
					has_tooltip = null
					icon_state = "tombstone"
					if(gold_image)
						gold_image.loc=null
					m.tombstone_drop = null

					m.updateHud("gold amount")

					deleting=1
					icon_state = "tombstone rubble"
					flick("tombstone break",src)
					spawn(10)
						del(src)
			return 1


		New(mob/player/m)

			if(m)
				m.contents -= src
				owner = m
				var/turf/T = locate(m.tombstone_loc[1],m.tombstone_loc[2],m.tombstone_loc[3])
				loc = T
				var/N=1

				if(N && m.gold)
					gold = m.gold
					m.gold = 0
					m.updateHud("gold amount")
				else
					gold = -1

				if(gold > 0)
					has_tooltip = "E - retrieve"
					tooltip_priority=2
					icon_state = "gilded tombstone"
					gold_image = image('tilestuff.dmi',icon_state="tombstone gold",loc = src)
					if(m && m.client)
						m.client.images += gold_image

				if(m.tombstone_drop)
					for(var/obj/tombstone/o in m.tombstones-src)
						if(o.gold > 0)
							o.gold = 0
							o.tooltip_priority=0
							o.has_tooltip = null
							o.icon_state = "tombstone"
							o.gold_image.loc=null

				m.tombstone_drop = "[x]:[m.step_x],[y]:[m.step_y],[z]"
				if(length(m.tombstones) > 4)
					var/obj/del_o
					var/X=world.time
					for(var/obj/tombstone/o in m.tombstones)
						if(o.make_time < X)
							del_o = o
					if(del_o)
						m.tombstones -= del_o
						del(del_o)

				make_time = world.time
				m.tombstones += src

				step_x = m.step_x
				step_y = m.step_y