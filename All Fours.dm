mob/proc/ObjectPlace(var/icon/i,L,Dense,Takeup,Takeside,mob/putter)
	var/list/is = icon_states(i)
	Takeup=round(Takeup)
	Takeside=round(Takeside)
	var/max_x=0
	var/max_y=0
	var/xy
	for(var/ist in is)
		xy = ist
	max_x = text2num(xy)
	var/current_x = 0
	var/current_y = 0

	for(var/ist in is)
		var/obj/o = new
		o.layer = L
		o.name = "null"
		o.dir = dir
		o.density=Dense
		o.overlays += icon(i, ist)
		o.Move(locate(src.x+ current_x-4,src.y+ current_y+3,src.z))

		if(max_y >= Takeup)
			current_y--
		if(max_y >= Takeside)
			max_y=0
		if(current_x >= max_x/Takeside)
			current_x = 0
		current_x++
		max_y++

obj/Ninjutsu/Shikyaku_no_Jutsu
	var/Jibashi=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="All_Fours"
	Click()
		if(src in usr.contents)
			if(!Jibashi)
				if(usr.Chakra<4)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Beast Mimicking Taijutsu Style has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=4
				usr.Agility *= 1.7
				usr.icon_state="2"
				src.Active=1
				Jibashi=1
			else
				usr.Agility = usr.MaxAgility
				usr.icon_state=""
				Jibashi=0
				src.Active=0

mob/var/Byakugan=0
mob/var/Mark=0
obj/Doujutsu/Byakugan
	icon='Skillcard.dmi'
	icon_state="Byakugan"
	Click()
		if(src in usr.contents)
			if(!usr.Byakugan&&usr.Hyuuga)
				usr.Byakugan=1
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s hidden iris becomes more apparent, as veins  bulge lateral to each eye.<font color = white>*)"
				usr.overlays += 'Hyuuga.dmi'
				usr.Taijutsu *= 1.2
				usr.Agility *= 1.5
				usr.drain5=1
				usr.drain5()
			else
				usr.Byakugan=0
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s iris and pupil become barely discernable with both appearing a milky white in color<font color = white>*)"
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				usr.drain5=0


mob/var/drain51=0
mob/proc
	drain51()
		spawn(10)
		if(usr.drain5)
			sleep(70)
			usr.Chakra -= 3
			usr.drain5()
		if(usr.Chakra<=0)
			viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s iris and pupil become barely discernable with both appearing a milky white in color<font color = white>*)"
			usr.Taijutsu = usr.MaxTaijutsu
			usr.Agility = usr.MaxAgility
			usr.Defence = usr.MaxDefence
			usr.drain5=0

obj/Ninjutsu/Control_Branch
	icon='Skillcard.dmi'
	icon_state="Byakugan"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.Chakra<usr.MaxChakra*0.30)
					return
				usr.Chakra-=(usr.MaxChakra*0.30)
				var/list/V = new/list
				for(var/mob/M in oview())
					V.Add(M)
				var/mob/A=input("Who would you like to use the Hyuuga Secret Control on?") in V
				if(A==null)
					return
				if(usr.Mark)
					A.move=0
					A.drain=1
					A.drain()
					A.icon_state="KO"
					viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Hyuuga Secret Control!"
					usr.MaxGenjutsu += (1 *0.01)
					sleep(200)
					A.move=1
					A.drain=0
					A.icon_state=""
				else
					usr << "[A] isn't part of the Hyuuga Branch Family!"
obj/Taijutsu/Hakke_Kuushou
	var/Hakke=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Palms"
	Click()
		if(src in usr.contents)
			if(!Hakke)
				if(usr.Chakra<4)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Hakke Kuushou has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=4
				usr.Taijutsu *= 1.5
				usr.overlays += 'Kuushou.dmi'
				src.Active=1
				Hakke=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Kuushou.dmi'
				Hakke=0
				src.Active=0

obj/Taijutsu/Juuho_Soushiken
	var/Juuho=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Hakke"
	Click()
		if(src in usr.contents)
			if(!Juuho)
				if(usr.Chakra<4)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Juuho Soushiken has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=4
				usr.Taijutsu *= 1.5
				usr.overlays += 'Juuho1.dmi'
				src.Active=1
				Juuho=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Juuho1.dmi'
				Juuho=0
				src.Active=0

mob/var/kaiten=0
obj/Ninjutsu/Hakkeshou_Kaiten
	var/skill=1
	icon='Hyuuga.dmi'
	icon_state="Hakkeshou Kaiten"
	Click()
		if(src in usr.contents)
			if(!usr.kaiten)
				if(usr.Chakra<125)
					return
				if(usr.resting)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Rasengan has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=125
				usr.Taijutsu *= 3
				usr.overlays += 'Kaiten.dmi'
				src.Active=1
				usr.move=0
				usr.drain=1
				usr.kaiten=1
				usr.drain()
				sleep(50)
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Kaiten.dmi'
				usr.Rasengan=0
				usr.drain=0
				usr.move=1
obj/Ninjutsu/Hakkeshou_Kuushou
	var/Kuusho=0
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!Kuusho)
				if(usr.Chakra<75)
					return
				icon='Base_Tan.dmi'
				icon_state="Focus"
				usr.ObjectPlace('64 palms.dmi',3,0,7,7,usr)
				usr.move=0
				sleep(150)
				usr.move=1
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of Hakkeshou Kuushou has improved."
					skill+=1
				usr.Jutsu_Gain()
				usr.MaxNinjutsu += (1 *0.00)
				usr.Chakra-=200
				usr.Ninjutsu *= 2

obj/Ninjutsu/Hakke_Hasangeki
	var/Geki=0
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!Geki)
				if(usr.Chakra<45)
					return
				usr.icon='Base_Tan.dmi'
				usr.icon_state="Attack"
				usr.overlays += 'Hasageki.dmi'
				usr.move=0
				sleep(20)
				usr.move=1
				usr.overlays -= 'Hasageki.dmi'
				usr.icon = 'Base_Tan.dmi'
				usr.icon_state = "n"
				usr.Jutsu_Gain()
				usr.MaxTaijutsu += (1 *0.00)
				usr.Chakra-=15
				usr.Taijutsu *= 2
				viewers()<< "[usr] says: Hakke Hasangeki!"

obj/Ninjutsu/Juuho
	var/Juuho
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!Juuho)
				if(usr.Chakra<85)
					return
				icon='Base_Tan.dmi'
				icon_state="Attack"
				usr.icon='Base_Tan.dmi'
				usr.icon_state="Attack"
				usr.overlays += 'Juuho.dmi'
				sleep(150)
				usr.overlays -= 'Juuho.dmi'
				usr.icon_state = "n"
				usr.Jutsu_Gain()
				usr.MaxTaijutsu += (1 *1.00)
				usr.Chakra-=27
				usr.Taijutsu *= 2
				viewers()<< "[usr] says: Juuho! Gentle Step Twin Lion Fist!"

obj/Taijutsu/Protective_CirclePalms
	var/protective
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!protective)
				if(usr.Chakra<100)
					return
				icon = 'P64.dmi'
				usr.icon_state = "Focus"
				usr.overlays += 'P64.dmi'
				usr.move=0
				A.Health -= usr.Strength
				sleep(80)
				usr.move=1
				usr.overlays -= 'P64.dmi'
				usr.icon_state = "n"
				usr.Jutsu_Gain()
				usr.MaxTaijutsu += (1 *1.00)
				usr.Chakra-=100
				usr.Taijutsu *= 2
				viewers()<< "[usr] says: Protective Palms!"
obj/Taijutsu/Palms
	var/palms
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!palms)
				if(usr.Chakra<100)
					return
				icon='64 palms.dmi'
				usr.underlays += 'jutsuicon.dmi'
				usr.icon = '64plm.dmi'
				A.Health -= usr.Strength
				usr.move=0
				A.Health -= usr.Strength
				sleep(40)
				usr.move=1
				usr.icon = 'Base_Tan.dmi'
				usr.icon_state = "n"
				usr.underlays -= 'jutsuicon.dmi'
				usr.Jutsu_Gain()
				usr.MaxTaijutsu += (1 *1.00)
				usr.Chakra-=100
				usr.Taijutsu *=2
				viewers()<< "[usr] says: 128 Trigrams!"

obj/Genjutsu/Tsukiyomi
	var/tsu
	var/skill=1
	icon = 'Tsukiyomi.dmi'
	Click()
		if(src. in usr.contents)
			if(!tsu)
				if(usr.Chakra<100)
					return
				var/list/V = new/list
				for(var/mob/A in viewers())
					V.Add(A)
				var/mob/A=input("Who would you like to use Tsukuyomi on?") in V
				A.move=0
				A.Health -= 30
				usr.move=0
				A.underlays +='Tsukiyomi.dmi'
				A.icon += 'Tsukiyomibase.dmi'
				A.loc=locate(190,28,8)
				viewers()<< "<font color=[usr.SayFont]>[usr] yells:</font> Your foolish, you've been caught in my Genjutsu from the start. Tsukiyomi!"
				sleep(50)
				A.move=1
				usr.move=1
				A.icon -= 'Tsukiyomibase.dmi'
				A.underlays -= 'Tsukiyomi.dmi'
			if(usr.Village == "Konohagakure")
				A.loc=locate(150,96,1)
			if(usr.Village == "Kirigakure")
				A.loc=locate(123,179,3)
			if(usr.Village == "Sunagakure")
				A.loc=locate(64,181,9)
			if(usr.Class == "Missing")
				A.loc=locate(65,103,2)
				usr.Jutsu_Gain()
			for(var/mob/M in oview(2))
				usr.Chakra-=60
				usr.Genjutsu *=2
				A.Health -=20



obj/Ninjutsu/FingerBullets
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="FingerBullet"
	Click()
		if(src in usr.contents)
			if(usr.move)
				if(usr.firing)
					return
				if(usr.Chakra<usr.MaxChakra*(0.60/skill))
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Finger Bullets  has increased."
					skill+=1
				usr.firing=1
				src.Active=1
				usr.MaxNinjutsu += (1 *0.001)
				usr.Chakra-=usr.MaxChakra*(0.60/skill)
				var/obj/Fingerbullets/A = new
				A.damage = (usr.Ninjutsu/4)+1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Finger Bullets!"
				usr.Jutsu_Gain()
				A.loc=usr.loc
				A.dir = usr.dir
				walk(A,usr.dir)
				spawn(45)
				usr.firing=0
				src.Active=0

obj/String
	icon='String.dmi'
	density=1
	var/damage
	Bump(mob/M)
		if(istype(M,/mob))
			if(M.attackable)
				if(M.Weapon&&M.attacking)
					if(get_step(M,src))
						walk(src,0)
						var/obj/items/Weapon/String/A = new
						A.loc = src.loc
						del(src)
					else
						M.Health -= damage
						M.Ko()
						del(src)
				else
					M.Health -= damage
					M.Ko()
					del(src)
		if(istype(M,/turf))
			if(M.density)
				walk(src,0)
				var/obj/items/Weapon/String/A = new
				A.loc = src.loc
				del(src)

obj/Ninjutsu/SandArmor
	var/sand
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!sand)
				if(usr.Chakra<100)
					return
				usr.attackable=0
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Finger Bullets  has increased."
					usr<<"[usr] says: Sand Armor!"
					skill+=1
					sleep(300)
					usr.attackable=1


obj/Ninjutsu/SandSphere
	var/sand
	var/skill=1
	Click()
		if(src in usr.contents)
			if(!sand)
				if(usr.Chakra<100)
					return
				usr.overlays += 'Sandsphere.dmi'
				usr.attackable=0
				usr.move=0
				sleep(50)
				usr.attackable=1
				usr.move=1
				usr.overlays -= 'Sandsphere.dmi'
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the SandPhere  has increased."
					skill+=1

