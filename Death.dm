/*
Death:
	Taken to Afterlife.
	Random Chance to be brought back to the hospital?
	Summoning: Impure World Resurrection

	289,11,20
*/
mob/proc
	Death()
		/var/mob/A = new/mob/Dead_Body
		A.loc=src.loc
		A.Health=0
		A.MaxHealth=0
		A.Savable=0
		A.displaykey = src.key
		A.name="[src.name]'s Body"
		A.icon=turn(src.icon,90)
		A.overlays.Add(src.overlays)
		sleep(2)
		src.loc = locate(289,11,20)
		src.Dead=1
		src << "You have died - You can either wait to be ressurected by someone from the living."
		src << "Report your death to an admin if you feel it was unjust."
		src << "Log into our forums to post your roleplay under the applications forum titled 'Death RP'."
		src << "Or remake and create a new character!"