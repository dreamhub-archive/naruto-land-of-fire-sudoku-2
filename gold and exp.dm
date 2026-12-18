client
	view = 8
world
	view=8
mob/player
	var
		exp=0
		level=1
		gold=10
hud
/*	exp_amount
		icon = 'hp bar.dmi'
		icon_state = "exp"
		sx = "WEST:5"
		sy = "NORTH-3:8"
		maptext_x = -16
		maptext_width = 32
		maptext_height = 16

		update()
			..()
			if(mob_owner)
				maptext_x = (length("[mob_owner.exp_points ? mob_owner.exp_points : 0]")*6)+8
				setmaptext("[mob_owner.exp_points ? mob_owner.exp_points : 0]")*/


	gold_amount
		icon = 'hp bar.dmi'
		icon_state = "gold"
		sx = "WEST:5"
		sy = "NORTH-2:8"
		maptext_x = -16
		maptext_width = 32
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("[mob_owner.gold]")*6)+8
				setmaptext("[mob_owner.gold]")
	blue_vp
		icon = 'hp bar.dmi'
		icon_state = "blue"
		sx = "WEST:5"
		sy = "NORTH-3:8"
		maptext_x = 16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				//maptext_x = (length("[blue_village_points()]")*6)+8
				if(blue_village_points() > red_village_points())
					icon_state = "blue win"
				else
					icon_state = "blue"

				setmaptext("[round(blue_village_points())]","[round(blue_village_points())]","blue")
	red_vp
		icon = 'hp bar.dmi'
		icon_state = "red"
		sx = "WEST:5"
		sy = "NORTH-4:8"
		maptext_x = 16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
			//	maptext_x = (length("[red_village_points()]")*6)+8
				if(blue_village_points() < red_village_points())
					icon_state = "red win"
				else
					icon_state = "red"
				setmaptext("[round(red_village_points())]","[round(red_village_points())]","red")

	controls
		icon = 'controls.dmi'

		sx = "CENTER-8"
		sy = "CENTER-8"
		New()
			..()
			hide()
		plane = 10
