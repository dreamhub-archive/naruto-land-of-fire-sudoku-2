mob
	title
		Move()
		Login()
			..()
			winset(src,"default","is-maximized=true")
			density=0
			loc = locate(50,50,1)
			client.screen += title_screen
			client.screen += title_center
	character_maker
		var
			village
			hair_icon
			hair_color
		Login()
			..()
			loc = null
			village = input(src,"What village would you like to join?") in list("red","blue")
			switch(input(src,"Choose a skin color.") in list("light","tan","dark"))
				if("light")
					icon = 'das player base.dmi'
				if("tan")
					icon = 'tan player base.dmi'
				if("dark")
					icon = 'black player base.dmi'
			switch(input(src,"What hair style do you want?") in list("anime","bald"))
				if("anime")
					hair_icon = 'anime hair.dmi'
			if(hair_icon)
				hair_color = input(src,"What is your hair color?") as null|color


			var/shirt_color = input(src,"What is your shirt color?") as null|color
			var/pants_color = input(src,"What is your pants color?") as null|color


			var/mob/player/P = new/mob/player
			P.hair_color = hair_color
			P.shirt_color = shirt_color
			P.pants_color = pants_color
			P.hair_icon = hair_icon
			P.icon = icon
			P.village = village
			client.mob = P
			P.loc = locate(P.respawn_loc())
			P.Save()
mob
	player
		var
			hair_color
			hair_icon

proc
	setup_title()
		title_screen = new/obj/title_screen
		title_center = new/obj/title_center

client
	proc/load()
		screen = list()
		mob.Load()

var/obj/title_screen
var/obj/title_center
world
	name = "ULTIMATE NARUTO GAME"
obj
	title_center
		screen_loc = "CENTER-8:2,CENTER-8"
		icon = 'title.png'

		plane = 4
		Click()
			if(istype(usr,/mob/title/))
				usr.client.load()



	title_screen

		screen_loc = "WEST,SOUTH to EAST,NORTH"
		icon = 'tilestuff.dmi'
		icon_state = "back"



		plane=3
		mouse_opacity=0
		alpha=200
		New()
			..()