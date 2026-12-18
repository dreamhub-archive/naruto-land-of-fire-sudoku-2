mob/player

	var
		tai=1
		nin=1
		dex=1
		agi=1
		vit=1
		con=1
		statpoints=1

hud

//	stats
	jp
	//	icon = 'hud.dmi'
	//	icon_state = "lvl up"
		sx = "CENTER-1:-8"
		sy = "NORTH-4:8"
		maptext_x = -16
		plane=4
		maptext_width = 128
		maptext_height = 16
		New()
			..()
			hide()
		update()
			..()
			if(mob_owner)
				setmaptext("Jutsu Points: [mob_owner.jutsu_points]")
	sp
	//	icon = 'hud.dmi'
	//	icon_state = "lvl up"
		sx = "WEST"
		sy = "NORTH-12:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Stat points: [mob_owner.statpoints]")*2)-16
				setmaptext("Stat points: [mob_owner.statpoints]")
	taijutsu
		icon = 'hud.dmi'
		icon_state = "lvl up"
		sx = "WEST:5"
		sy = "NORTH-5:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Taijutsu: [mob_owner.tai+(mob_owner.kage ? 5 : 0)]")*2)
				setmaptext("Taijutsu: [mob_owner.tai+(mob_owner.kage ? 5 : 0)]")
				if(mob_owner.statpoints)
					icon_state = "lvl up"
				else
					icon_state = ""
		Click()
			if(mob_owner.statpoints)
				mob_owner.statpoints--
				mob_owner.tai++
				mob_owner.updateHud()
				if(!mob_owner.statpoints)
					mob_owner.toggle_menu()
	ninjutsu
		icon = 'hud.dmi'
		icon_state = "lvl up"
		sx = "WEST:5"
		sy = "NORTH-6:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Ninjutsu: [mob_owner.nin+(mob_owner.kage ? 5 : 0)]")*2)
				setmaptext("Ninjutsu: [mob_owner.nin+(mob_owner.kage ? 5 : 0)]")
				if(mob_owner.statpoints)
					icon_state = "lvl up"
				else
					icon_state = ""
		Click()
			if(mob_owner.statpoints)
				mob_owner.statpoints--
				mob_owner.nin++
				mob_owner.updateHud()
				if(!mob_owner.statpoints)
					mob_owner.toggle_menu()
	dexterity
		icon = 'hud.dmi'
		icon_state = "lvl up"
		sx = "WEST:5"
		sy = "NORTH-7:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Dexterity: [mob_owner.dex+(mob_owner.kage ? 5 : 0)]")*2)
				setmaptext("Dexterity: [mob_owner.dex+(mob_owner.kage ? 5 : 0)]")
				if(mob_owner.statpoints)
					icon_state = "lvl up"
				else
					icon_state = ""
		Click()
			if(mob_owner.statpoints)
				mob_owner.statpoints--
				mob_owner.dex++
				mob_owner.updateHud()
				if(!mob_owner.statpoints)
					mob_owner.toggle_menu()
	agility
		icon = 'hud.dmi'
		icon_state = "lvl up"
		sx = "WEST:5"
		sy = "NORTH-8:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Agility: [mob_owner.agi+(mob_owner.kage ? 5 : 0)]")*2)
				setmaptext("Agility: [mob_owner.agi+(mob_owner.kage ? 5 : 0)]")
				if(mob_owner.statpoints)
					icon_state = "lvl up"
				else
					icon_state = ""
		Click()
			if(mob_owner.statpoints)
				mob_owner.statpoints--
				mob_owner.agi++
				mob_owner.updateHud()
				if(!mob_owner.statpoints)
					mob_owner.toggle_menu()
	vitality
		icon = 'hud.dmi'
		icon_state = "lvl up"
		sx = "WEST:5"
		sy = "NORTH-9:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Vitality: [mob_owner.vit+(mob_owner.kage ? 5 : 0)]")*2)
				setmaptext("Vitality: [mob_owner.vit+(mob_owner.kage ? 5 : 0)]")
				if(mob_owner.statpoints)
					icon_state = "lvl up"
				else
					icon_state = ""
		Click()
			if(mob_owner.statpoints)
				mob_owner.statpoints--
				mob_owner.vit++
				mob_owner.updateHud()
				if(!mob_owner.statpoints)
					mob_owner.toggle_menu()
	control
		icon = 'hud.dmi'
		icon_state = "lvl up"
		sx = "WEST:5"
		sy = "NORTH-10:8"
		maptext_x = -16
		maptext_width = 128
		maptext_height = 16
		update()
			..()
			if(mob_owner)
				maptext_x = (length("Control: [mob_owner.con+(mob_owner.kage ? 5 : 0)]")*2)
				setmaptext("Control: [mob_owner.con+(mob_owner.kage ? 5 : 0)]")
				if(mob_owner.statpoints)
					icon_state = "lvl up"
				else
					icon_state = ""
		Click()
			if(mob_owner.statpoints)
				mob_owner.statpoints--
				mob_owner.con++
				mob_owner.updateHud()
				if(!mob_owner.statpoints)
					mob_owner.toggle_menu()