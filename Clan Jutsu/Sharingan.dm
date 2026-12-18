mob/var/Sharingan=0
obj/Doujutsu/Sharingan1
	icon='Skillcard.dmi'
	icon_state="Sharingan1"
	Click()
		if(src in usr.contents)
			if(!usr.Sharingan&&usr.Uchiha)
				usr.Sharingan=1
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s pupils begin turn red as they develop one of the wheel swirls<font color = white>*)"
				usr.overlays += 'Sharingan.dmi'
				usr.Taijutsu *= 1.2
				usr.Agility *= 1.5
				usr.drain4=1
				usr.drain4()
			else
				usr.Sharingan=0
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the red fades and the pupils retuns to normal<font color = white>*)"
				usr.overlays -= 'Sharingan.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				usr.drain4=0

obj/Doujutsu/Sharingan2
	icon='Skillcard.dmi'
	icon_state="Sharingan2"
	Click()
		if(src in usr.contents)
			if(!usr.Sharingan&&usr.Uchiha)
				usr.Sharingan=1
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s pupils begin turn red as they develop two of the wheel swirls<font color = white>*)"
				usr.overlays += 'Sharingan.dmi'
				usr.Taijutsu *= 1.5
				usr.Agility *= 2
				usr.Defence *=1.2
				usr.drain4=1
				usr.drain4()
			else
				usr.Sharingan=0
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the red fades and the pupils retuns to normal<font color = white>*)"
				usr.overlays -= 'Sharingan.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				usr.Defence = usr.MaxDefence
				usr.drain4=0

obj/Doujutsu/Sharingan3
	icon='Skillcard.dmi'
	icon_state="Sharingan3"
	Click()
		if(src in usr.contents)
			if(!usr.Sharingan&&usr.Uchiha)
				usr.Sharingan=1
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s pupils begin turn red as they develop three of the wheel swirls<font color = white>*)"
				usr.overlays += 'Sharingan.dmi'
				usr.Taijutsu *= 1.7
				usr.Agility *= 2.7
				usr.Defence *=1.5
				usr.drain4=1
				usr.drain4()
			else
				usr.Sharingan=0
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the red fades and the pupils retuns to normal<font color = white>*)"
				usr.overlays -= 'Sharingan.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				usr.Defence = usr.MaxDefence
				usr.drain4=0

mob/var/drain4=0
mob/proc
	drain4()
		spawn(10)
		if(usr.drain4)
			sleep(50)
			usr.Chakra -= 5
			usr.drain4()
		if(usr.Chakra<=0)
			viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the red fades and the pupils retuns to normal<font color = white>*)"
			usr.overlays -= 'Sharingan.dmi'
			usr.Taijutsu = usr.MaxTaijutsu
			usr.Agility = usr.MaxAgility
			usr.Defence = usr.MaxDefence
			usr.drain4=0
			usr.Sharingan=0



obj/Ninjutsu/Striking_Shadow_Snake
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="snake"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<10)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Striking Shadow Snake has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=10
				var/obj/Snakestrike/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Striking Shadow Snake!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/Ninjutsu/Ayatsuito_no_Jutsu
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Ayatsuito"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<10)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Ayatsuito no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=10
				var/obj/Wire/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Ayatsuito no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0


obj/Snakestrike
	icon='stirkingsnake.dmi'
	density = 1
	var/damage
	New()
		spawn(100)
		del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.move=0
				M.overlays +='bind.dmi'
				sleep(100)
				M.move=1
				M.overlays -='bind.dmi'
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)
	Move()
		var/obj/Snaketrail/A = new
		A.loc = src.loc
		A.dir = src.dir
obj/Wire
	icon='Wire.dmi'
	icon_state="Head"
	density = 1
	var/damage
	New()
		spawn(100)
		del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.move=0
				M.overlays +='Wire.dmi'
				sleep(100)
				M.move=1
				M.overlays -='Wire.dmi'
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)
	Move()
		var/obj/WireTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()

obj/WireTrail
	icon='Wire.dmi'
	icon_state="Trail"
	density =0
	var/damage
	New()
		spawn(70)
		del src

obj/Snaketrail
	icon='strikingtrail.dmi'
	density =0
	var/damage
	New()
		spawn(70)
		del src


mob/Crowbunshin/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Crowbunshin/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Crowbunshin/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.displaykey==usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)


mob/Crowbunshin
	var/function1
	New()
		..()
	Click()
		if(displaykey==usr.key)
			var/list/Choices=new/list
			Choices.Add("Attack Target")
			Choices.Add("Follow")
			Choices.Add("Stay")
			Choices.Add("Destroy Bunshin")
			Choices.Add("Destroy Bunshins")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Destroy Bunshins")
					for(var/mob/GravityBunshin/A)
						if(A.displaykey==usr.key)
							usr.Taijutsu += A.experiance
							usr.Strength += A.experiance
							usr.Agility += A.experiance
							usr.Defence += A.experiance
							A.overlays -= A.overlays
							spawn() flick('Gravity Vortex.dmi',A)
							del(A)
				if("Destroy Bunshin")
					usr.Taijutsu += src.experiance
					usr.Strength += src.experiance
					usr.Agility += src.experiance
					usr.Defence += src.experiance
					src.overlays -= src.overlays
					flick('Gravity Vortex.dmi',src)
					del(src)
				if("Follow")
					function1=1
					spawn while(function1==1)
						sleep(5)
						if(prob(20)) step_rand(src)
						else step_towards(src,usr)
				if("Stay") function1=2
				if("Attack Target")
					function1=3
					var/mob/list/Targets=new/list
					for(var/mob/M in oviewers(12)) Targets.Add(M)
					var/mob/Choice=input("Attack who?") in Targets
					for(var/mob/M in oviewers(12)) if(Choice==M)
						spawn while(function1==3)
							sleep(20)
							if(prob(10)) step_rand(src)
							else step_towards(src,M)
obj/Ninjutsu/CrowBunshin
	var/bunshinskill=1
	icon='Mangekyou.dmi'
	icon_state="Crow Bunshin"
	Click()
		if(src in usr.contents)
			var/bunshins=0
			if(usr.Chakra<7.5)
				return
			if(!usr.move)
				return
			for(var/mob/GravityBunshin/Z)
				if(Z.displaykey==usr.key)
					bunshins+=1
			if(bunshins<bunshinskill)
				if(prob(10/bunshinskill/bunshinskill/bunshinskill))
					usr<<"Your understanding of the Crow Bunshin has increased."
					bunshinskill+=1
				usr.Jutsu_Gain()
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=7.5
				var/mob/A=new/mob/GravityBunshin
				src.Active=1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Genshuku Bunshin no Jutsu!"
				flick('crowbunshin.dmi',A)
				A.Health=usr.Health/10
				A.MaxHealth=usr.MaxHealth/10
				A.Chakra=usr.Chakra/10
				A.MaxChakra=usr.MaxChakra/10
				A.Strength=usr.Strength/10
				A.Agility=usr.Agility/10
				A.Defence=usr.Defence/10
				A.Control=usr.Control/10
				A.Resistance=usr.Resistance/10
				A.Taijutsu=usr.Taijutsu/10
				A.Ninjutsu=usr.Ninjutsu/10
				A.Genjutsu=usr.Genjutsu/10
				A.displaykey = usr.key
				A.Class=usr.Class
				A.attackable=1
				A.Savable=0
				var/random=rand(1,4)
				if(random==1)
					A.loc=locate(usr.x-1,usr.y,usr.z)
				if(random==2)
					A.loc=locate(usr.x+1,usr.y,usr.z)
				if(random==3)
					A.loc=locate(usr.x,usr.y-1,usr.z)
				if(random==4)
					A.loc=locate(usr.x,usr.y+1,usr.z)
				A.name="[usr.name]"
				A.icon='crowbunshin.dmi'
				A.move=1
				src.Active=0
			else
				usr<<"You do not have the skill to create this many bunshins."