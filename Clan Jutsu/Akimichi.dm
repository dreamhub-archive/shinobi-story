/*obj/Baiki
	Part1
		icon_state="1"
		layer=MOB_LAYER+1
		pixel_x = -32

	Part2
		icon_state="2"
		layer=MOB_LAYER+1
		pixel_x = 32
	Part3
		icon_state="3"
		layer=MOB_LAYER+1
		pixel_x = -32
		pixel_y = -32
	Part4
		icon_state="4"
		layer=MOB_LAYER+1
		pixel_y = -32

mob/Akimichi
	Baika
		icon='Baika.dmi'
		icon_state="1"
		layer=MOB_LAYER+1
		pixel_x = -32
		New()
			src.overlays += /obj/Baiki/Part1
			src.overlays += /obj/Baiki/Part2
			src.overlays += /obj/Baiki/Part3
			src.overlays += /obj/Baiki/Part4*/


obj/Taijutsu/Nikudan_Sensha
	var/Nikudan=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Nikudan"
	Click()
		if(src in usr.contents)
			if(!Nikudan)
				if(usr.Chakra<40)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Nikudan Sensha has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=40
				usr.Taijutsu *= 2.5
				usr.overlays += 'Human Bolder.dmi'
				src.Active=1
				Nikudan=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Human Bolder.dmi'
				Nikudan=0
				src.Active=0
obj/Taijutsu/Choudan_Bakugeki
	var/Choudan=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Choudan"
	Click()
		if(src in usr.contents)
			if(!Choudan&&usr.Red)
				if(usr.Chakra<170)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Choudan Bakugeki has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=170
				usr.Taijutsu *= 2.5
				usr.overlays += 'Choudan.dmi'
				usr.overlays -= 'Wings.dmi'
				src.Active=1
				Choudan=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Choudan.dmi'
				Choudan=0
				src.Active=0

obj/Ninjutsu/Bubun_Baika_no_Jutsu
	var/Bubun=0
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Bubun"
	Click()
		if(src in usr.contents)
			if(!Bubun)
				if(usr.Chakra<60)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Nikudan Sensha has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=60
				usr.Taijutsu *= 2.5
				usr.overlays += 'Bubun.dmi'
				src.Active=1
				Bubun=1
			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Bubun.dmi'
				Bubun=0
				src.Active=0

