//Jibashi and Ikazuchi Hakai
mob/var/Juuken=0
obj/var/Active=0
obj/Taijutsu/Jibashi
	var/Jibashi=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Jibashi"
	Click()
		if(src in usr.contents)
			if(!Jibashi)
				if(usr.Chakra<4)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Raiton: Jibashi no Jutsu has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=4
				usr.Taijutsu *= 1.5
				usr.overlays += 'Jibashi.dmi'
				src.Active=1
				Jibashi=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Jibashi.dmi'
				Jibashi=0
				src.Active=0
obj/Taijutsu/Juuken
	var/skill=1

	icon='Skillcard.dmi'
	icon_state="Juuken"
	Click()
		if(src in usr.contents)
			if(!usr.Juuken)
				if(usr.Chakra<8)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Juuken has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=8
				usr<<"Your have activated Hyuuga Secret Technique Juuken."
				usr.Taijutsu *= 1.5
				usr.overlays += 'Juuken.dmi'
				src.Active=1
				usr.Juuken=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Juuken.dmi'
				usr<<"Your have deactivated Juuken."
				usr.Juuken=0
				src.Active=0

obj/Ninjutsu/Ikazuchi
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="IkazuchiHakai"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<5)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Raiton: Ikazuchi Hakai no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=5
				var/obj/IkazuchiAbil/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Raiton: Ikazuchi Hakai no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/IkazuchiAbil
	icon='Raiton.dmi'
	icon_state="Ikazuchi Hakai"
	density = 1
	var/damage
	New()
		spawn(100)
		del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.Health -= damage
				M.Ko()
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)
	Move()
		var/obj/IkazuchiTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()

obj/IkazuchiTrail
	icon='Raiton.dmi'
	icon_state="Ikazuchi Hakai"
	density = 1
	var/damage
	New()
		spawn(20)
		del src




