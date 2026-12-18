client
	proc/keys(k)
		if(k == "w")
			return keys["w"] || keys["north"]
		if(k == "a")
			return keys["a"] || keys["west"]
		if(k == "s")
			return keys["s"] || keys["south"]
		if(k == "d")
			return keys["d"] || keys["east"]
		return keys[k]
mob/player

	proc/move_speed()
		return move_speed
	proc/getMoveKeysBool()
		if(client)
			return (client.keys("a") ? 1 : 0) || (client.keys("w") ? 1 : 0) || (client.keys("s") ? 1 : 0) || (client.keys("d") ? 1 : 0)

	proc/getMoveKeys()
	//	if(client && client.has_to_type)
	//		return list()
	//	if(KEY_ATTACK && showingHud("grid manager"))
	//		return list()
		return list((client.keys("a") ? "a" : 0),(client.keys("w") ? "w" : 0),(client.keys("s") ? "s" : 0),(client.keys("d") ? "d" : 0))
	proc/x2k(k)
		switch(k)
			if("a")
				return -move_speed()
			if("d")
				return move_speed()
	proc/y2k(k)
		switch(k)
			if("w")
				return move_speed()
			if("s")
				return -move_speed()

	proc/MoveKeyDir(D=null)
		if(client)
			if(client.keys("a"))
				if(client.keys("s"))
					return SOUTHWEST
				if(client.keys("w"))
					return NORTHWEST
				return WEST
			if(client.keys("d"))
				if(client.keys("s"))
					return SOUTHEAST
				if(client.keys("w"))
					return NORTHEAST
				return EAST
			if(client.keys("w"))
				return NORTH
			if(client.keys("s"))
				return SOUTH
			if(D)
				return D

			return dir

	proc/getMoveDir(xx,yy)
		if(xx > 0)
			if(yy > 0)
				return NORTHEAST
			if(yy < 0)
				return SOUTHEAST

			return EAST
		if(xx < 0)
			if(yy > 0)
				return NORTHWEST
			if(yy < 0)
				return SOUTHWEST
			return WEST
		if(yy > 0)
			return NORTH
		if(yy < 0)
			return SOUTH