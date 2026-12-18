atom/movable/proc/interact(mob/player/M)
mob
	player
		Move()
			..()
			if(has_mission && ismob(mission_target))
				updateHud("mission arrow")
		var/tmp/can_be_projectile=1

		healer


			damage()

			knockback()
			Move()
			can_be_projectile=0
			village=null

			nameoverlay()
				maptext_width = 96
				maptext_height = 64
				maptext_x = -32
				maptext_y = -24
				maptext = "<center>Press E for heal"

			New()
				..()

			interact(mob/player/M)

				if(M.village == "red" && M.x < 100)
					return
				if(M.village == "blue" && M.x > 400)
					return

				switch(input(M,"Heal wounds and HP for 20g?") in list("Yes","No"))
					if("Yes")
						if(M.gold > 20)
							M.wounds=2
							M.hp = M.hp_max()
							M.gold -= 20
							M.updateHud()

		store_npc


			damage()

			knockback()
			Move()
			can_be_projectile=0

			village=null

			nameoverlay()
				maptext_width = 96
				maptext_height = 64
				maptext_x = -32
				maptext_y = -24
				maptext = "<center>Press E for shop"

			New()
				..()

			interact(mob/player/M)

				if(M.village == "red" && M.x < 100)
					return
				if(M.village == "blue" && M.x > 400)
					return

				switch(input(M,"Welcome to my shop dude. wanna buy some good shit my man") in list("buy","give village money","cancel"))
					if("buy")
						switch(input(M,"okie my dude weapons cost 15g each") in list("shuriken","senbon","kunai"))
							if("shuriken")
								if(M.gold > 15)
									M.shurikens++
									M.gold -= 15
									M.updateHud("gold amount")
									M.updateHud("ammo")
							if("senbon")
								if(M.gold > 15)
									M.senbons++
									M.gold -= 15
									M.updateHud("gold amount")
									M.updateHud("ammo")
							if("kunai")
								if(M.gold > 15)
									M.kunais++
									M.gold -= 15
									M.updateHud("gold amount")
									M.updateHud("ammo")
					if("give village money")
						var/X = input(M,"how much money are you giving the village my man?") as null|num
						if(X && M.gold >= X && X > 0)
							M.gold -= X
							M.updateHud("gold amount")
							M.gain_vp(round(X))
		mission_npc




			damage()

			knockback()

			can_be_projectile=0
			Move()

			village=null

			nameoverlay()
				maptext_width = 96
				maptext_height = 64
				maptext_x = -32
				maptext_y = -24
				maptext = "<center>Press E for missions"

			New()
				..()


			interact(mob/player/M)

				if(M.village == "red" && M.x < 100)
					return
				if(M.village == "blue" && M.x > 400)
					return

				if(!M.has_mission)
					M.get_mission()
				else
					alert(M,"You already have a mission.")

var
	red_easy=list()
	red_medium=list()
	red_hard=list()
	blue_easy=list()
	blue_medium=list()
	blue_hard=list()


hud

	mission_arrow
		icon = 'mission arrow.dmi'
		sy = "CENTER-1"
		sx = "CENTER-1"

		New()
			..()
			hide()
		update()
			..()
			if(mob_owner && mob_owner.has_mission)
				if(ismob(mob_owner.mission_target) && bounds_dist(mob_owner,mob_owner.mission_target) > 32)
					show()
					transform = turn(matrix(),-kget_angle(mob_owner,mob_owner.mission_target)+90)
				else
					hide()
			else
				hide()


	mission
		sy = "SOUTH+2"
		sx = "WEST"
		maptext_x = 2
		maptext_width = 256
		maptext_height = 16

		update()
			..()
			if(mob_owner && mob_owner.has_mission)
				setmaptext("[mob_owner.mission]")
			else
				setmaptext("")
mob/player
	//press E to talk to mission NPC and then u get a random mission
	//mission shows on ur screen
	//press E to deliver shtif to npcs.
	//or kill them
	//they respawn after a minute
	//they have a neutral village



	var
		tmp
			has_mission=0
			mission_type
			mission_target
			mission_gold
			mission_exp
			mission

	proc/get_mission()
		if(level < 5)
			//level=5
			alert(src,"You must be level 5 or higher to accept missions.")
			return

		has_mission=1
		if(level >= 5 && level < 11)
			mission_type = "Deliver to"
			mission_target = random_npc_easy()
			mission_exp = 50
			mission_gold = 10
		if(level >= 11 && level < 16)
			mission_type = pick("Deliver to","Kill")
			mission_target = random_npc_medium()
			mission_exp = 150
			mission_gold = 25
		if(level >= 16 && level < 20)
			mission_type = "Kill"
			mission_target = pick(random_npc_hard(),"player")
			mission_exp = 200
			mission_gold = 50
		if(level >= 20)
			mission_type = "Kill"
			mission_target = "player"
			mission_exp = 0
			mission_gold = 100
		mission = "[mission_type] [mission_target]"
		updateHud("mission")

	proc/finish_mission()
		if(level < 15)
			gain_exp(mission_exp)

		gold += mission_gold

		has_mission=0
		gain_vp(level)

		updateHud()


mob/player
	proc/random_npc_easy()
		if(length(npcs))
			if(village == "blue")
				return pick(blue_easy)
			if(village == "red")
				return pick(red_easy)



	proc/random_npc_medium()
		if(length(npcs))
			if(village == "blue")
				return pick(blue_medium)
			if(village == "red")
				return pick(red_medium)

	proc/random_npc_hard()
		if(length(npcs))
			if(village == "blue")
				return pick(blue_hard)
			if(village == "red")
				return pick(red_hard)

proc/random_npc()
	if(length(npcs))
		return pick(npcs)
var/npcs = list()

proc/random_name()
	var/F = pick("Narto","Naurto","Bungy","Nartuo","Saskay","Sasski","Suxsay","dood","Bimpus","Mingus","Flembo","Grobeq","Taco","Pipper","Gibber","Gibbo","Bobbo","Dinky","Flup","Fucus","Yut","Lummox","Mapoojidoop","Nossotoko","Fordicate","Blorp","Bambadoo","Nuckus","nucko")
	var/L = pick("Reedus","Chingy","Uchicha","Uzuamako","Akicmiaichi","La Pinata","Fungus","Chico","Mangi","Coca Cola","Pepsi","Xbox","Floggodoogilus","Mimger","Watchthemyogs","Put","Jr","Slapmydoop","Chaco Taco","Bandus","Blick","Stinky","Of","Hi whats up")
	return "[F] [L]"
world
	proc
		AI()
			spawn()
				while(1)
					for(var/mob/player/npc/M in AIs)
						M.AI()
					sleep(10)
var/AIs = list()
mob/player
	npc
		interact(mob/player/M)
			if(M.mission_target == src && M.mission_type == "Deliver to" && M.has_mission)
				M.finish_mission()
				alert(M,"hey my dude thanks for the thing that u delivered that was pretty cool of u")

		var/mob/player/target
		damage(x,mob/m)
			..()
			if(m)
				target = m
		New()
			..()
			AIs += src

		proc/AI()
			if(!dead)
				if(dead || get_dist(src,target) > 8)
					target = null
				if(!can_hurt(target))
					target = null
				walk(src,null)
				if(target)
					walk_towards(src,target,0,2)
					if(get_dist(src,target) < 2)
						left_hand()
				else
					step_rand(src)




		red_easy
			village = "red"

			New()
				..()
				red_easy += src


		red_medium
			village = "blue"
			tai = 7
			New()
				..()
				red_medium += src
		red_hard
			village = "blue"
			tai = 15
			New()
				..()
				red_hard += src
		blue_easy
			village = "blue"
			New()
				..()
				blue_easy += src
		blue_medium
			village = "red"
			tai = 7
			New()
				..()
				blue_medium += src
		blue_hard
			village = "red"
			tai = 15
			New()
				..()
				blue_hard += src
		New()
			npcs += src
			name = random_name()
			..()