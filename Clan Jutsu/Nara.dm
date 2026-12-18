mob/var
	doing=0
	kagemane=0
	doingkagemane=0

mob
	icon='Skillcard.dmi'
obj
	Kagemane
		icon='Kagemane.dmi'
		icon_state="Head"
		density=1
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.move=0
				sleep(150)
				M.move=1
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)
	Kagemane2
		icon='Kagemane.dmi'

obj/Kagemane/MouseDrag()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
obj/Kagemane/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


obj/Kagemane/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...

	if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
		walk_towards(src,o_l)


obj/Ninjutsu/Kagemane
	icon='Skillcard.dmi'
	icon_state="Possession"
	Click(atom)
		if(usr.Nara)
			usr.doing = 1
			usr.kagemane=1
			usr.move=0
			var/obj/Kagemane/H = new /obj/Kagemane
			H.loc = usr.loc
			H.dir = usr.dir
			H.density=1
			var/obj/KagemaneTrail = new
			KagemaneTrail.loc = H.loc
			KagemaneTrail.dir = H.dir
			walk_towards(H,1,1)
			..()
			for(H in view(25))
				usr.kagemane=1
				sleep(150)
				del(H)
				usr.kagemane=0
				usr.move=1
				usr.doing=0

obj/KagemaneTrail
	icon='Kagemane.dmi'
	icon_state="Trail"
	density = 0
	New()
		spawn(130)
		del src






/*mob/var
	doing=0
	kagemane=0

mob
	icon='Skillcard.dmi'
obj
	Kagemane
		icon='Kagemane.dmi'
		icon_state="Head"
		density=1
	Kagemane2
		icon='Kagemane.dmi'

obj/Ninjutsu/Kagemane
	icon='Skillcard.dmi'
	icon_state="Possession"
	Click()
		if(usr.kagemane)
			return
		if(usr.move==1)
			return
		if(usr.doing==1)
			return
		else
			usr.move=0
			usr.doing = 1
			var/obj/Kagemane/K = new /obj/Kagemane
			K.loc = usr.loc
			K.dir = usr.dir
			usr.kagemane=1
			sleep(50)
			del(K)
			usr.doing=0
			usr.move=1
			usr.kagemane=0
			if(usr.kagemane==1)
				for(var/obj/Kagemane in view(25))
					step(K,NORTH)
					var obj/Kagemane2/B = new /obj/Kagemane2
					B.loc = locate(K.x,K.y-1,K.z)
					B.dir = K.dir
					More
					sleep(50)
					if(B in view(25))
						del(B)
						goto More
					else
						usr.kagemane=0
						return
					return
			if(usr.move==1)
				return
			else ..()

			if(usr.kagemane==1)
				for(var/obj/Kagemane in view(25))
					step(K,SOUTH)
					var obj/Kagemane2/B = new /obj/Kagemane2
					B.loc = locate(K.x,K.y+1,K.z)
					B.dir = K.dir
					More
					sleep(50)
					if(B in view(25))
						del(B)
						goto More
					else
						usr.kagemane=0
						return
					return
			if(usr.move==1)
				return
			else ..()



			if(usr.kagemane==1)
				for(var/obj/Kagemane in view(25))
					step(K,WEST)
					var obj/Kagemane2/B = new /obj/Kagemane2
					B.loc = locate(K.x+1,K.y,K.z)
					B.dir = K.dir
					More
					sleep(50)
					if(B in view(25))
						del(B)
						goto More
					else
						usr.kagemane=0
						return
					return
			if(usr.move==1)
				return
			else ..()


			if(usr.kagemane==1)
				for(var/obj/Kagemane in view(25))
					step(K,EAST)
					var obj/Kagemane2/B = new /obj/Kagemane2
					B.loc = locate(K.x-1,K.y,K.z)
					B.dir = K.dir
					More
					sleep(50)
					if(B in view(25))
						del(B)
						goto More
					else
						usr.kagemane=0
						return
					return
			if(usr.move==1)
				return
			else ..()*/