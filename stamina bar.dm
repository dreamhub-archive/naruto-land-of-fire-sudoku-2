mob/player
	var/stamina=50
	var/last_mp=0
	proc
		stamina_max()
			return 50+agi+(kage ? 5 : 0)+(blazed*10)
		stamina(amount)
			if(!client)
				return 1
			if(stamina >= 0)
				stamina -= amount
				updateHud("stam bar")
				last_stam = world.time+5
				return 1

		chakra(amount)
			if(mp >= 0)
				mp -= amount
				updateHud("mp bar")
				last_mp = world.time+10
				return 1
		mp_recharge()
			if(mp < mp_max())
				mp += 0.2
				updateHud("mp bar")
		stam_recharge()
			if(stamina < stamina_max())
				stamina += 1
				updateHud("stam bar")
hud
	change_stam_bar
		sy = "NORTH:-15"
		sx = "WEST+1:-3"
		layer = 99
		icon = 'new stam bar.dmi'
		icon_state = "yellow"

		update()
			var/matrix/M = matrix()
			M.Scale(max(0.1,(mob_owner.stamina*0.6))*2,1)
			M.Translate((max(0,(mob_owner.stamina*0.6))),1)
			animate(src,transform = M,time = 10)


	stam_bar
		sy = "NORTH:-15"
		sx = "WEST+1:-3"
		icon = 'new stam bar.dmi'
		icon_state = "stam"
		layer = 100
		var/image/back_img
		New()
			..()
			var/image/I = image('new stam bar.dmi',icon_state = "back")
			back_img = I
			I.appearance_flags = RESET_TRANSFORM | RESET_COLOR | RESET_ALPHA

		update()
			if(mob_owner.stamina > mob_owner.stamina_max())
				mob_owner.stamina = mob_owner.stamina_max()
			underlays -= back_img
			var/matrix/M = matrix()
			var/F = mob_owner.stamina_max()*0.6
			M.Scale(F*2,1)
			M.Translate(F,1)
			back_img.transform = M
			underlays += back_img

			M = matrix()

			M.Scale(max(0,(mob_owner.stamina*0.6))*2,1)
			M.Translate((max(0,(mob_owner.stamina*0.6))),1)
			transform = M
			color = rgb(255,(((mob_owner.stamina*0.6)/F)*255),(((mob_owner.stamina*0.6)/F)*255))
			mob_owner.updateHud("change stam bar")