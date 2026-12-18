atom/var/tmp/has_tooltip
atom/proc/getTooltip()
	return has_tooltip

var/global_screen = list()
proc/init_global_hud()
	for(var/X in typesof(/hud/)-/hud)
		new X()

mob/player/proc/can_be_viewed(mob/player/p)
	if(client)
		return 0
	return 1
var/hide_hud=0
mob/player/proc
	updateHud(t)
		if(client) client.updateHud(t)
	useHud(t)
		if(client) client.useHud(t)
	hideHud(t)
		if(client) client.hideHud(t)
	showHud(t)
		if(client) client.showHud(t)
	showingHud(t)
		if(client)
			return client.showingHud(t)
	toggleHud(t)
		if(client) client.toggleHud(t)


client/var/screen_list = list()
client/var/hud/tooltip
client/proc
	getHud()
		for(var/X in typesof(/hud/)-/hud)
			var/hud/o = new X(src)
			if(o && !(o.name in screen_list))
				screen_list += o.name
				screen_list[o.name] = o
			o.update()
	objHud(t)
		if(t && (t in screen_list))
			var/hud/o = screen_list[t]
			return o

	hideHud(t)
		if(t && (t in screen_list))
			var/hud/o = screen_list[t]
			if(o)
				if(o.invisibility)
					return 0
				o.hide()
				return 1
	showingHud(t)
		if(t && (t in screen_list))
			var/hud/o = screen_list[t]
			if(o)
				return !o.invisibility
	showHud(t)
		if(t && (t in screen_list))
			var/hud/o = screen_list[t]
			if(o)
				if(!o.invisibility)
					return 0
				o.show()
				return 1
	toggleHud(t)
		if(!hideHud(t))
			showHud(t)

	updateHud(t)
		if(t && (t in screen_list))
			var/hud/o = screen_list[t]
			if(o)
				o.update()
		else
			for(var/hud/o in screen)
				o.update()
	useHud(t)
		if(t && (t in screen_list))
			var/hud/o = screen_list[t]
			if(o)
				o.use(mob)
hud

	parent_type = /obj
	var/tmp/generic=0
	var/tmp/sy=0
	var/tmp/sx=0
	layer=100
	plane = 3
	var/tmp/client/owner
	var/tmp/mob/player/mob_owner
	proc/use()
	Del()
		owner=null
		mob_owner=null
		..()
	New(client/c)
		set_pos()
		if(generic)
			if(c)
				del(src)
			global_screen+=src
		else if(!c)
			del(src)
		if(c)
			c.screen+=src
			owner = c
			mob_owner = c.mob
		if(hide_hud)
			del(src)

	proc/update()
	proc/set_pos()
		screen_loc = "[sx],[sy]"

	proc
		mouseover()
		mouseoff()
		hide()
			invisibility=3
		show()
			invisibility=0