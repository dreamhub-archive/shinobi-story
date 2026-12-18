mob/var
	Kyuubi=0
	HasKyuubi=0
	Kyuubi1=0
	HasKyuubi1=0
	Kyuubi2=0
	HasKyuubi2=0

obj/Kyuubi
	verb
		Unleash_Bijuu()
			set category="Bijuu"
			if(!usr.Kyuubi&&usr.HasKyuubi)
				usr.overlays += 'kyuubi.dmi'
				sleep(150)
				usr.overlays -= 'kyuubi.dmi'
				usr.overlays += 'Sharingan.dmi'
				usr.Kyuubi=1
				usr.Taijutsu *= 2
				usr.Agility *= 2.7
				return
			if(!usr.Kyuubi1&&usr.HasKyuubi1)
				usr.overlays += 'Kyuubi1.dmi'
				usr.overlays += 'Sharingan.dmi'
				usr.Kyuubi1=1
				usr.Taijutsu *= 3
				usr.Agility *= 4
				return
			if(!usr.Kyuubi2&&usr.HasKyuubi2)
				usr.overlays -= 'Kyuubi1.dmi'
				usr.overlays += 'Kyuubi2.dmi'
				usr.overlays += 'Sharingan.dmi'
				usr.Kyuubi2=1
				usr.Taijutsu *= 4.2
				usr.Agility *= 5
				return
		Control_Bijuu()
			set category="Bijuu"
			if(usr.Kyuubi2)
				usr.Kyuubi2_Revert()
				usr.overlays += 'Kyuubi1.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				return
			if(usr.Kyuubi1)
				usr.Kyuubi1_Revert()
				usr.overlays += 'kyuubi.dmi'
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				return
			if(usr.Kyuubi)
				usr.Kyuubi_Revert()
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
				return
mob/proc
	Kyuubi1_Revert()
		src.overlays -= 'Kyuubi1.dmi'
		usr.overlays -= 'Sharingan.dmi'
		src.Kyuubi1=0
	Kyuubi2_Revert()
		src.overlays -= 'Kyuubi2.dmi'
		usr.overlays -= 'Sharingan.dmi'
		src.Kyuubi2=0
	Kyuubi_Revert()
		src.overlays -= 'kyuubi.dmi'
		usr.overlays -= 'Sharingan.dmi'
		src.Kyuubi=0