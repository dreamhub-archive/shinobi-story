mob/var
	Poison=0
	CurseSeal=0
	HasCurseSeal=0
	CurseSeal2=0
	HasCurseSeal2=0

	Earth_CurseSeal=0
	Earth_HasCurseSeal=0
	Earth_CurseSeal2=0
	Earth_HasCurseSeal2=0

	Heaven_CurseSeal=0
	Heaven_HasCurseSeal=0
	Heaven_CurseSeal2=0
	Heaven_HasCurseSeal2=0

	Stone_CurseSeal=0
	Stone_HasCurseSeal=0
	Stone_CurseSeal2=0
	Stone_HasCurseSeal2=0
obj/CurseSeal
	verb
		Unlock_Power()
			set category="Jutsus"
			if(!usr.CurseSeal&&usr.HasCurseSeal)
				usr.overlays += 'CurseSealAura.dmi'
				usr.Chakra *=3
				usr.CurseSeal=1
				usr.Taijutsu *= 3
				return

			if(!usr.Earth_CurseSeal&&usr.Earth_HasCurseSeal)
				usr.overlays += 'CurseSealAura.dmi'
				sleep(10)
				usr.overlays += 'Earth1.dmi'
				usr.overlays -= 'CurseSealAura.dmi'
				usr.Chakra *=2
				usr.Earth_CurseSeal=1
				usr.Taijutsu *= 2.4
				usr.Agility *= 4.4
				return
			if(!usr.Heaven_CurseSeal&&usr.Heaven_HasCurseSeal)
				usr.overlays += 'CurseSealAura.dmi'
				sleep(10)
				usr.overlays += 'Heaven1.dmi'
				usr.overlays -= 'CurseSealAura.dmi'
				usr.Chakra *=3.8
				usr.Heaven_CurseSeal=1
				usr.Taijutsu *= 3.5
				usr.Agility *= 2.6
				return
		Control_Power()
			set category="Jutsus"
			if(usr.Earth_CurseSeal)
				usr.Earth_CurseSeal()
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
					return
			if(usr.Heaven_CurseSeal)
				usr.Heaven_CurseSeal()
				usr.Taijutsu = usr.MaxTaijutsu
				usr.Agility = usr.MaxAgility
					return
			if(usr.CurseSeal)
				usr.CurseSeal()
				usr.Taijutsu = usr.MaxTaijutsu
					return
mob/proc
	CurseSeal()
		src.overlays -= 'CurseSealAura.dmi'
		usr.Chakra = usr.MaxChakra
		src.CurseSeal=0
	Earth_CurseSeal()
		usr.overlays -= 'Earth1.dmi'
		usr.Chakra = usr.MaxChakra
		src.Earth_CurseSeal=0
	Heaven_CurseSeal()
		usr.overlays -= 'Heaven1.dmi'
		usr.Chakra = usr.MaxChakra
		src.Heaven_CurseSeal=0



mob/proc
	Curse()
		if(src.HasCurseSeal==0)
			viewers(src) << "<font color=silver><b>[src] has been bite"
			src.Kyuubi2_Revert()
			src.Kyuubi1_Revert()
			src.Ko()
			src.Poison=1
			spawn(30)
			src.Poison()
		var/random=rand(1,20)
		if(random==5)
			src.HasCurseSeal=1
			spawn(1200)
			src.UnKo()
			src.Poison=0
		else
			src.Death()
			src.Poison=0
			return
		if(random==8)
			src.Earth_HasCurseSeal=1
			spawn(1200)
			src.UnKo()
			src.Poison=0
		else
			src.Death()
			src.Poison=0
			return
		if(random==2)
			src.Heaven_HasCurseSeal=1
			spawn(1200)
			src.UnKo()
			src.Poison=0
		else
			src.Death()
			src.Poison=0
			return
mob/proc
	Poison()
		if(src.Poison)
			src.Health -= rand(1,3)
			src.Ko()
			spawn(30)
			src.Poison()