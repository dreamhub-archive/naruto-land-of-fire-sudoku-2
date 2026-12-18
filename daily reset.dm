proc/reset_VP()
	spawn()
		while(1)
			var/last_reset=0

			if(text2num(time2text(world.timeofday,"DD")) != last_reset)
				red_village_points=0
				blue_village_points=0
				last_reset = text2num(time2text(world.timeofday,"DD"))
				world << "<b><font size=3>THE VILLAGE POINTS HAVE BEEN RESET."

			sleep(600*60)