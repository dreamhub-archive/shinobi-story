/*
Magen: Jubaku Satsu - Tree binding

Kokuangyo no Jutsu - Darkness

Nehan Shoja no Jutsu - Sleep

Toton Jutsu - Spying
*/
obj/Magen
	icon='Trees.dmi'
	T1
		icon_state="Magen"
		layer=MOB_LAYER+5
	T2
		icon_state="2"
		pixel_x=-32
		layer=MOB_LAYER+5
	T3
		icon_state="3"
		pixel_y=32
		pixel_x=-32
		layer=MOB_LAYER+5
	T4
		icon_state="4"
		pixel_y=32
		layer=MOB_LAYER+5
	T5
		icon_state="5"
		pixel_y=32
		pixel_x=32
		layer=MOB_LAYER+5
	T6
		icon_state="6"
		pixel_y=64
		layer=MOB_LAYER+5
mob/var/magen=0
obj/Genjutsu
	Jabaku_Satsu
		icon='Skillcard.dmi'
		icon_state="Magen"
		Click()
			if(src in usr.contents)
				if(usr.move)
					if(usr.Chakra<usr.MaxChakra*0.45)
						return
					usr.Chakra-=(usr.MaxChakra*0.45)
					var/list/V = new/list
					for(var/mob/M in oview())
						V.Add(M)
					var/mob/A=input("Who would you like to use the Genjutsu on?") in V
					if(A==null)
						return
					if(usr.Genjutsu >= A.Genjutsu*1.3)
						A.icon_state="Focus"
						A.move=0
						A.magen=1
						A.overlays += new/obj/Magen/T1
						A.overlays += new/obj/Magen/T2
						A.overlays += new/obj/Magen/T3
						A.overlays += new/obj/Magen/T4
						A.overlays += new/obj/Magen/T5
						A.overlays += new/obj/Magen/T6
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Magen: Jubaku Satsu no Jutsu!"
						usr.MaxGenjutsu += (1 *0.01)
						sleep(500)
						if(A.magen)
							A.move=1
							A.Health -= (usr.Genjutsu/4)+1
							A.overlays -= /obj/Magen/T1
							A.overlays -= /obj/Magen/T2
							A.overlays -= /obj/Magen/T3
							A.overlays -= /obj/Magen/T4
							A.overlays -= /obj/Magen/T5
							A.overlays -= /obj/Magen/T6
							A.icon_state=""
					else
						usr << "[A] resists your Genjutsu!"


	Kokaungyo
		icon='Skillcard.dmi'
		icon_state="Kokaungyo"
//		Click()
//			if(src in usr.contents)
//				if(usr.move)

	Nehan_Shoja
		icon='Skillcard.dmi'
		icon_state="Nehan"
		Click()
			if(src in usr.contents)
				if(usr.move)
					if(usr.Chakra<usr.MaxChakra*0.30)
						return
					usr.Chakra-=(usr.MaxChakra*0.30)
					var/list/V = new/list
					for(var/mob/M in oview())
						V.Add(M)
					var/mob/A=input("Who would you like to use the Genjutsu on?") in V
					if(A==null)
						return
					if(usr.Genjutsu >= A.Genjutsu*1.1)
						A.overlays += 'Nehan.dmi'
						A.move=0
						A.icon_state="KO"
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Nehan Shoja no Jutsu!"
						usr.MaxGenjutsu += (1 *0.01)
						sleep(150)
						A.overlays -= 'Nehan.dmi'
						A.move=1
						A.icon_state=""
					else
						usr << "[A] resists your Genjutsu!"
	Toton
		icon='Skillcard.dmi'
		icon_state="Toton"
		Click()
			if(src in usr.contents)
				var/list/V = new/list
				for(var/mob/M in world)
					V.Add(M)
				var/mob/A=input("Who would you like to use the Genjutsu on?") in V
				usr.move=0
				usr.client.perspective=EYE_PERSPECTIVE
				usr.client.eye=A
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Toton no Jutsu!"
				usr.MaxGenjutsu += (1 *0.001)
				sleep(150)
				usr.client.perspective=EYE_PERSPECTIVE
				usr.client.eye=usr
				usr.move=1