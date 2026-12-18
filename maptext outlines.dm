atom/movable/var/tmp/last_maptext=null
atom/movable/var/tmp/list/maptext_outlines

obj
	singleton_maptext
		standing = 0
		layer = -1
		appearance_flags = RESET_TRANSFORM|RESET_COLOR

var/obj/_maptext = new/obj/singleton_maptext()

atom/movable/proc/setmaptext(t,t2=null,c=null)
	if(last_maptext == t)
		return
	last_maptext = t

	if(istype(src,/mob/player))
		if(!src:client)
			return
		maptext = null
		t2 = t
	else
		maptext = t

	maptext_outline()

	if(t2 && c)
		maptext = "<font color=[c]>[t]"

atom/movable/proc/updatemaptext(t,t2=null,c=null)

	if(istype(src,/mob/player))
		if(!src:client)
			return
		maptext = null
		t2 = t
	else
		maptext = t

	maptext_outline()

	if(t2 && c)
		maptext = "<font color=[c]>[t]"

atom/movable/Del()
	loc = null
	..()

//var/world_objects = 0
//atom/movable/var/tmp/un = list()
//atom/movable/var/tmp/obj/maptext_outline
atom/movable/proc/maptext_outline(d)
	var/list/l
	if(maptext_outlines)
		l = underlays.Copy()
		l -= maptext_outlines
		maptext_outlines.len = 0
	else
		maptext_outlines = list()
		l = list()

	_maptext.maptext_width = maptext_width
	_maptext.maptext_height = maptext_height
	_maptext.maptext_x = maptext_x-1
	_maptext.maptext_y = maptext_y
	_maptext.maptext = "<font color=#010101>[maptext]"

	maptext_outlines += _maptext.appearance
	_maptext.maptext_x += 2
	maptext_outlines += _maptext.appearance
	_maptext.maptext_x -= 1
	_maptext.maptext_y += 1
	maptext_outlines += _maptext.appearance
	_maptext.maptext_y -= 2
	maptext_outlines += _maptext.appearance

	l += maptext_outlines
	underlays = l