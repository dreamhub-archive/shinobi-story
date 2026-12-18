/*
Techniques
Shosen no Jutsu - Healing Other (UnKO's)
In'yu Shometsu - Self Heal
Ranshinsho - Causes them to move funny
Deddo Kontan no Jutsu - Ressurection
*/
obj/Ninjutsu/Shosen
	icon='Skillcard.dmi'
	icon_state="Shosen"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(10/healskill))
				return
			for(var/mob/M in get_step(usr,usr.dir))
				usr.firing=1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Shosen no Jutsu!"
				M.UnKo()
				M.Health=M.MaxHealth
				M << "You have been healed to full health by [usr]"
				usr.Chakra-=(150/healskill)
				healskill+=(0.01*2)
				sleep(50)
				usr.firing=0

obj/Ninjutsu/Shometsu
	icon='Skillcard.dmi'
	icon_state="Shosen"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(10/healskill))
				return
			usr.firing=1
			viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: In'yu Shometsu no Jutsu!"
			usr.Health=usr.MaxHealth
			usr << "You have healed yourself to full health"
			usr.Chakra-=(150/healskill)
			healskill+=(0.01*2)
			sleep(50)
			usr.firing=0

/*obj/Ninjutsu/Chakra no Mesu
	icon='Skillcard.dmi'
	icon_state="Shosen"
	var/healskill=1
	Click()
		if(src in usr.contents)
			if(usr.firing)
				return
			if(usr.Chakra<(10/healskill))
				return
			for(var/mob/M in get_step(usr,usr.dir))
				usr.firing=1
				viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Chakra no Mesu!"
				M.Mesu()
				M.Health-=4
				M << "Your muscles and blood vessels have been sliced by [usr]"
				usr.Chakra-=(150/healskill)
				healskill+=(0.01*2)
				sleep(50)
				usr.firing=0
mob/proc/Mesu()
	sleep(3)
	usr.client:dir = EAST
	sleep(3)
	usr.client:dir = SOUTH
	sleep(3)
	usr.client:dir = WEST
	sleep(3)
	usr.client:dir = NORTH
	usr.times+=1
	if(usr.times>=10)
		usr<<"You sober up."
		usr.times=0
	else
		spawn(0)
			usr.Mesu()

mob/var/times=0*/