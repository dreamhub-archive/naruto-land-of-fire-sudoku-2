mob
	proc
		left_hand()
		right_hand()
		left_hand_up()
		right_hand_up()


	proc/getMouse()
		if(client)
			return client.mouse.angle

client
	show_popup_menus = FALSE



	MouseDown(object, location, control, params)
		..()
		var X = params2list(params)
		var/MA=mouse.angle
		if(!istype(mob,/mob/player))
			return

		if(location)
			for(var/mob/player/m in location)
				if(m != mob)
					MA = -kget_angle(mob,m)+270+180
					mob.dir = get_dir(mob,m)
					break

		if(X["left"])
			mob.left_hand(mob,MA)
		if(X["right"])
			mob.right_hand(mob,MA)


	MouseUp(object, location, control, params)
		..()
		var X = params2list(params)
		var/MA=mouse.angle
		if(!istype(mob,/mob/player))
			return

		if(location)
			for(var/mob/player/m in location)
				if(m != mob)
					MA = -kget_angle(mob,m)+270+180
					mob.dir = get_dir(mob,m)
					break

		if(X["left"])
			mob.left_hand_up(mob,MA)
		if(X["right"])
			mob.right_hand_up(mob,MA)

