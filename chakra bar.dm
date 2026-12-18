mob/player
	var/mp=50
	proc
		mp_max()
			return 50+(con*3)+(kage ? 5 : 0)


hud
	change_mp_bar
		sy = "NORTH:-8"
		sx = "WEST+1"
		layer = 99
		icon = 'new stam bar.dmi'
		icon_state = "mp yellow"

		update()
			var/matrix/M = matrix()
			M.Scale(max(0.1,(mob_owner.mp*0.6))*2,1)
			M.Translate((max(0,(mob_owner.mp*0.6))),1)
			animate(src,transform = M,time = 10)


	mp_bar
		sy = "NORTH:-8"
		sx = "WEST+1"
		icon = 'new stam bar.dmi'
		icon_state = "mp"
		layer = 100
		var/image/back_img
		New()
			..()
			var/image/I = image('new stam bar.dmi',icon_state = "back")
			back_img = I
			I.appearance_flags = RESET_TRANSFORM | RESET_COLOR | RESET_ALPHA

		update()
			if(mob_owner.mp > mob_owner.mp_max())
				mob_owner.mp = mob_owner.mp_max()
			underlays -= back_img
			var/matrix/M = matrix()
			var/F = mob_owner.mp_max()*0.6
			M.Scale(F*2,1)
			M.Translate(F,1)
			back_img.transform = M
			underlays += back_img

			M = matrix()

			M.Scale(max(0,(mob_owner.mp*0.6))*2,1)
			M.Translate((max(0,(mob_owner.mp*0.6))),1)
			transform = M
			color = rgb(255,(((mob_owner.mp*0.6)/F)*255),(((mob_owner.mp*0.6)/F)*255))
			mob_owner.updateHud("change mp bar")