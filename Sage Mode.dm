mob/var/Hermit=0
obj/Senjutsu/Hermit_Mode
	icon='Skillcard.dmi'
	icon_state="Hermit"
	Click()
		if(src in usr.contents)
			if(!usr.Hermit)
				if(usr.Chakra<600)
					return
				usr.Hermit=1
				usr.MaxChakra*=1.5
				usr.Taijutsu *= 4.5
				usr.Control+=(usr.Control/1.5)
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s iris' turn yellow as a horizontal line replaces there pupil and the area around there eyes darken<font color = white>*)"
				usr.overlays += 'SageMode.dmi'
				usr.drain3=1
				usr.drain3()
			else
				usr.Hermit=0
				usr.Control=usr.MaxControl
				usr.MaxChakra/=1.5
				usr.Taijutsu = usr.MaxTaijutsu
				viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the color around them fades<font color = white>*)"
				usr.overlays -= 'SageMode.dmi'
				usr.drain3=0

mob/var/drain3=0
mob/proc
	drain3()
		spawn(10)
		if(usr.drain3)
			usr.Chakra -= 40
			usr.drain3()
		if(usr.Chakra<=0)
			usr.Hermit=0
			usr.Control=usr.MaxControl
			usr.MaxChakra/=1.5
			viewers() << "<font color = white>(*<font color=[usr.SayFont]>[usr]'s eyes return to normal as the color around them fades<font color = white>*)"
			usr.overlays -= 'SageMode.dmi'
			usr.drain3=0