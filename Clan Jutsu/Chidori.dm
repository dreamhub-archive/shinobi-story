mob/var/Chidori=0
obj/Ninjutsu/Chidori
	var/skill=1
	icon='Skillcard.dmi'
	icon_state="Chidori"
	Click()
		if(src in usr.contents)
			if(!usr.Chidori)
				if(usr.Chakra<400)
					return
				if(usr.resting)
					return
				if(prob(10/skill/skill/skill))
					usr<<"Your understanding of the Raiton: Chidori has increased."
					skill+=1
				usr.MaxTaijutsu += (1 *0.001)
				usr.Chakra-=400
				usr.Taijutsu *= 2.5
				usr.overlays += 'Chidori.dmi'
				usr.drain=1
				usr.Chidori=1
				usr.drain()

			else
				usr.Taijutsu = usr.MaxTaijutsu
				usr.overlays -= 'Chidori.dmi'
				usr.Chidori=0
				usr.drain=0


mob/var/drain=0
mob/proc
	drain()
		spawn(10)
		if(usr.drain)
			usr.Chakra -= 10
			usr.drain()
		if(usr.Chakra<=0)
			usr.Taijutsu = usr.MaxTaijutsu
			usr.overlays -= 'Chidori.dmi'
			usr.overlays -= 'Rasengan.dmi'
			usr.drain=0




