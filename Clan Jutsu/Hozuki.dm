obj/Ninjutsu/Suika_no_Jutsu
	var/Suika=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Suika"
	Click()
		if(src in usr.contents)
			if(!Suika)
				if(usr.Chakra<60)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Suika no Jutsu has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=60
				usr.Agility *= 2.5
				usr.overlays += 'Suika.dmi'
				src.Active=1
				Suika=1
				usr.attackable=0
			else
				usr.Agility = usr.MaxAgility
				usr.overlays -= 'Suika.dmi'
				Suika=0
				src.Active=0
				usr.attackable=1

obj/Ninjutsu/Gousuiwan_no_Jutsu
	var/Gousuiwan=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Gousuiwan"
	Click()
		if(src in usr.contents)
			if(!Gousuiwan)
				if(usr.Chakra<60)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Gousuiwan no Jutsu has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=60
				usr.Taijutsu *= 2.5
				usr.overlays += 'Water Arm.dmi'
				src.Active=1
				Gousuiwan=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Water Arm.dmi'
				Gousuiwan=0
				src.Active=0

obj/Ninjutsu/Water_Propell_Jet
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Propel"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<100)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Suiton Style: Water Propell Jet has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=100
				var/obj/WaterAbil/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Suiton Style: Water Propell Jet!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/WaterAbil
	icon='Propel.dmi'
	icon_state="Head"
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
		var/obj/WaterTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()

obj/WaterTrail
	icon='Propel.dmi'
	icon_state="Trail"
	density = 1
	var/damage
	New()
		spawn(20)
		del src
