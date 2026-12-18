mob/player
	var/hp=50
	var/wounds=2
	proc
		hp_max()
			return (50+(vit*3)+(kage ? 5 : 0))*(1+(big*0.5))


hud
	change_hp_bar
		sy = "NORTH:-2"
		sx = "WEST+1:-3"
		layer = 99
		icon = 'new stam bar.dmi'
		icon_state = "yellow"

		update()
			var/matrix/M = matrix()
			M.Scale(max(0.1,(mob_owner.hp*0.6))*2,1)
			M.Translate((max(0,(mob_owner.hp*0.6))),1)
			animate(src,transform = M,time = 10)


	wounds
		sy = "NORTH:4"
		sx = "WEST:10"
		layer = 99
		icon = 'hud.dmi'
		icon_state = "wound 0"

		update()
			icon_state = "wound [mob_owner.wounds]"

	hp_bar
		sy = "NORTH:-2"
		sx = "WEST+1:-3"
		icon = 'new stam bar.dmi'
		icon_state = "hp"
		layer = 100
		var/image/back_img
		New()
			..()
			var/image/I = image('new stam bar.dmi',icon_state = "back")
			back_img = I
			I.appearance_flags = RESET_TRANSFORM | RESET_COLOR | RESET_ALPHA

		update()
			if(mob_owner.hp > mob_owner.hp_max())
				mob_owner.hp = mob_owner.hp_max()
			underlays -= back_img
			var/matrix/M = matrix()
			var/F = mob_owner.hp_max()*0.6
			M.Scale(F*2,1)
			M.Translate(F,1)
			back_img.transform = M
			underlays += back_img

			M = matrix()

			M.Scale(max(0,(mob_owner.hp*0.6))*2,1)
			M.Translate((max(0,(mob_owner.hp*0.6))),1)
			transform = M
			color = rgb(255,(((mob_owner.hp*0.6)/F)*255),(((mob_owner.hp*0.6)/F)*255))
			mob_owner.updateHud("change hp bar")