client
	var/last_msg
	verb
		chat()
			if(istype(mob,/mob/player/))
				var/msg = input(src,"Say(goes to players in world)") as null|text
				if(msg == "/who")
					src << "Players online:"
					for(var/mob/player/M in players)
						src << "<font color = [M.village]>[M]: Level [M.level], [M.kills] kills"
				else if(msg == "/stuck")
					mob:wounds=0
					mob:die()
				else
					if(msg && msg != last_msg)
						last_msg = msg
						world << "<b><font color = [mob:village]>\[Lv[mob:level] [mob:rank()]] [mob.name]</b><font color=white> says: [html_encode(msg)]"



		vchat()
			if(istype(mob,/mob/player/))
				var/msg = input(src,"Village Say(goes to players in your village)") as null|text
				if(msg == "/who")
					src << "Players online:"
					for(var/mob/player/M in players)
						src << "<font color = [M.village]>[M]: Level [M.level], [M.kills] kills"
				else
					if(msg && msg != last_msg)
						last_msg = msg
						var/sent = list()

						for(var/mob/player/M in players)

							if(M.village == mob:village && !(M in sent))

								sent += M
								M << "\[Village]<b><font color = [mob:village]>\[Lv[mob:level] [mob:rank()]] [mob.name]</b><font color=white> says: [html_encode(msg)]"


mob/player/proc/rank()

	return "[rank_2()] [rank_1()]"

mob/player/proc/rank_2()
	if(kills < 5)
		return "Young"
	if(kills < 10)
		return "Novice"
	if(kills < 15)
		return "Student"
	if(kills < 20)
		return "Adept"
	if(kills < 25)
		return "Deadly"
	if(kills < 30)
		return "Expert"
	if(kills < 40)
		return "Master"
	if(kills < 50)
		return "Elder"
	if(kills < 70)
		return "Ultimate"
	if(kills < 100)
		return "Legendary"
	if(kills >=100)
		return "Godly"

mob/player/proc/rank_1()
	if(level < 5)
		return "Villager"
	if(level < 10)
		return "Genin"
	if(level < 15)
		return "Chunin"
	if(level <= 20 && !kage)
		return "Jounin"
	if(kage)
		return "[village] Kage"