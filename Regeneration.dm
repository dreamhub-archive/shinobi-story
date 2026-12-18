obj
	hudMeters
		health_01
			icon='HUD.dmi'
			icon_state="0"
			New(client/c)
				screen_loc="18,5"
				c.screen+=src
		health_02
			icon='HUD1.dmi'
			icon_state="0"
			New(client/c)
				screen_loc="19,5"
				c.screen+=src
	hudMeters2
		chakra_01
			icon='HUD2.dmi'
			icon_state="0"
			New(client/c)
				screen_loc="21,5"
				c.screen+=src
		chakra_02
			icon='HUD3.dmi'
			icon_state="0"
			New(client/c)
				screen_loc="22,5"
				c.screen+=src
mob
	var
		RegenHealth = 3
		RegenChakra = 2
		regen=1
		move=1
		strpcnt
		agipcnt
		defpcnt

		conpcnt
		respcnt

		taipcnt
		ninpcnt
		genpcnt

		ptotal
		etotal
		jtotal
mob
	proc
		updateHealth()
			var/percent=round(src.Health/src.MaxHealth*100,10)
			if(percent>100) percent=100
			if(percent<0) percent=0
			for(var/obj/hudMeters/o in src.client.screen)
				o.icon_state=num2text(percent)
			spawn(10)
			src.updateHealth()
		updateChakra()
			var/percent=round(src.Chakra/src.MaxChakra*100,10)
			if(percent>100) percent=100
			if(percent<0) percent=0
			for(var/obj/hudMeters2/o in src.client.screen)
				o.icon_state=num2text(percent)
			spawn(10)
			src.updateChakra()
		Hunger()
			if(usr.Hunger==usr.MaxHunger)
				usr.Stamina-=rand(1.5,18.5)
				usr.Defence/=2.5
				usr.Stamina/=1.5
			else
				usr.Hunger+= rand(0.3,1.2)
			spawn(450)
			Hunger()


		Regenerate()
			set background = 1
			usr.Greatest_Stat()
			usr.Learning()
			usr.Caps()

			usr.Ko()
			spawn(25)
			usr.Regenerate()

		/*RAttack()
			usr.regen=0
			spawn(70)
			usr.regen=1*/

		Caps()// Acad - 100, Genin - 500, Chuunin - 2000, Jounin - 5000, Anbu - 7500, Sannin - 10000.

			if(usr.MaxStrength > usr.Cap)
				usr.MaxStrength = usr.Cap
			if(usr.Exp > usr.Cap)
				usr.Exp = usr.Cap
			if(usr.MaxAgility > usr.Cap)
				usr.MaxAgility = usr.Cap
			if(usr.MaxDefence > usr.Cap)
				usr.MaxDefence = usr.Cap

			if(usr.MaxControl > usr.Cap)
				usr.MaxControl = usr.Cap
			if(usr.MaxResistance > usr.Cap)
				usr.MaxResistance = usr.Cap
			if(usr.MaxChakra > usr.Cap)
				usr.MaxChakra = usr.Cap

			if(usr.MaxNinjutsu > usr.Cap)
				usr.MaxNinjutsu = usr.Cap
			if(usr.MaxGenjutsu > usr.Cap)
				usr.MaxGenjutsu = usr.Cap
			if(usr.MaxTaijutsu > usr.Cap)
				usr.MaxTaijutsu = usr.Cap

		Greatest_Stat()
			//Energy
			usr.etotal=(usr.MaxControl+usr.MaxResistance)
			usr.conpcnt=((usr.MaxControl/etotal)*100)
			usr.respcnt=((usr.MaxResistance/etotal)*100)

			//Physical
			usr.ptotal=(usr.MaxStrength+usr.MaxAgility+usr.MaxDefence)
			usr.strpcnt=((usr.MaxStrength/ptotal)*100)
			usr.agipcnt=((usr.MaxAgility/ptotal)*100)
			usr.defpcnt=((usr.MaxDefence/ptotal)*100)

			//Jutsu
			usr.jtotal=(usr.MaxTaijutsu+usr.MaxNinjutsu+usr.MaxGenjutsu)
			usr.taipcnt=((usr.MaxTaijutsu/jtotal)*100)
			usr.ninpcnt=((usr.MaxNinjutsu/jtotal)*100)
			usr.genpcnt=((usr.MaxGenjutsu/jtotal)*100)

		Learning()
			if(usr.learning&&!usr.Class=="Academy Student")
				for(var/mob/M in oviewers(10))
					if(M.PrimaryElement=="Fire"||M.SecondaryElement=="Fire")
						if(usr.PrimaryElement=="Fire"||usr.SecondaryElement=="Fire")
							for(var/obj/Ninjutsu/Dragonfire/A in M.contents)
								if(A.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Dragonfire/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/Dragonfire

							for(var/obj/Ninjutsu/Housenka/B in M.contents)
								if(B.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Housenka/C in usr.contents)
											del C
										usr.contents += new/obj/Ninjutsu/Housenka

							for(var/obj/Ninjutsu/Hibashiri/C in M.contents)
								if(C.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Hibashiri/D in usr.contents)
											del D
										usr.contents += new/obj/Ninjutsu/Hibashiri

							for(var/obj/Ninjutsu/KatonBunshin/C in M.contents)
								if(C.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/KatonBunshin/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/KatonBunshin



					if(M.PrimaryElement=="Water"||M.SecondaryElement=="Water")
						if(usr.PrimaryElement=="Water"||usr.SecondaryElement=="Water")
							for(var/obj/Ninjutsu/Suirou/A in M.contents)
								if(A.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Suirou/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/Suirou

							for(var/obj/Ninjutsu/Suiryuudan/B in M.contents)
								if(B.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Suiryuudan/C in usr.contents)
											del C
										usr.contents += new/obj/Ninjutsu/Suiryuudan

							for(var/obj/Ninjutsu/MizuBunshin/C in M.contents)
								if(C.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/MizuBunshin/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/MizuBunshin

					if(M.PrimaryElement=="Wind"||M.SecondaryElement=="Wind")
						if(usr.PrimaryElement=="Wind"||usr.SecondaryElement=="Wind")
							for(var/obj/Ninjutsu/Kaze/A in M.contents)
								if(A.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Kaze/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/Kaze

							for(var/obj/Ninjutsu/Renkuudan/B in M.contents)
								if(B.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Renkuudan/C in usr.contents)
											del C
										usr.contents += new/obj/Ninjutsu/Renkuudan

							for(var/obj/Ninjutsu/OboroBunshin/C in M.contents)
								if(C.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/OboroBunshin/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/OboroBunshin

					if(M.PrimaryElement=="Earth"||M.SecondaryElement=="Earth")
						if(usr.PrimaryElement=="Earth"||usr.SecondaryElement=="Earth")
							for(var/obj/Ninjutsu/Doryudan/A in M.contents)
								if(A.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Doryudan/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/Doryudan

							for(var/obj/Ninjutsu/Doryuheki/B in M.contents)
								if(B.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Doryuheki/C in usr.contents)
											del C
										usr.contents += new/obj/Ninjutsu/Doryuheki

							for(var/obj/Ninjutsu/TsuchiBunshin/C in M.contents)
								if(C.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/TsuchiBunshin/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/TsuchiBunshin

					if(M.PrimaryElement=="Lightning"||M.SecondaryElement=="Lightning")
						if(usr.PrimaryElement=="Lightning"||usr.SecondaryElement=="Lightning")
							for(var/obj/Ninjutsu/Ikazuchi/A in M.contents)
								if(A.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/Ikazuchi/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/Ikazuchi

							for(var/obj/Taijutsu/Jibashi/B in M.contents)
								if(B.Active)
									if(prob(10))
										for(var/obj/Taijutsu/Jibashi/C in usr.contents)
											del C
										usr.contents += new/obj/Taijutsu/Jibashi

							for(var/obj/Ninjutsu/RaitonBunshin/C in M.contents)
								if(C.Active)
									if(prob(10))
										for(var/obj/Ninjutsu/RaitonBunshin/B in usr.contents)
											del B
										usr.contents += new/obj/Ninjutsu/RaitonBunshin

					for(var/obj/Genjutsu/Bunshin/C in M.contents)
						if(C.Active)
							if(prob(30))
								for(var/obj/Genjutsu/Bunshin/B in usr.contents)
									del B
								usr.contents += new/obj/Genjutsu/Bunshin
								src << "[usr] has learned Bunshin No Jutsu from [M]."

					for(var/obj/Genjutsu/Henge/C in M.contents)
						if(C.Active)
							if(prob(40))
								for(var/obj/Genjutsu/Henge/B in usr.contents)
									del B
								usr.contents += new/obj/Genjutsu/Henge
								src << "[usr] has learned Henge No Jutsu from [M]."

					for(var/obj/Ninjutsu/Kawarimi/C in M.contents)
						if(C.Active)
							if(prob(25))
								for(var/obj/Ninjutsu/Kawarimi/B in usr.contents)
									del B
								usr.contents += new/obj/Ninjutsu/Kawarimi
								src << "[usr] has learned Kawarimi No Jutsu from [M]."
				spawn(50)
				Learning()

