mob/Dog/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Dog/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Dog/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Dog
	icon='Dog.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Dog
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
			Choices.Add("Unsummon Dog")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Dog")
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
mob/Wolf/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Wolf/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Wolf/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Wolf
	icon='Wolf.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Wolf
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
			Choices.Add("Unsummon Wolf")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Wolf")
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

mob/Cat/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Cat/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Cat/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Cat
	icon='Cat.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Cat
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
			Choices.Add("Unsummon Cat")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Cat")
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

mob/Toad/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Toad/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Toad/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Toad
	icon='Toad.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Toad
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
			Choices.Add("Unsummon Toad")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Toad")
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

mob/Slug/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Slug/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Slug/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Slug
	icon='Slug.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Slug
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
			Choices.Add("Unsummon Slug")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Slug")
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

mob/Snake/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Snake/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Snake/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Snake
	icon='Snake.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Snake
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
			Choices.Add("Unsummon Snake")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Snake")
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

mob/Med_Snake/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Med_Snake/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Med_Snake/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Med_Snake
	icon='MedSnake.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Med_Snake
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
			Choices.Add("Unsummon Snake")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Snake")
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



mob/Med_Toad/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Med_Toad/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Med_Toad/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Med_Toad
	icon='MedToad.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Med_Toad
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
			Choices.Add("Unsummon Toad")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Toad")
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



mob/Med_Slug/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Med_Slug/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Med_Slug/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(src.Owner == usr.key)
		if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
			walk_towards(src,o_l)

mob/Med_Slug
	icon='MedSlug.dmi'
	Bump(mob/M)
		..()
		if(istype(M,/mob/))
			if(Owner==M.key)
				return
			else
				var/damage = src.Taijutsu
				M.Health -= damage
				src.attacking = 1
				sleep(5)
				src.attacking = 0
mob/Med_Slug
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
			Choices.Add("Unsummon Slug")
			Choices.Add("Cancel")
			switch(input("Choose Option","",text) in Choices)
				if("Unsummon Slug")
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










obj/Ninjutsu/Dog_Summoning
	icon='Skillcard.dmi'
	icon_state="Tame1"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Dog/D in world)
				if(D.Owner==usr.key)
					usr << "You may only summon one Dog at a time."
					return
			var/mob/Dog/D = new()
			D.Owner = usr.key
			D.loc = usr.loc
			D.Taijutsu = usr.Taijutsu/4
			D.attackable=1
			D.Health=100
			D.MaxHealth=100

obj/Ninjutsu/InkDog_Summoning
	icon='Inkwolf.dmi'
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/InkDog/D in world)
				if(D.Owner==usr.key)
					usr << "You may only summon one Dog at a time."
					return
			var/mob/InkDog/D = new()
			D.Owner = usr.key
			D.loc = usr.loc
			D.Taijutsu = usr.Taijutsu/4
			D.attackable=1
			D.Health=100
			D.MaxHealth=100

obj/Ninjutsu/Slug_Summoning
	icon='Skillcard.dmi'
	icon_state="Slug"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Slug/D in world)
				if(D.Owner==usr.key)
					usr << "You may only summon one Slug at a time."
					return
			var/mob/Slug/D = new()
			D.Owner = usr.key
			D.loc = usr.loc
			D.Taijutsu = usr.Taijutsu/4
			D.attackable=1
			D.Health=100
			D.MaxHealth=100

obj/Ninjutsu/Wolf_Summoning
	icon='Skillcard.dmi'
	icon_state="Tame2"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Wolf/W in world)
				if(W.Owner==usr.key)
					usr << "You may only summon one Wolf at a time."
					return
			var/mob/Wolf/W = new()
			W.Owner = usr.key
			W.loc = usr.loc
			W.Taijutsu = usr.Taijutsu/2
			W.attackable=1
			W.Health=100
			W.MaxHealth=100


obj/Ninjutsu/Snake_Summoning
	icon='Skillcard.dmi'
	icon_state="Snake"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Snake/S in world)
				if(S.Owner==usr.key)
					usr << "You may only summon one Snake at a time."
					return
			var/mob/Snake/S = new()
			S.Owner = usr.key
			S.loc = usr.loc
			S.Taijutsu = usr.Taijutsu/5
			S.attackable=1
			S.Health=100
			S.MaxHealth=100

obj/Ninjutsu/Medium_Snake_Summoning
	icon='Skillcard.dmi'
	icon_state="MedSnake"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Med_Snake/S in world)
				if(S.Owner==usr.key)
					usr << "You may only summon one Snake at a time."
					return
			var/mob/Med_Snake/S = new()
			S.Owner = usr.key
			S.loc = usr.loc
			S.Taijutsu = usr.Taijutsu/2
			S.attackable=1
			S.Health=100
			S.MaxHealth=100

obj/Ninjutsu/Medium_Slug_Summoning
	icon='Skillcard.dmi'
	icon_state="MedSlug"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Med_Slug/S in world)
				if(S.Owner==usr.key)
					usr << "You may only summon one Slug at a time."
					return
			var/mob/Med_Slug/S = new()
			S.Owner = usr.key
			S.loc = usr.loc
			S.Taijutsu = usr.Taijutsu/2
			S.attackable=1
			S.Health=100
			S.MaxHealth=100

obj/Ninjutsu/Medium_Toad_Summoning
	icon='Skillcard.dmi'
	icon_state="MedToad"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Med_Toad/S in world)
				if(S.Owner==usr.key)
					usr << "You may only summon one Toad at a time."
					return
			var/mob/Med_Toad/S = new()
			S.Owner = usr.key
			S.loc = usr.loc
			S.Taijutsu = usr.Taijutsu/2
			S.attackable=1
			S.Health=100
			S.MaxHealth=100


obj/Ninjutsu/Cat_Summoning
	icon='Skillcard.dmi'
	icon_state="Tame3"
	Click()
		if(src in usr.contents)
			set src in usr.contents
			for(var/mob/Cat/C in world)
				if(C.Owner==usr.key)
					usr << "You may only summon one Cat at a time."
					return
			var/mob/Cat/C = new()
			C.Owner = usr.key
			C.loc = usr.loc
			C.Taijutsu = usr.Taijutsu/5
			C.attackable=1
			C.Health=100
			C.MaxHealth=100




mob/Log
	Log
		icon='Log.dmi'
		icon_state="Train"




/*obj/Ninjutsu/Tame
	var/Owner = null
	icon='Skillcard.dmi'
	icon_state="Tame"
	Click()
		if(mob/Animals/Wolf in oview(1))
			Owner=usr.key*/

obj/Gatsuga
	icon='Gatsuga!.dmi'
	icon_state=""
	layer=MOB_LAYER+5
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
	/*Move()
		var/obj/GatsugaTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()*/

obj/GatsugaTrail
	icon='Gatsuga!.dmi'
	icon_state="Trail"
	layer=MOB_LAYER+5
	var/damage
	New()
		spawn(100)
		del src


obj/Ninjutsu/Gatsuga
	var/skill=1
	var/Gatsuga=0
	icon='Skillcard.dmi'
	icon_state="Gatsuga"
	Click()
		if(src in usr.contents)
			if(!Gatsuga)
				if(usr.firing)
					return
				if(usr.Chakra<70)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Gatsuga no Jutsu has increased."
					skill+=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=70
				usr.overlays+= new/obj/Gatsuga
				var/obj/A = new/obj/GatsugaTrail(usr.loc)
				var/obj/B = new/obj/GatsugaTrail(usr.loc)
				walk_to(A,usr,1,1)
				walk_to(B,A,1,1)
				Gatsuga=1

				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Gatsuga no Jutsu!"
				usr.Jutsu_Gain()
				spawn(110)
				usr.overlays-= new/obj/Gatsuga
				src.Active=0
				Gatsuga=0
	/*Move()
		var/obj/GatsugaTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()*/



/*Gatsuga
	Part1
		icon='Gatsuga!.dmi'
		icon_state=""
		layer=MOB_LAYER+5
		pixel_x = -32
		pixel_y = -32
	Part2
		icon='Gatsuga!.dmi'
		icon_state="Trail"
		layer=MOB_LAYER+5
		pixel_x = 32
	Part3
		icon='Gatsuga!.dmi'
		icon_state="Trail"
		layer=MOB_LAYER+1
		pixel_x = -32
		pixel_y = -32
	Part4
		icon='Gatsuga!.dmi'
		icon_state="Trail"
		layer=MOB_LAYER+1
		pixel_y = 32
		pixel_x = -32
	Part5
		icon='Gatsuga!.dmi'
		icon_state="Trail"
		layer=MOB_LAYER+1
		pixel_y = -32
		pixel_x = -32
obj/Inuzuka
	Gatsuga
		icon='Gatsuga!.dmi'
		icon_state=""
		layer=MOB_LAYER+5
		New()
			src.overlays += /obj/Gatsuga/Part2*/
