client
//ps=100
	New()
		..()
		clients += src
	Del()
		clients -= src

		..()
	key_up(k)
		..()
		mob.key_up(k)
	key_down(k)
		..()
		mob.key_down(k)

var/clients = list()
world
	mob = /mob/title
	fps=30
	New()
		..()
		jutsus()
		move()
		setup_title()
		AI()
		reset_VP()

	proc
		move()
			for(var/client/c in clients)
				if(istype(c.mob,/mob/player/))
					c.mob.move()
			spawn(tick_lag)
				move()
mob

	proc/move()
	player
		icon = 'das player base.dmi'
		step_size=4
		bound_x = 10
		standing=1
		bound_y = 4
		bound_width = 10
		bound_height = 10
		var/move_speed=2
		var/last_shift=0
		var/tmp/mykey
		Login()
			..()
			transform = matrix()
			mykey = ckey
			name = key
			client.getHud()
			toggle_menu()
			maptext=null
			update_overlays()
			color = null
			players += src
			sight=0
			world << "<TT>[src] is online."
			for(var/area/zones/A in orange(0,src))
				A.Enter(src)
			if(z == 2)
				loc = locate(respawn_loc())

			spawn(1)
				updateHud()
				if(level==1)
					showHud("controls")
				else
					hideHud("controls")
			/*

			add_jutsu(new/obj/jutsu/fireball)
				add_jutsu(new/obj/jutsu/explosive_punch)
				add_jutsu(new/obj/jutsu/flame_dash)
				add_jutsu(new/obj/jutsu/blaze)
				add_jutsu(new/obj/jutsu/giga_blast)*/

		proc/add_jutsu(obj/jutsu/j)
			jutsus += j
			jutsus[length(jutsus)] = j
			updateHud("slot [length(jutsus)]")

		proc/update_overlays()
			overlays = list()
			nameoverlay()
			if(!hair)
				hair = new/image()
				hair.appearance_flags = RESET_COLOR
			if(!shirt)
				shirt = new/image()
				shirt.appearance_flags = RESET_COLOR
				shirt.icon = 'shirt.dmi'

			if(!pants)
				pants = new/image()
				pants.appearance_flags = RESET_COLOR
				pants.icon = 'pants.dmi'

			hair.icon = hair_icon
			hair.color = hair_color

			shirt.color = shirt_color
			pants.color = pants_color

			overlays += pants
			overlays += shirt

			overlays += hair
			if(weapon == "kunai" && kunais)
				overlays += 'kunai overlay.dmi'

			if(level >= 5 || !client)
				if(village == "red")
					if(kage)
						overlays += 'red kage headband.dmi'
					else
						overlays += 'red headband.dmi'
				if(village == "blue")
					if(kage)
						overlays += 'blue kage headband.dmi'
					else
						overlays += 'headband.dmi'

		var/tmp/image/hair
		var/tmp/image/shirt
		var/tmp/image/pants
		var/shirt_color
		var/pants_color

		New()
			..()
			var/image/I = new/image
			I.icon = icon
			I.icon_state = "shadow"
			I.appearance_flags = RESET_TRANSFORM
			underlays += I
			if(!client)
				origin_loc = loc
			spawn()
				if(!client)
					random_clothes()
		proc/random_clothes()
			shirt_color = rgb(rand(1,255),rand(1,255),rand(1,255))
			pants_color =  rgb(rand(1,255),rand(1,255),rand(1,255))
			update_overlays()
		var/tmp/turf/origin_loc


		key_up(k)
			if(k == "shift")
				if(last_shift > world.time && can_move() && stamina(10))
					do_roll()

			if(isnum(text2num(k)))

				updateHud("slot [k]")

		key_down(k)
			if(k == "shift")
				last_shift = world.time + 2

			if(k == "h")
				toggleHud("controls")
			if(k == "c")
				toggle_menu()

			if(isnum(text2num(k)))
				if(length(jutsus) >= text2num(k))
					updateHud("slot [k]")
					var/obj/jutsu/J = jutsus[text2num(k)]
					if(J && can_move())
						J.use(src,text2num(k))
			if(k == "space")
				if(hitstun > world.time)
					tech()
			if(k == "e")
				for(var/atom/movable/A in orange(1,src))
					A.interact(src)
			if(k == "return")
				client.chat()
			if(k == "v")
				client.vchat()
		proc/tech()
			if(last_log < world.time)
				hitstun=0
				dust()
				last_log = world.time + (100 - dex)
				new/obj/log(loc)
				var/D = MoveKeyDir(dir)
				step(src,D,64 + dex)
				updateHud("log")
				spawn(101 - dex)
					updateHud("log")

		proc
			toggle_menu()
				if(menu_open)
					menu_open=0
					hideHud("agility")
					hideHud("dexterity")
					hideHud("control")
					hideHud("ninjutsu")
					hideHud("taijutsu")
					hideHud("vitality")
					hideHud("sp")
				else
					menu_open=1
					showHud("agility")
					showHud("dexterity")
					showHud("control")
					showHud("ninjutsu")
					showHud("taijutsu")
					showHud("vitality")
					showHud("sp")

		var/tmp/menu_open=1
		var/tmp/hitstun = 0
		var/tmp/last_log=0
		var/tmp/rmb=0

		right_hand()
			rmb=1
			use_weapon()
			updateHud("slot rmb")
		right_hand_up()
			rmb=0
			updateHud("slot rmb")

		left_hand()
			if(can_move())
				var/atom/movable/target = null
				for(var/mob/player/M in orange(5,src))
					if(can_hurt(M))
						if(target)
							if(bounds_dist(src,M) < bounds_dist(src,target))
								target = M
						else
							target = M

				if(!target)
					for(var/obj/punching_log/M in orange(5,src))
						if(target)
							if(bounds_dist(src,M) < bounds_dist(src,target))
								target = M
						else
							target = M

				if(target)
					zoomdash(target)
					attack()
				else
					attack()

		proc/attack()
			if(stamina(10))
				flick("attack",src)
				can_move=0
				spawn(1)
					spawn(2)
						can_move=1
					for(var/mob/player/M in orange(1*(big ? round(big) : 1),src))
						if(dir == get_dir(src,M) || dir == turn(get_dir(src,M),45) || dir == turn(get_dir(src,M),-45))
							if(can_hurt(M) && bounds_dist(src,M) < 16*(big ? round(big) : 1))
								M.damage(damage,src,"physical")
								M.slice("hit",rand(5,20)*0.1,rand_color())
								M.knockback(48*(big ? big : 1),-kget_angle(src,M)+90,4*(big ? big : 1))

					for(var/obj/punching_log/M in orange(1*(big ? round(big) : 1),src))
						if(dir == get_dir(src,M) || dir == turn(get_dir(src,M),45) || dir == turn(get_dir(src,M),-45))
							if(bounds_dist(src,M) < 16*(big ? round(big) : 1))
								M.slice("hit",rand(5,20)*0.1,rand_color())
								punch_log()


		proc/punch_log()
			if(level >=5)
				if(level >=10)
					return
				else
					gain_exp(3)
			else
				gain_exp(10)
		proc/gain_exp(amount)
			if(level < 20)
				if(village_winning())
					amount = amount*1.5
				exp += amount/level
				if(exp > exp_max())
					level_up()
				updateHud("exp bar")


		proc/level_up()
			if(level < 50)
				level+=1
				update_overlays()
				statpoints+=1
				exp=0
				if(level ==5 || level == 10 || level == 15 || level == 20)
					jutsu_points+=1
					gain_vp(level*3)
				updateHud()
				if(!menu_open)
					toggle_menu()

		proc/zoomdash(mob/player/M)
			if(rooted) return
			if(ismob(M))
				dust()
			for(var/i=0,i<5,i++)
				spawn(world.tick_lag*i)
					angle_step(-kget_angle(src,M)+90,3)
					dir = get_dir(src,M)

		var/tmp/damage=1
		proc/can_move()
			return can_move && !dead
		var/tmp/last_stam=0
		var/tmp/rooted=0
		var/tmp/blazed=0
		var/tmp/slowed=0
		var/kill_streak=0
		move()
			if(last_mp < world.time)
				mp_recharge()
			if(last_stam < world.time)
				stam_recharge()
			if(dead)
				icon_state = "hurt"

			if(can_move() && !rooted)
				var/dirs = list()

				var/R=0
				if(client.keys["space"])
					if(stamina(0.3))
						R=1
				icon_state = ""

				if(client.keys["w"] || client.keys["north"])
					dirs += NORTH
				if(client.keys["a"] || client.keys["west"])
					dirs += WEST
				if(client.keys["s"] || client.keys["south"])
					dirs += SOUTH
				if(client.keys["d"] || client.keys["east"])
					dirs += EAST

				if(length(dirs) && R)
					icon_state = "run"
				for(var/d in dirs)
					step(src,d,(move_speed + blazed + (icon_state == "run" ? 2 : 0)) * ((big || slowed > world.time) ? 0.5 : 1))


				dir = MoveKeyDir(dir)

