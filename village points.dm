var/red_village_points=0
var/blue_village_points=0
proc
	blue_village_points()
		var/R=1
		if(Z1.belongs_to == "blue")
			R += 0.1
		if(Z2.belongs_to == "blue")
			R += 0.2
		if(Z3.belongs_to == "blue")
			R += 0.7

		return blue_village_points*R
	red_village_points()
		var/R=1
		if(Z1.belongs_to == "red")
			R += 0.1
		if(Z2.belongs_to == "red")
			R += 0.2
		if(Z3.belongs_to == "red")
			R += 0.7
		return red_village_points*R
var/players = list()
mob/player

	proc/village_message(msg)
		for(var/mob/player/P in players)
			if(P.village == village)
				P << "<font color = [village]><b>\[Village]</font> [msg]"

	proc/village_update(X)
		if(winning_village() != X)
			world << "<b><font size=2>The <font color=[winning_village()]>[winning_village()]</font><font size=2> village is now in the lead!"
		for(var/mob/player/P in players)
			P.updateHud("red vp")
			P.updateHud("blue vp")

	proc/gain_vp(amount)
		var/X = winning_village()
		if(village == "red")
			red_village_points += amount
		else
			blue_village_points += amount
		village_message("[src] gained [amount] points for the [village] village!")
		village_update(X)
		recharge_ults(amount)

	proc/recharge_ults(amount)
		for(var/mob/player/P in players)
			if(P.village == village)
				if(P.level >= 20)

					if(!P.ult)
						P.ult_points+=amount
						if(P.ult_points >= 20)
							P.ult=1
							P << "<b>Your ultimate is recharged."
	var/ult_points=0
	var/ult=1

	proc/winning_village()
		if(red_village_points() > blue_village_points())
			return "red"
		if(blue_village_points() > red_village_points())
			return "blue"

	proc/village_winning()
		if(village == "red")
			return red_village_points() > blue_village_points()
		if(village == "blue")
			return blue_village_points() > red_village_points()
