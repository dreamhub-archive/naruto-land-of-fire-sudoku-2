atom/movable
	proc
		dust(D=null)
			var/obj/O = new/obj
			O.icon = 'effects.dmi'
			O.loc = loc
			O.SetCenter(Cx(),Cy(),z)
			O.icon_state = "dust"
			animate(O,transform = turn(matrix()*3,rand(1,360)),alpha=0,time=2)
			if(D)
				O.step_size=4
				walk(O,D)
			O.spawndel(3)
mob/player



	var/tmp/can_move=1
	var
		tmp/roll_height=4
		tmp/roll_cancel=0
		tmp/rolling=0

	proc/do_roll()
		if(!can_move())
			return
/*		if(last_roll < world.time)
			last_roll = world.time + 4
			if(stamina > 0)
				stamina -= 9
				updateHud("stam bar")
			else
				return
		else
			return*/

		var/D = dir
		var/D2 = dir

		if(D == SOUTHEAST || D == NORTHEAST)
			D2 = EAST
		if(D == SOUTHWEST || D == NORTHWEST)
			D2 = WEST

		can_move=0
		roll_cancel=0
		rolling=1
		dust()

		for(var/i=1 to 6)
			if(roll_cancel >= world.time)
				sleep(world.tick_lag)
				step(src,turn(D,180),3)
				dir = D2

			if(roll_cancel < world.time)

				sleep(world.tick_lag)

				if(roll_cancel < world.time)
					step(src,D,3)
					dir = D2

				sleep(world.tick_lag)

				if(roll_cancel < world.time)
					var/matrix/M = matrix()
					dir = D2

					step(src,D,3)
					dir = D2
					if(roll_cancel < world.time)
						var/X=1

						if(D2 == WEST)
							X = -1
						if(i == 1)
							if(D2 == NORTH || D2 == SOUTH)
								M.Scale(1,0.75)
							if(D2 == WEST || D2 == EAST)
								M.Turn(45*X)
							M.Translate(0,2*roll_height)
						if(i == 2)
							if(D2 == NORTH || D2 == SOUTH)
								M.Scale(1,-1)
								dir = turn(D2,180)
							if(D2 == WEST || D2 == EAST)
								M.Turn(90*X)
							M.Translate(0,4*roll_height)
						if(i == 3)
							if(D2 == NORTH || D2 == SOUTH)
								M.Scale(1,-1)
								dir = turn(D2,180)
							if(D2 == WEST || D2 == EAST)
								M.Turn(90+45*X)
							M.Translate(0,2*roll_height)
						if(i == 4)
							if(D2 == NORTH || D2 == SOUTH)
								M.Scale(1,-1)
								dir = turn(D2,180)
							if(D2 == WEST || D2 == EAST)
								M.Scale(-1,1)
							M.Translate(0,1*roll_height)
						if(i == 5)
							if(D2 == NORTH || D2 == SOUTH)
								M.Scale(1,0.75)
							if(D2 == WEST || D2 == EAST)
								M.Turn(270*X)

						transform = M

		roll_end()

	proc/roll_end()

		if(roll_cancel < world.time)

			rolling=0
			can_move=1