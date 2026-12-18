mob/player
	var/tmp/kage=0
	proc
		become_kage()
			kage=1
			if(village == "red")
				red_kage=1
			if(village == "blue")
				blue_kage=1
			world << "<font color = [village]><font size=3><b>[village] has a new Kage."
			update_overlays()
		lose_kage()
			kage=0
			if(village == "red")
				red_kage=0
			if(village == "blue")
				blue_kage=0
			world << "<font color = [village]><font size=3><b>The [village] Kage is dead."


var
	blue_kage
	red_kage