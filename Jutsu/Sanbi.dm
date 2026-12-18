mob/var
	Sanbi=0
	HasSanbi=0

obj/Sanbi
	verb
		Unleash_Bijuu()
			set category="Bijuu"
			if(!usr.Sanbi&&usr.HasSanbi)
				usr.overlays += 'Sanbiarmor.dmi'
				sleep(150)
				usr.overlays -= 'Sanbiarmor.dmi'
				usr.overlays += 'Sharingan.dmi'
				usr.Sanbi=1
				usr.Taijutsu *= 2
				usr.Agility *= 2.7
		Control_Bijuu()
			set category="Bijuu"
			if(usr.Sanbi)
				usr.Sanbi_Revert()
				usr.overlays += 'Sanbiarmor.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility

mob/proc
	Sanbi_Revert()
		src.overlays -= 'Sanbiarmor.dmi'
		usr.overlays -= 'Sharingan.dmi'
		src.Sanbi=0
