world
	proc/jutsus()
		var/xx=1

		for(var/J in typesof(/obj/jutsu/)-/obj/jutsu)
			var/obj/jutsu/O = new J
			if(O.element == "fire")
				O.screen_loc = "CENTER-3:[((xx++)*20)-8],CENTER"
				if(xx == 6)
					xx = 1

				w_jutsus+=O
		for(var/J in typesof(/obj/jutsu/)-/obj/jutsu)
			var/obj/jutsu/O = new J
			if(O.element == "water")
				O.screen_loc = "CENTER-3:[((xx++)*20)-8],CENTER+1:4"
				if(xx == 6)
					xx = 1

				w_jutsus+=O
		for(var/J in typesof(/obj/jutsu/)-/obj/jutsu)
			var/obj/jutsu/O = new J
			if(O.element == "earth")
				O.screen_loc = "CENTER-3:[((xx++)*20)-8],CENTER+2:8"
				if(xx == 6)
					xx = 1

				w_jutsus+=O
var/w_jutsus = list()
mob/player
	var/tmp/big=0
obj
	sign

		New()
			..()
			setmaptext("<center>[name]")
			x--
		maptext_width = 64
		maptext_height =32
		Dojo
		Shop
		Healer
		Missions
		Arena
		standing=0
		layer=99


	jutsu
		plane=4
		layer = 99
		New()
			..()
			icon_state = name
			icon = 'jutsus.dmi'

		Click()
			if(usr:jutsu_points)
				switch(input(usr,"[name]:\n\n [desc]\n\n Purchase for 1 Jutsu Point?") in list("Yes","No"))
					if("Yes")
						if(usr:jutsu_points)
							usr:jutsu_points--
							usr:add_jutsu(new type)
							usr.client.screen-=src
							if(!usr:jutsu_points)
								usr:jutsu_shop()
							usr:updateHud()
		var/tmp/element
		var/tmp/lv=1
		var/grade=1
		var/tmp/CD=1
		var/tmp/cooldown=0
		var/tmp/chakra_amount=10

		proc/use(mob/player/M,slot)
			if(lv==20)
				if(!M.ult)
					return
				else
					M.ult=0
					M.ult_points=0

			if(cooldown < world.time && M.chakra(chakra_amount))
				cooldown = world.time+(CD*10)
				M.updateHud("slot [slot]")
				spawn((CD*10)+world.tick_lag)
					M.updateHud("slot [slot]")
				spawn()
					onUse(M)
		proc/onUse(mob/player/M)

		growth_pill
			element = "earth"
			desc = "Toggle on/off to grow larger, increasing max HP but also reducing movement speed. Upgrade to increase size and HP. Scales with Vit."
			onUse(mob/player/M)
				if(!active)
					M.can_move=0
					spawn(10)
						M.can_move=1

					if(grade==1)
						var/matrix/m = matrix()
						m.Translate(0,8)
						animate(M,transform = m*2,time=5,easing = BOUNCE_EASING)

					if(grade==2)
						var/matrix/m = matrix()
						m.Translate(0,8)
						animate(M,transform = m*2.5,time=5,easing = BOUNCE_EASING)

					if(grade==3)
						var/matrix/m = matrix()
						m.Translate(0,8)
						animate(M,transform = m*3,time=5,easing = BOUNCE_EASING)

					if(grade==4)
						var/matrix/m = matrix()
						m.Translate(0,8)
						animate(M,transform = m*3.5,time=5,easing = BOUNCE_EASING)

					if(grade==5)
						var/matrix/m = matrix()
						m.Translate(0,10)
						animate(M,transform = m*4,time=5,easing = BOUNCE_EASING)






					active=1
					M.big=grade
				else
					active=0
					M.can_move=0
					spawn(10)
						M.can_move=1
					animate(M,transform = matrix(),time=5,easing = BOUNCE_EASING)
					M.big=0
				M.updateHud()

			var/tmp/active=0

		wood_shield
			element = "earth"
			desc = "Raise a shield that follows your mouse and protects you from projectiles. Use again to lower. Costs Chakra while raised. Upgrade to decrease Chakra cost. Knockback scales with Vit."
			chakra_amount=1
			proc
				getCost()
					if(grade==1)
						return 0.2
					if(grade == 2)
						return 0.15
					if(grade == 3)
						return 0.1
					if(grade == 4)
						return 0.05
					if(grade == 5)
						return 0
			onUse(mob/player/M)
				if(!active)
					active=1
					var/obj/O = new/obj
					M.rooted=1
					O.density=1
					O.icon = 'wood shield.dmi'
					O.standing=1
					O.bound_x = 8
					O.bound_y = 8
					O.bound_width = 16
					O.bound_height = 16
					O.SetCenter(M.Cx(),M.Cy(),M.z)
					for(var/i=0,i<6,i++)
						O.overlays += image('wood shield.dmi',pixel_y = i)

					while(active && M)
						if(M && M.chakra(getCost()))
							O.SetCenter(M.Cx()-16,M.Cy()-8,M.z)
							O.step_x += (cos(-M.client.mouse.angle+90)*16)
							O.step_y += (sin(-M.client.mouse.angle+90)*16)
							O.transform = turn(matrix(),M.client.mouse.angle)
							O.update_layer()
							for(var/mob/player/m in obounds(O,0))
								if(m != M)
									m.slice("wood hit",1)
									m.knockback(16+M.vit,-kget_angle(M,m),2)
						else
							active=0
						sleep(world.tick_lag)
					O.pewt()
					del(O)
					M.rooted=0
				else
					active=0

			var/tmp/active=0


		trample
			element = "earth"
			desc = "After a long charge up, rush forward and deal massive damage to foes you hit until you run out of stamina. Upgrade to increase damage. Scales with Tai."
			CD=10
			onUse(mob/player/M)
				M.can_move = 0
				for(var/i=0,i<30*grade,i++)
					if(M.damaged > world.time)
						M.can_move=1
						return

					flick("attack",M)
					M.dust(rand(1,3))
					M.angle_step(M.client.mouse.angle,-1)
					sleep(world.tick_lag*2)


				var/trampled=list()
				while(M.stamina(2))

					flick("run",M)
					M.angle_step(M.client.mouse.angle,16)
					M.dust()
					M.dir = angle2dir(M.client.mouse.angle)
					for(var/mob/player/m in obounds(16,M)-trampled)
						trampled += m
						m.damage((20*grade)+M.tai,M,"physical")
						m.SetCenter(M.Cx(),M.Cy(),M.z)
						m.knockback(48*(M.big ? M.big : 1),-kget_angle(M,m)+90,4*(M.big ? M.big : 1))

					sleep(world.tick_lag)

				flick("",M)
				M.can_move=1



		vine_grab
			element = "earth"
			desc = "Reach out with a long extending vine and reel in the first foe it collides with. Upgrade to increase range. Scales with Nin."


			onUse(mob/player/M)
				M.can_move = 0
				for(var/i=0,i<4,i++)
					flick("attack",M)
					sleep(world.tick_lag)
				M.vinespeed = 1+((grade-1)*0.5)
				M.Shoot("vine",M.getMouse())

				M.doing=1
				var/R = 0

				while(M.doing && R++ < 50)
					flick("hand out",M)
					sleep(world.tick_lag)

				M.doing=0
				flick("",M)
				M.can_move=1



		stone_body
			element = "earth"
			lv=20
			desc = "Gain 100% physical and 70% magical protection for a short time. Upgrade to increase duration. Scales with Vit."

			onUse(mob/player/M)
				if(!M.stone)
					M.dust()
					M.dust()
					M.dust()
					M.color = rgb(50,50,50)
					M.stone = 1
					spawn((200*grade) + (M.vit*5))
						M.stone=0
						M.color = null
						M.dust()
						M.dust()
						M.dust()


		fireball
			element = "fire"
			CD=5
			desc = "Launch a magic damage dealing fireball towards your mouse. Upgrade to increase damage. Scales with Nin."
			onUse(mob/player/M)
				M.can_move = 0
				for(var/i=0,i<10,i++)
					flick("hurt",M)
					sleep(world.tick_lag)
				M.fireball = grade
				M.Shoot("fireball",M.getMouse())

				for(var/i=0,i<5,i++)
					flick("run",M)
					sleep(world.tick_lag)
				flick("",M)
				M.can_move=1


		explosive_punch
			element = "fire"
			desc = "Deal area of effect damage on contact with this powerful melee attack. Upgrade to increase damage. Scales with Tai."
			CD=5
			chakra_amount=20
			onUse(mob/player/M)

				flick("attack",M)
				M.can_move=0
				spawn(1)
					spawn(2)
						M.can_move=1
					M.zoomdash()
					M.dir = angle2dir(M.client.mouse.angle)

					for(var/mob/player/m in orange(1*(M.big ? round(M.big) : 1),M))
						if(M.dir == get_dir(M,m) || M.dir == turn(get_dir(M,m),45) || M.dir == turn(get_dir(M,m),-45))
							if(bounds_dist(M,m) < 16*(M.big ? round(M.big) : 1))
								m.damage((10*grade)+M.tai,M,"physical")
								m.knockback(48*(M.big ? M.big : 1),-kget_angle(M,m)+90,4*(M.big ? M.big : 1))
								m.explode()

								for(var/mob/player/m2 in obounds(96,m))
									if(M.can_hurt(m2))
										m2.damage(15+M.tai,M,"physical")
										m2.knockback(48*(M.big ? M.big : 1),-kget_angle(M,m)+90,4*(M.big ? M.big : 1))

		blaze
			element = "fire"
			chakra_amount = 1
			desc = "Toggle on/off a form where you take increased damage but move and have increased stamina. Drains MP while active. Upgrade to increase move speed/stamina increase. Scales with Agi."
			onUse(mob/player/M)
				if(!active)
					active=1
					M.color = "red"
					if(!my_img)
						var/image/I = image('fire aura.png',pixel_x = -16,pixel_y = -16)
						I.appearance_flags = RESET_COLOR
						my_img = I
					M.underlays += my_img
					M.blazed = grade+(M.agi*0.1)

					while(active && M)
						if(!(M && M.chakra(0.05)))
							active=0
						sleep(world.tick_lag)
					M.color = null
					M.underlays -= my_img
					active=0
					M.blazed=0
				else
					M.color = null
					M.underlays -= my_img
					active=0
					M.blazed=0


			var/tmp/image/my_img
			var/tmp/active=0


		flame_dash
			element = "fire"
			desc = "Quickly move forward and leave a trail of flames in your wake. Upgrade to increase distance. Scales with Nin."
			chakra_amount = 15
			CD = 2
			onUse(mob/player/M)
				M.can_move = 0

				var/F = 5 + (grade*3) + round(M.nin * 0.2)

				var/A = M.client.mouse.angle

				var/obj/next_flame

				while(F-- > 0)

					flick("run",M)
					M.angle_step(A,16)
					M.dust()
					M.dir = angle2dir(M.client.mouse.angle)
					if(bounds_dist(M,next_flame) > 4)
						var/obj/O = new/obj/flames(M)
						next_flame = O

					sleep(world.tick_lag)

				flick("",M)
				M.can_move=1


		giga_blast
			element = "fire"
			lv=20
			desc = "Fire envelopes everything around you, dealing massive damage after a long charge up and temporarily KOing you. Upgrade to increase range and damage. Scales with Nin."
			chakra_amount = 50
			onUse(mob/player/M)
				M.can_move = 0
				animate(M,color = "red",time = world.tick_lag*120)

				for(var/i=0,i<60,i++)
					if(M.damaged > world.time)
						M.can_move=1
						return

					flick("hurt",M)
					M.dust(rand(1,3))
					sleep(world.tick_lag*2)


				//explode everything
				var/exploded = list()
				for(var/i=0,i<7 + (4*grade),i++)
					spawn(i + (world.tick_lag*rand(1,5)))
						for(var/turf/T in orange(i,M))
							if(get_dist(M,T) == i)
								T.explodei()
								for(var/mob/player/m2 in T.contents-exploded)
									if(M.can_hurt(m2))
										m2.damage(25+M.nin,M,"physical")
										m2.knockback(48*(M.big ? M.big : 1),-kget_angle(M,m2)+90,4*(M.big ? M.big : 1))
										exploded += m2
				M.color = null
				flick("",M)
				spawn(10)
					M.can_move=1
					M.KO()
					spawn(30)
						M.get_up()


		healing_drop
			element = "water"
			desc = "Leave a bubble on the ground that heals the next ally to walk over it for a value. Upgrade to increase healing. Scales with Con."
			CD = 5
			chakra_amount = 20
			onUse(mob/player/M)
				M.can_move = 0

				var/obj/healing_bubble/O = new/obj/healing_bubble(M)
				O.amount = 10*grade
				flick("hand out",M)
				spawn(1)
					M.can_move=1

		chakra_echo
			element = "water"
			desc = "Send out a pulse that grants stamina and chakra to nearby allies. Upgrade to increase effectiveness. Scales with Con."

			chakra_amount = 15
			CD = 3

			onUse(mob/player/M)
				M.can_move = 0

				var/obj/O = new/obj
				O.icon = 'effects.dmi'
				O.SetCenter(M.Cx()-16,M.Cy(),M.z)
				animate(O,transform = matrix()*6,time = 3)
				flick("water hit",O)
				O.spawndel(6)
				for(var/mob/player/m in orange(3,M))
					if(!M.can_hurt(m))
						m.mp += (15*grade)+M.con
						m.slice("water hit")
						m.stamina += (20*grade)+M.agi
						m.heal_number("[(15*grade)+M.con]")
						m.updateHud()
				flick("hand out",M)
				spawn(3)
					M.can_move=1

		icicle_shot
			element = "water"
			desc = "Fire a magic damage dealing icicle that slows enemies it hits. Upgrade to increase slowing. Scales with Nin."
			CD=3
			chakra_amount = 10
			onUse(mob/player/M)
				M.can_move = 0
				for(var/i=0,i<3,i++)
					flick("attack",M)
					sleep(world.tick_lag)
				M.icicle = grade
				M.Shoot("icicle",M.getMouse())

				for(var/i=0,i<2,i++)
					flick("hand out",M)
					sleep(world.tick_lag)
				flick("",M)
				M.can_move=1


		tidal_wave
			element = "water"
			desc = "Unleash a wave of water that pushes away and damages foes. Upgrade to increase knockback and damage. Scales with Con and Nin."
			CD = 10
			chakra_amount = 20

			onUse(mob/player/M)
				M.can_move = 0
				for(var/i=0,i<5,i++)
					flick("attack",M)
					sleep(world.tick_lag)

				M.wave = grade

				M.Shoot("wave",M.getMouse())

				for(var/i=0,i<5,i++)
					flick("hand out",M)
					sleep(world.tick_lag)
				flick("",M)
				M.can_move=1


		revive
			element = "water"
			lv=20
			desc = "Restore the wounds and revive nearby knocked down players. Upgrade to decrease startup. Scales with Con."
			chakra_amount = 50

			onUse(mob/player/M)
				M.can_move = 0

				var/obj/O = new/obj
				O.icon = 'effects.dmi'
				O.SetCenter(M.Cx()-16,M.Cy(),M.z)
				animate(O,transform = matrix()*6,time = 3)
				flick("revive",O)
				O.spawndel(6)
				for(var/mob/player/m in orange(3,M))
					if(m.dead)
						m.wounds = 2
						m.dead=0
						m.get_up()
						m.slice("light hit")
						m.heal_number("revived")

				flick("hand out",M)
				spawn(7)
					M.can_move=1



obj
	flames
		New(mob/player/P)
			..()
			P.contents -= src
			owner = P
			SetCenter(P.Cx(),P.Cy(),P.z)
			spawndel(100)
		icon = 'effects.dmi'
		icon_state = "flames"
		var/mob/player/owner

		Cross(mob/player/P)
			if(istype(P))

				if(owner && P != owner && owner.can_hurt(P))

					P.damage(1,owner,"magic")
					pewt(2)
					del(src)
 			return 1

	log
		New(mob/player/P)
			..()
			P.contents -= src
			SetCenter(P.Cx()-8,P.Cy(),P.z)
			spawndel(40)

		Del()
			pewt(2)
			..()
		icon = 'effects.dmi'
		icon_state = "log"


	healing_bubble
		New(mob/player/P)
			..()
			P.contents -= src
			owner = P

			SetCenter(P.Cx(),P.Cy(),P.z)
			spawndel(600)
		icon = 'effects.dmi'
		icon_state = "healing bubble"
		var/mob/player/owner
		var/amount=5
		Cross(mob/player/P)
			if(istype(P))

				if(owner && !owner.can_hurt(P))

					P.hp += amount + owner.con
					P.heal_number("[amount + owner.nin]")
					P.updateHud("hp bar")
					pewt(5)
					del(src)
 			return 1

mob/player
	var
		jutsus = list()
		jutsu_points=1
		tmp/jutsu_shop=0
		tmp/vinespeed=0
		tmp/stone=0
		tmp/fireball=0
		tmp/icicle=0
	proc
		jutsu_shop()
			if(jutsu_shop)
				jutsu_shop=0
				for(var/obj/jutsu/J in w_jutsus)
					client.screen -= J
				hideHud("back")
				hideHud("jp")
			else
				jutsu_shop=1
				for(var/obj/jutsu/J in w_jutsus)
					if(level >= J.lv)
						var/xx=0
						for(var/obj/jutsu/j in jutsus)
							if(J.type == j.type)
								xx=1
						if(!xx)
							client.screen += J

				showHud("back")
				showHud("jp")
hud

	back
		set_pos()
			screen_loc = "WEST,SOUTH to EAST,NORTH"
		icon = 'tilestuff.dmi'
		icon_state = "back"
		update()
			..()
		plane=3
		mouse_opacity=0
		alpha=100
		New()
			..()
			hide()

	slot_1
		icon = 'skill slot.dmi'
		icon_state = "1"
		sx = "WEST:5"
		sy = "SOUTH"
		plane=4
		Click()
			if(mob_owner.jutsu_points && length(mob_owner.jutsus) < 1)
				mob_owner.jutsu_shop()
			else
				if(length(mob_owner.jutsus) >= 1 && mob_owner.jutsu_points)
					switch(input(usr,"[name]: [desc]\n Upgrade [mob_owner.jutsus[1]] for 1 Jutsu Point?") in list("Yes","No"))
						if("Yes")
							if(usr:jutsu_points)
								usr:jutsu_points--
								var/obj/jutsu/J = mob_owner.jutsus[1]
								J.grade++
								usr:updateHud()
								if(mob_owner.jutsu_shop)
									mob_owner.jutsu_shop()
		update()

			..()
			if(mob_owner.client.keys["1"])
				var/matrix/M = matrix()
				M.Translate(0,-8)
				animate(src,transform = M,time=1,easing = BACK_EASING)
			else
				transform = matrix()

			overlays = list()
			if(length(mob_owner.jutsus) >= 1 && mob_owner.jutsus[1])
				var/obj/jutsu/O = mob_owner.jutsus[1]
				slot_image.icon_state = O.name
				if(O.cooldown > world.time || (O.lv==20 && !mob_owner.ult))
					slot_image.color = rgb(50,50,50)
				else
					slot_image.color = null

				overlays += slot_image
				if(O.grade > 1)
					overlays += "grade [O.grade]"
			if(mob_owner.jutsu_points)
				overlays += "+"

		var/image/slot_image

		New()
			..()
			slot_image = image('jutsus.dmi',icon_state="",pixel_y = 8,pixel_x = 8)
	slot_rmb
		icon = 'skill slot.dmi'
		icon_state = "rmb"
		sx = "EAST-1"
		sy = "SOUTH"
		plane=4
		Click()
			if(mob_owner.weapon == "kunai")
				mob_owner.weapon = "shuriken"
			else
				if(mob_owner.weapon == "shuriken")
					mob_owner.weapon = "senbon"
				else
					if(mob_owner.weapon == "senbon")
						mob_owner.weapon = "kunai"
						mob_owner.update_overlays()
			mob_owner.updateHud("slot rmb")
			mob_owner.updateHud("ammo")

		update()

			..()
			if(mob_owner.rmb)
				var/matrix/M = matrix()
				M.Translate(0,-8)
				animate(src,transform = M,time=1,easing = BACK_EASING)
			else
				transform = matrix()

			overlays = list()

			if(mob_owner.weapon)

				slot_image.icon_state = mob_owner.weapon
				overlays += slot_image

		var/image/slot_image

		New()
			..()
			slot_image = image('jutsus.dmi',icon_state="",pixel_y = 8,pixel_x = 8)

	slot_2
		icon = 'skill slot.dmi'
		icon_state = "2"
		sx = "WEST+1:10"
		sy = "SOUTH"
		plane=4
		Click()
			if(mob_owner.jutsu_points && length(mob_owner.jutsus) < 2)
				mob_owner.jutsu_shop()
			else
				if(length(mob_owner.jutsus) >= 2 && mob_owner.jutsu_points)
					switch(input(usr,"[name]: [desc]\n Upgrade [mob_owner.jutsus[2]] for 1 Jutsu Point?") in list("Yes","No"))
						if("Yes")
							if(usr:jutsu_points)
								usr:jutsu_points--
								var/obj/jutsu/J = mob_owner.jutsus[2]
								J.grade++
								usr:updateHud()
								if(mob_owner.jutsu_shop)
									mob_owner.jutsu_shop()
		update()

			..()
			if((length(mob_owner.jutsus) >=1 && mob_owner.jutsu_points) || length(mob_owner.jutsus) >= 2)
				show()
			else
				hide()
				return
			if(mob_owner.client.keys["2"])
				var/matrix/M = matrix()
				M.Translate(0,-8)
				animate(src,transform = M,time=1,easing = BACK_EASING)
			else
				transform = matrix()
			overlays = list()
			if(length(mob_owner.jutsus) >= 2 && mob_owner.jutsus[2])
				var/obj/jutsu/O = mob_owner.jutsus[2]
				slot_image.icon_state = O.name
				if(O.cooldown > world.time || (O.lv==20 && !mob_owner.ult))
					slot_image.color = rgb(50,50,50)
				else
					slot_image.color = null

				overlays += slot_image
				if(O.grade > 1)
					overlays += "grade [O.grade]"
			if(mob_owner.jutsu_points)
				overlays += "+"

		var/image/slot_image
		New()
			..()
			slot_image = image('jutsus.dmi',icon_state="",pixel_y = 8,pixel_x = 8)
	slot_3
		icon = 'skill slot.dmi'
		icon_state = "3"
		sx = "WEST+2:15"
		sy = "SOUTH"
		plane=4
		Click()
			if(mob_owner.jutsu_points && length(mob_owner.jutsus) < 3)
				mob_owner.jutsu_shop()
			else
				if(length(mob_owner.jutsus) >= 3 && mob_owner.jutsu_points)
					switch(input(usr,"[name]: [desc]\n Upgrade [mob_owner.jutsus[3]] for 1 Jutsu Point?") in list("Yes","No"))
						if("Yes")
							if(usr:jutsu_points)
								usr:jutsu_points--
								var/obj/jutsu/J = mob_owner.jutsus[3]
								J.grade++
								usr:updateHud()
								if(mob_owner.jutsu_shop)
									mob_owner.jutsu_shop()
		update()

			..()
			if((length(mob_owner.jutsus) >=2 && mob_owner.jutsu_points) || length(mob_owner.jutsus) >= 3)
				show()
			else
				hide()
				return
			if(mob_owner.client.keys["3"])
				var/matrix/M = matrix()
				M.Translate(0,-8)
				animate(src,transform = M,time=1,easing = BACK_EASING)
			else
				transform = matrix()
			overlays = list()
			if(length(mob_owner.jutsus) >= 3 && mob_owner.jutsus[3])
				var/obj/jutsu/O = mob_owner.jutsus[3]
				slot_image.icon_state = O.name
				if(O.cooldown > world.time || (O.lv==20 && !mob_owner.ult))
					slot_image.color = rgb(50,50,50)
				else
					slot_image.color = null
				overlays += slot_image
				if(O.grade > 1)
					overlays += "grade [O.grade]"
			if(mob_owner.jutsu_points)
				overlays += "+"

		var/image/slot_image
		New()
			..()
			slot_image = image('jutsus.dmi',icon_state="",pixel_y = 8,pixel_x = 8)
	slot_4
		icon = 'skill slot.dmi'
		icon_state = "4"
		sx = "WEST+3:20"
		sy = "SOUTH"
		plane=4
		Click()
			if(mob_owner.jutsu_points && length(mob_owner.jutsus) < 4)
				mob_owner.jutsu_shop()
			else
				if(length(mob_owner.jutsus) >= 4 && mob_owner.jutsu_points)
					switch(input(usr,"[name]: [desc]\n Upgrade [mob_owner.jutsus[4]] for 1 Jutsu Point?") in list("Yes","No"))
						if("Yes")
							if(usr:jutsu_points)
								usr:jutsu_points--
								var/obj/jutsu/J = mob_owner.jutsus[4]
								J.grade++
								usr:updateHud()
								if(mob_owner.jutsu_shop)
									mob_owner.jutsu_shop()
		update()

			..()
			if((length(mob_owner.jutsus) >=3 && mob_owner.jutsu_points) || length(mob_owner.jutsus) >= 4)
				show()
			else
				hide()
				return
			if(mob_owner.client.keys["4"])
				var/matrix/M = matrix()
				M.Translate(0,-8)
				animate(src,transform = M,time=1,easing = BACK_EASING)
			else
				transform = matrix()
			overlays = list()
			if(length(mob_owner.jutsus) >= 4 && mob_owner.jutsus[4])
				var/obj/jutsu/O = mob_owner.jutsus[4]
				slot_image.icon_state = O.name
				if(O.cooldown > world.time || (O.lv==20 && !mob_owner.ult))
					slot_image.color = rgb(50,50,50)
				else
					slot_image.color = null
				overlays += slot_image
				if(O.grade > 1)
					overlays += "grade [O.grade]"
			if(mob_owner.jutsu_points)
				overlays += "+"

		var/image/slot_image
		New()
			..()
			slot_image = image('jutsus.dmi',icon_state="",pixel_y = 8,pixel_x = 8)
	slot_5
		icon = 'skill slot.dmi'
		icon_state = "5"
		sx = "WEST+4:25"
		sy = "SOUTH"
		plane=4
		Click()
			if(mob_owner.jutsu_points && length(mob_owner.jutsus) < 5)
				mob_owner.jutsu_shop()
			else
				if(length(mob_owner.jutsus) >= 5 && mob_owner.jutsu_points)
					switch(input(usr,"[name]: [desc]\n Upgrade [mob_owner.jutsus[5]] for 1 Jutsu Point?") in list("Yes","No"))
						if("Yes")
							if(usr:jutsu_points)
								usr:jutsu_points--
								var/obj/jutsu/J = mob_owner.jutsus[5]
								J.grade++
								usr:updateHud()
								if(mob_owner.jutsu_shop)
									mob_owner.jutsu_shop()
		update()

			..()
			if((length(mob_owner.jutsus) >=4 && mob_owner.jutsu_points) || length(mob_owner.jutsus) >= 5)
				show()
			else
				hide()
				return
			if(mob_owner.client.keys["5"])
				var/matrix/M = matrix()
				M.Translate(0,-8)
				animate(src,transform = M,time=1,easing = BACK_EASING)
			else
				transform = matrix()

			overlays = list()
			if(length(mob_owner.jutsus) >= 5 && mob_owner.jutsus[5])
				var/obj/jutsu/O = mob_owner.jutsus[5]
				slot_image.icon_state = O.name

				if(O.cooldown > world.time || (O.lv==20 && !mob_owner.ult))
					slot_image.color = rgb(50,50,50)
				else
					slot_image.color = null

				overlays += slot_image
				if(O.grade > 1)
					overlays += "grade [O.grade]"
			if(mob_owner.jutsu_points)
				overlays += "+"

		var/image/slot_image
		New()
			..()
			slot_image = image('jutsus.dmi',icon_state="",pixel_y = 8,pixel_x = 8)