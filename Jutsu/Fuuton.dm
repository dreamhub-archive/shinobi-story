//Renkuudan and Kaze Dangan
obj/Ninjutsu/Kaze
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Kaze"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.60/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Fuuton: Kaze Dangan no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=usr.MaxChakra*(0.60/skill)
				var/obj/KazeAbil/A = new
				A.damage = (usr.Ninjutsu/5)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Kaze Dangan no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0


obj/KazeAbil
	icon='Fuuton.dmi'
	icon_state="KazeDangan"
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
				step(M,usr.dir)
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)

obj/Ninjutsu/Renkuudan
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Renkuudan"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.60/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Fuuton: Renkuudan no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=usr.MaxChakra*(0.60/skill)
				var/obj/RenkuudanAbil/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Fuuton: Renkuudan no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0


obj/RenkuudanAbil
	icon='Fuuton.dmi'
	icon_state="Renkuudan"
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
				step(M,usr.dir)
				step(M,usr.dir)
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)

obj/Fingerbullets
	icon='fingers.dmi'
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
				step(M,usr.dir)
				step(M,usr.dir)
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)
obj/Amaterasu
	icon='Amaterasu.dmi'
	icon_state="j"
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
				step(M,usr.dir)
				step(M,usr.dir)
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)

obj/Desertfuneral
	icon='Desertfuneral.dmi'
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
				step(M,usr.dir)
				step(M,usr.dir)
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)

