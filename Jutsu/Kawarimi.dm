/*STAGES
1)Click Kawa
2)Click Ground
3)Move To Ground
*/
obj/Log
	icon='Log.dmi'
	New()
		spawn(60)
		del(src)

turf/DblClick()
	if(usr.Kawa&&!usr.KawaDelay)
		if(usr.Chakra>2)
			var/obj/Log/L=new()
			L.loc=usr.loc
			flick('shunshin.dmi',L)
			usr.MaxNinjutsu += (1 *0.001)
			usr.Chakra-=2
			usr.kawarimiskill+=1
			flick('shunshin.dmi',usr)
			usr.Move(src)
			usr.KawaDelay=1
			spawn(100)
			usr.KawaDelay=0
	if(usr.Shunshin&&!usr.ShunshinDelay)
		if(usr.Chakra>2)
			usr.MaxNinjutsu += (1 *0.001)
			usr.Chakra-=2
			usr.shunshinskill+=1
			flick('shunshin.dmi',usr)
			usr.Move(src)
			usr.ShunshinDelay=1
			usr.Shunshin=0
			usr << "Shunshin has been deactivated."
			spawn(100)
			usr.ShunshinDelay=0

mob/var
	Kawa=0
	KawaDelay=0
	kawarimiskill=1

obj/Ninjutsu/Kawarimi
	icon='Skillcard.dmi'
	icon_state="Kawarimi"
	Click()
		if(src in usr.contents)
			if(!usr.move|usr.KawaDelay)
				return
			if(!usr.Kawa)
				usr << "You have activated Kawarimi no Jutsu, to use it double click on a flat piece of ground to replace your body with an object and move to that area."
				usr.Kawa=1
			else
				usr << "You deactivate Kawarimi no Jutsu, you can no longer use this Jutsu until you reactivate it."
				usr.Kawa=0