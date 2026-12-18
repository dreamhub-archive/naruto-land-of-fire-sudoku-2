atom/movable
	proc
		slice(i,n=3,c=null)

			var/obj/O = new/obj()
			O.SetCenter(Cx(),Cy(),z)
			O.icon = 'effects.dmi'
			flick(i ? i : "slice",O)
			var/matrix/M = matrix()
			O.layer = layer+1
			M.Scale(n,n)
			M.Turn(rand(1,360))
			O.transform = M
			if(c)
				O.color = c

			if(!i)

				O.blend_mode = ICON_MULTIPLY
			spawn(2)
				animate(O,alpha=0,time=5)
			O.spawndel(7)