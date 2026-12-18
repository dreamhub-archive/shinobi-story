//Suiryuudan and Suirou
obj/SuiryuudanAbil
	icon = 'Suiton.dmi'
	icon_state="SuiryuudanHead"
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
		var/obj/SuiryuudanTrail/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()
turf/WaterFall
	icon='Turf.dmi'
	icon_state="Fall"
	layer=MOB_LAYER+1
obj/Water
	icon='Turf.dmi'
	icon_state="water"
	var/damage
	New()
		spawn(300)
		del src
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				M.Health -= damage
				M.Ko()
				layer=MOB_LAYER+1
				del(src)
		if(istype(M,/turf))
			if(M.density)
				del(src)

	Move()
		var/obj/Water/A = new
		A.loc = src.loc
		A.dir = src.dir
		..()

obj/SuiryuudanTrail
	icon='Suiton.dmi'
	icon_state="SuiryuudanBody"
	density = 1
	var/damage
	New()
		spawn(20)
		del src

obj/Ninjutsu/Suiryuudan
	var/skill = 1
	icon='Skillcard.dmi'
	icon_state="Suiryuudan"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.45/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Suiton: Suiryuudan no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=usr.MaxChakra*(0.45/skill)
				var/obj/SuiryuudanAbil/A = new
				A.damage = (usr.Ninjutsu/5)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Suiton: Suiryuudan no Jutsu!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/SuirouAbil
	icon='Suiton.dmi'
	icon_state="Suirou"
	layer = MOB_LAYER+1

obj/Ninjutsu/Suirou
	var/skill = 1
	icon='Skillcard.dmi'
	icon_state="Suirou"
	Click()
		if(src in usr.contents)
			for(var/mob/M in get_step(usr,usr.dir))
				if((M.Ninjutsu+M.Resistance) <= (usr.Ninjutsu+usr.Control))
					if(usr.Chakra<usr.MaxChakra*(0.45/skill))
						return
					if(usr.firing)
						return
					if(usr.move)
						usr.firing=1
						src.Active=1
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Suiton: Suirou no Jutsu!"
						usr.MaxNinjutsu += (1 *0.001)
						usr.Chakra-=usr.MaxChakra*(0.45/skill)
						M.move=0
						M.overlays += new/obj/SuirouAbil
						usr.move=0
						sleep(75)
						M.move=1
						usr.move=1
						M.overlays -= new/obj/SuirouAbil
						spawn(45)
						usr.firing=0
						src.Active=0

obj/Ninjutsu/Daibakufu_no_Jutsu
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Daibakufu"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<150)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Suiton: Daibakufu no Jutsu has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=150
				var/obj/Water/A = new
				var/obj/Water/B = new
				var/obj/Water/C = new
				var/obj/Water/D = new
				A.damage = (usr.Ninjutsu/5)+1
				B.damage = (usr.Ninjutsu/5)+1
				C.damage = (usr.Ninjutsu/5)+1
				D.damage = (usr.Ninjutsu/5)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Suiton: Daibakufu no Jutsu!"
				usr.Jutsu_Gain()


				if(usr.dir==NORTH)
					A.loc=usr.loc
					B.loc=locate(usr.x-1,usr.y,usr.z)
					C.loc=locate(usr.x+1,usr.y,usr.z)
					D.loc=locate(usr.x+2,usr.y,usr.z)
				if(usr.dir==SOUTH)
					A.loc=usr.loc
					B.loc=locate(usr.x-1,usr.y,usr.z)
					C.loc=locate(usr.x+1,usr.y,usr.z)
					D.loc=locate(usr.x+2,usr.y,usr.z)
				if(usr.dir==EAST)
					A.loc=locate(usr.x,usr.y+1,usr.z)
					B.loc=usr.loc
					C.loc=locate(usr.x,usr.y-1,usr.z)
					D.loc=locate(usr.x,usr.y+2,usr.z)
				if(usr.dir==WEST)
					A.loc=locate(usr.x,usr.y+1,usr.z)
					B.loc=usr.loc
					C.loc=locate(usr.x,usr.y-1,usr.z)
					D.loc=locate(usr.x,usr.y+2,usr.z)

				A.dir = usr.dir
				B.dir = usr.dir
				C.dir = usr.dir
				D.dir = usr.dir
				walk(A,usr.dir)
				walk(B,usr.dir)
				walk(C,usr.dir)
				walk(D,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/IcePrison
	obj/IcePrison
	icon='IcePrison.dmi'
	layer = MOB_LAYER+1
obj/Ninjutsu/IcePrison
	var/skill = 1
	icon='IcePrison.dmi'
	Click()
		if(src in usr.contents)
			for(var/mob/M in get_step(usr,usr.dir))
				if((M.Ninjutsu+M.Resistance) <= (usr.Ninjutsu+usr.Control))
					if(usr.Chakra<usr.MaxChakra*(0.45/skill))
						return
					if(usr.firing)
						return
					if(usr.move)
						usr.firing=1
						src.Active=1
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Ninja Arts: Ice Prison!"
						usr.MaxNinjutsu += (1 *0.001)
						usr.Chakra-=usr.MaxChakra*(0.45/skill)
						M.move=0
						M.overlays += new/obj/IcePrison
						usr.move=0
						sleep(75)
						M.move=1
						usr.move=1
						M.overlays -= new/obj/IcePrison
						spawn(45)
						usr.firing=0
						src.Active=0
	icon='IcePrison.dmi'
	Click()
		if(src in usr.contents)
			for(var/mob/M in get_step(usr,usr.dir))
				if((M.Ninjutsu+M.Resistance) <= (usr.Ninjutsu+usr.Control))
					if(usr.Chakra<usr.MaxChakra*(0.45/skill))
						return
					if(usr.firing)
						return
					if(usr.move)
						usr.firing=1
						src.Active=1
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Ninja Arts: Ice Prison!"
						usr.MaxNinjutsu += (1 *0.001)
						usr.Chakra-=usr.MaxChakra*(0.45/skill)
						M.move=0
						M.overlays += new/obj/IcePrison
						usr.move=0
						sleep(75)
						M.move=1
						usr.move=1
						M.overlays -= new/obj/IcePrison
						spawn(45)
						usr.firing=0
						src.Active=0
/*obj/Ninjutsu/Gatsuga
	var/skill = 1
	icon='Skillcard.dmi'
	icon_state="Gatsuga"
	Click()
		if(src in usr.contents)
			for(var/mob/M in get_step(usr,usr.dir))
				if((M.Ninjutsu+M.Resistance) <= (usr.Ninjutsu+usr.Control))
					if(usr.Chakra<usr.MaxChakra*(0.45/skill))
						return
					if(usr.firing)
						return
					if(usr.Inuzuka)
						usr.firing=1
						src.Active=1
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Gatsuga no Jutsu!"
						usr.MaxNinjutsu += (1 *0.001)
						usr.Chakra-=usr.MaxChakra*(0.45/skill)
						usr.icon_state="2"
						usr.overlays += new/obj/Inuzuka/Gatsuga
						sleep(75)
						usr.icon_state=""
						usr.overlays -= new/obj/Inuzuka/Gatsuga
						spawn(45)
						usr.firing=0
						src.Active=0*/