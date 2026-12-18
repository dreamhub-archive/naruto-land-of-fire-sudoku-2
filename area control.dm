client
	North()
	East()
	South()
	West()
	Northeast()
	Southeast()
	Northwest()
	Southwest()
	Center()
world
	hub = "YutPut.UltimateNarutoGame"
	hub_password = "VIhZDdOAe37a2GRd"
mob
	player
		proc/myArea()
			for(var/area/zones/A in orange(0,src))
				current_area = A.name
				return A
		proc/dojo()
			for(var/area/dojo/A in orange(0,src))
				return 1

		proc/getArea()
			var/area/zones/A = myArea()
			if(A)
				return A.progress

		proc/getAreaColor()
			var/area/zones/A = myArea()
			if(A)
				return A.belongs_to

		var/current_area

var/areas = list()
var/area/zones/Forest/Z1
var/area/zones/Warzone/Z2
var/area/zones/Mountain/Z3
area
	dojo

	zones
		var/belongs_to
		var/progress
		var/my_players = list()
		proc/can_contest(c)
			switch(c)
				if("red")
					if(src == Z1)
						if(Z2.belongs_to == "red" && Z2.progress==100)
							return 1
					if(src == Z2)
						if(Z3.belongs_to == "red" && Z3.progress==100)
							return 1
					if(src == Z3)
						return 1
				if("blue")
					if(src == Z3)
						if(Z2.belongs_to == "blue" && Z2.progress==100)
							return 1
					if(src == Z2)
						if(Z1.belongs_to == "blue" && Z1.progress==100)
							return 1
					if(src == Z1)
						return 1
		proc/calculate_change()
			spawn()
				while(1)
					if(length(my_players))
						var/R=0
						var/B=0
						var/shift
						var/SA
						for(var/mob/player/M in my_players)
							if(M.client)
								if(M.village == "red")
									R++
								if(M.village == "blue")
									B++
						if(R > B && can_contest("red"))
							shift = "red"
							SA = R-B
						if(B > R && can_contest("blue"))
							shift = "blue"
							SA = B-R

						if(shift)
							if(shift != belongs_to)
								progress-=SA*2
							else
								progress+=SA*2

						var/change=0

						if(progress>=100)
							progress = 100

						if(progress<=0)
							progress = 0
							change=1

						if(change)
							if(belongs_to == "red")
								belongs_to = "blue"
							else
								belongs_to = "red"
							world << "[src] is now claimed by <font color = [belongs_to]>[belongs_to]"
							for(var/mob/player/P in players)
								P.updateHud("red vp")
								P.updateHud("blue vp")

						for(var/mob/player/M in my_players)
							M.updateHud("area bar")
							M.updateHud("areaname")

					sleep(10)

		New()
			..()
			areas += src
			calculate_change()
		Exit(mob/player/M)
			if(istype(M) && M.client)
				my_players -= M
			//	M.current_area=null

				M.updateHud("area bar")
				M.updateHud("areaname")

			return 1

		Enter(mob/player/M)
			if(istype(M) && M.client)
				my_players += M
				M.current_area = name
				M << "<font color = [belongs_to]>This zone belongs to [belongs_to]"
				M.updateHud("area bar")
				M.updateHud("areaname")
			return 1

		Forest
			progress=100
			belongs_to = "blue"
			New()
				..()
				Z1=src
		Warzone
			progress=0
			belongs_to=null
			New()
				..()
				Z2=src
		Mountain
			progress=100
			belongs_to = "red"
			New()
				..()
				Z3=src
hud

	areaname
		sx = "CENTER-2:-8"
		sy = "SOUTH+1"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16

		update()
			..()
			if(mob_owner)
				if(mob_owner.current_area && mob_owner.myArea())
					setmaptext("<center>[mob_owner.current_area]")
				else
					setmaptext("")
	area_bar

		sy = "SOUTH"
		sx = "CENTER-3"
		icon = 'new stam bar.dmi'
		icon_state = "area"
		layer = 100
		var/image/back_img
		New()
			..()
			var/image/I = image('new stam bar.dmi',icon_state = "back")
			back_img = I
			I.appearance_flags = RESET_TRANSFORM | RESET_COLOR | RESET_ALPHA



		update()

			if(mob_owner.current_area && mob_owner.myArea())
				show()
				underlays -= back_img
				var/matrix/M = matrix()
				var/F = 100*0.6
				M.Scale(F*2,1)
				M.Translate(F,1)
				back_img.transform = M
				underlays += back_img

				M = matrix()

				M.Scale(max(0,(mob_owner.getArea()*0.6))*2,1)
				M.Translate((max(0,(mob_owner.getArea()*0.6))),1)
				transform = M
				color = mob_owner.getAreaColor()
			else
				hide()