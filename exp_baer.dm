mob
	player
		proc
			exp_max()
				return 50

hud
	level
		sy = "NORTH-1"
		sx = "EAST-2:-8"
		maptext_x = -16
		maptext_width = 32
		maptext_height = 16

		update()
			..()
			if(mob_owner)
				setmaptext("lv[mob_owner.level]")
	exp_bar

		sy = "NORTH:-8"
		sx = "EAST-3:-3"
		icon = 'new stam bar.dmi'
		icon_state = "exp"
		layer = 100
		var/image/back_img
		New()
			..()
			var/image/I = image('new stam bar.dmi',icon_state = "back")
			back_img = I
			I.appearance_flags = RESET_TRANSFORM | RESET_COLOR | RESET_ALPHA



		update()

			underlays -= back_img
			var/matrix/M = matrix()
			var/F = mob_owner.exp_max()*0.6
			M.Scale(F*2,1)
			M.Translate(F,1)
			back_img.transform = M
			underlays += back_img

			M = matrix()

			M.Scale(max(0,(mob_owner.exp*0.6))*2,1)
			M.Translate((max(0,(mob_owner.exp*0.6))),1)
			transform = M
		//	color = rgb(255,(((mob_owner.exp*0.6)/F)*255),(((mob_owner.exp*0.6)/F)*255))