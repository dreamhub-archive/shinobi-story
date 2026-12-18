obj/Doujutsu/Mangekyou
	icon='Mangekyou.dmi'
	icon_state="Sasuke"
	Click()
		if(src in usr.contents)
			if(!usr.Sharingan&&usr.Uchiha)
				usr.Sharingan=1
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s pupils begin turn red as they develop a form of cluttered swirls<font color = white>*)"
				usr.overlays += 'Mangekyoueye.dmi'
				usr.Taijutsu *= 1.7
				usr.Agility *= 2.7
				usr.Defence *=1.5
				usr.drain4=1
				usr.drain4()
			else
				usr.Sharingan=0
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the red fades and the pupils retuns to normal<font color = white>*)"
				usr.overlays -= 'Mangekyoueye.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				usr.Defence = usr.MaxDefence
				usr.drain4=0

mob/var/drain1=0
mob/proc
	drain1()
		spawn(10)
		if(usr.drain4)
			sleep(50)
			usr.Chakra -= 5
			usr.drain4()
		if(usr.Chakra<=0)
			viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the red fades and the pupils retuns to normal<font color = white>*)"
			usr.overlays -= 'Mangekyoueye.dmi'
			usr.Taijutsu = usr.MaxTaijutsu
			usr.Agility = usr.MaxAgility
			usr.Defence = usr.MaxDefence
			usr.drain4=0
			usr.Sharingan=0