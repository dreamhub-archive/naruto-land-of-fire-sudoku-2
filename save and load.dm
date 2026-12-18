client/proc
	Save()
		mob:Save()

	Load()
		mob:Load()

client/var/tmp/loaded=0
client/var/loaded1=0
//if ur kage and u log out you lose kage
//no pk free zones for players with permadeath
client/Del()
	if(istype(mob,/mob/player))
		mob.Save()
	..()
mob
	var
		save_gold=5

	player

		var/Permadeath=0

		Logout()
			world << "<TT>[src] is offline."
			if(kage)
				lose_kage()

			Save()
			players -= src
			..()
			del(src)
		Save()

			var/savefile/F = new/savefile("Players/[copytext(mykey,1,2)]/[mykey].sav")
			F["x"] << x
			F["y"] << y
			F["z"] << z
			F["player"] << src
			src << "<font color = blue>Saved."

	lobby
		Logout()

			..()
			del(src)

		Login()
			loc = locate(1,1,1)
			name = key
			if(!client.loaded)
				client.loaded=1
				Load()

	proc/Load()

		if(client)
			if(fexists("Players/[copytext(ckey,1,2)]/[ckey].sav"))
				var/savefile/F = new/savefile("Players/[copytext(ckey,1,2)]/[ckey].sav")

				var/mob/player/P = null
				F["player"] >> P
				if(P)

					if(P.loc == null)
						P.loc = locate(P.respawn_loc())

					if(client)
						if(P.Permadeath)
							world << "<b><font size = 2>[client] has permanently died. Press 1 if you feel bad."
							client.screen = list()
							client.mob = new/mob/character_maker
							del(P)
							del(src)
							return
						else

							client << "Loaded."
							var/X
							var/Y
							var/Z
							F["x"] >> X
							F["y"] >> Y
							F["z"] >> Z
							P.loc = locate(X,Y,Z)

							if(P.loc == null || P.z != 1)
								P.loc = locate(P.respawn_loc())
							client.mob = P

					del(src)
				else
					client.mob = new/mob/character_maker
			else
				client.mob = new/mob/character_maker
	proc
		Save()