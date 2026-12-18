mob
	player
		var/tmp/obj/nameov1
		var/tmp/obj/nameov2
		New()
			..()
			nameoverlay()
		proc/nameoverlay()
			//if(!client)

			underlays -= nameov1
			var/obj/O = new/obj
			O.appearance_flags = RESET_COLOR|RESET_TRANSFORM

			O.maptext = "<center><font color=black>[name]"
			O.maptext_width = 96
			O.maptext_height = 64
			O.maptext_x = -32
			O.maptext_y = -24
			nameov1=O

			underlays += O

			underlays -= nameov2

			O = new/obj
			O.appearance_flags = RESET_COLOR|RESET_TRANSFORM

			O.maptext = "<center><font color=[village]>[name]"
			O.maptext_width = 96
			O.maptext_height = 64
			O.maptext_x = -33
			O.maptext_y = -24
			O.layer++
			nameov2=O

			underlays += O
