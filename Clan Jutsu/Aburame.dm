mob/Bugs/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Bugs/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Bugs/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Bugs
	Bugs
	icon='Bugs.dmi'
	Health=100
	MaxHealth=100
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Chakra -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Bugs
	var/function
	var/Owner = null
	New()
		..()
	Click()
		if(Owner==usr.key)
			var/list/Choices=new/list
			Choices.Add("Attack Target")
			Choices.Add("Follow")
			Choices.Add("Stay")
			Choices.Add("Unsummon Bugs")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Bugs")
					flick('Smoke.dmi',src)
					del(src)
				if("Follow")
					function=1
					spawn while(function==1)
						sleep(5)
						if(prob(20)) step_rand(src)
						else step_towards(src,usr)
				if("Stay") function=2
				if("Attack Target")
					function=3
					var/mob/list/Targets=new/list
					for(var/mob/M in oviewers(12)) Targets.Add(M)
					var/mob/Choice=input("Attack who?") in Targets
					for(var/mob/M in oviewers(12)) if(Choice==M)
						spawn while(function==3)
							sleep(20)
							if(prob(10)) step_rand(src)
							else step_towards(src,M)


obj/Ninjutsu/Mushi_Yose_no_Jutsu
	icon='Skillcard.dmi'
	icon_state="Bugs"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Bugs/Bugs/R in world)
				if(R.Owner==usr.key)
					usr << "You may only summon one swarm of Bugs at a time."
					return
			var/mob/Bugs/Bugs/R = new()
			R.Owner = usr.key
			R.loc = usr.loc
			R.Taijutsu = usr.Taijutsu/3







obj/Ninjutsu/Kikaichuu_no_Jutsu
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Kikaichuu"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<5)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Kikaichuu no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=5
				var/obj/BugAbil/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Kikaichuu no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/BugAbil
	icon='Bugs.dmi'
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
		var/obj/BugTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()

obj/BugTrail
	icon='Bugs.dmi'
	icon_state="Trail"
	density = 1
	var/damage
	New()
		spawn(20)
		del src


obj/Ninjutsu/Mushi_Dama
	icon='Skillcard.dmi'
	icon_state="Mushidama"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<usr.MaxChakra*0.30)
					return
				usr.Chakra-=(usr.MaxChakra*0.30)
				var/list/V = new/list
				for(var/mob/M in oview())
					V.Add(M)
				var/mob/A=input("Who would you like to use the Mushi Dama on?") in V
				if(A==null)
					return
				if(usr.Ninjutsu >= A.Ninjutsu*1.1)
					A.overlays += 'Mushi Dama.dmi'
					A.move=0
					A.drain=1
					A.drain()
					A.icon_state="KO"
					viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Mushi Dama no Jutsu!"
					usr.MaxGenjutsu += (1 *0.01)
					sleep(150)
					A.overlays += 'Mushi Dama.dmi'
					A.move=1
					A.drain=0
					A.icon_state=""

				if(usr.Chakra<75)
					usr << "[A] has been drained by [usr]'s bugs!"
					A.drain=1
				if(usr.Chakra<4)
					usr << "[A] resisted it!"


