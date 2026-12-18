/*
Punch
Ressucitate?
Kill
*/
mob/var
	attacking=0
	KO=0


mob/verb
	Kill()
		set category = "Combat"
		for(var/mob/M in get_step(src,dir))
			if(!usr.KO&&usr.move&&M.KO&&M.attackable&&!usr.attacking)
				for(var/obj/items/A in M.contents)
					A.loc = M.loc
				M.Death()
mob/verb
	Attack()
		set category = "Combat"
		var/random
		if(src.client==null)
			return
		if(src.Health==null)
			return

		for(var/mob/M in get_step(src,dir))


			if(usr.Weapon)
				if(!usr.resting&&!usr.KO&&usr.move&&!M.KO&&M.attackable&&!usr.attacking&&usr.Stamina >= 2)
					var/damage = rand((usr.Strength-M.Defence)-usr.Taijutsu,(usr.Strength-M.Defence)+usr.Taijutsu)*1.5
					if(damage<0)
						damage=0

					usr.attacking=1
					if((usr.Agility*rand(1,1.5)) >= M.Agility)
						random = rand(1,10)
						if(random<=9)
							if((usr.Strength*rand(1,2)) >= M.Defence)
								random = rand(1,10)
								if(random<=9)
									sleep(50/usr.Agility)
									flick("Weapon",usr)
									M.Health -= damage
									usr.attacking=0
									usr.overlays -= 'Chidori.dmi'
									usr.drain=0
									usr.overlays -= 'Rasengan.dmi'
									if(usr.Weapon&&usr.Samehada)
										sleep(50/usr.Agility)
										flick("Weapon",usr)
										M.Health -= damage
										M.Chakra -= damage*2
										usr.attacking=0
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
									if(Atton)
										sleep(50/usr.Agility)
										viewers() << "[usr] manages to cut [M]!"
										flick("Weapon",usr)
										M.Health -= damage
										usr.attacking=0
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'


								else
									sleep(50/usr.Agility)
									flick("Weapon",usr)
									M.Health -= ((damage/M.Defence)/1.5)
									usr.attacking=0
									usr.overlays -= 'Chidori.dmi'
									usr.drain=0
									usr.overlays -= 'Rasengan.dmi'
									if(usr.Weapon&&usr.Samehada)
										sleep(50/usr.Agility)
										flick("Weapon",usr)
										M.Health -= ((damage/M.Defence)/1.5)
										M.Chakra -= damage*1.5
										usr.attacking=0
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
									if(Atton)
										sleep(50/usr.Agility)
										viewers() << "[M] manages to block [usr]!"
										flick("Weapon",usr)
										M.Health -= ((damage/M.Defence)/1.5)
										usr.attacking=0
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'

						else
							random = rand(1,10)
							if(random<=8)
								if((usr.Strength*rand(1,2)) >= M.Defence)
									random = rand(1,10)
									if(random<=9)
										sleep(50/usr.Agility)
										flick("Weapon",usr)
										M.Health -= damage
										usr.attacking=0
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
										if(usr.Weapon&&usr.Samehada)
											sleep(50/usr.Agility)
											flick("Weapon",usr)
											M.Health -= damage
											M.Chakra -= damage*2
											usr.attacking=0
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'
										if(Atton)
											sleep(50/usr.Agility)
											viewers() << "[M] manages to cut [usr]!"
											flick("Weapon",usr)
											M.Health -= damage
											usr.attacking=0
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'


									else
										sleep(50/usr.Agility)
										flick("Attack",usr)
										M.Health -= ((damage/M.Defence)/1.5)
										usr.attacking=0
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
										if(usr.Weapon&&usr.Samehada)
											sleep(50/usr.Agility)
											flick("Weapon",usr)
											M.Health -= ((damage/M.Defence)/1.5)
											M.Chakra -= damage*1.5
											usr.attacking=0
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'
										if(Atton)
											sleep(50/usr.Agility)
											viewers() << "[M] manages to block [usr]!"
											flick("Attack",usr)
											M.Health -= ((damage/M.Defence)/1.5)
											usr.attacking=0
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'


							else
								sleep(50/usr.Agility)
								flick("Dodge",M)
								flick("Weapon",usr)
								usr.attacking=0
								usr.overlays -= 'Chidori.dmi'
								usr.drain=0
								usr.overlays -= 'Rasengan.dmi'
								if(Atton)
									sleep(50/usr.Agility)
									viewers() << "[M] manages to dodge [usr]!"
									flick("Weapon",usr)
									flick("Dodge",M)
									usr.attacking=0
									usr.overlays -= 'Chidori.dmi'
									usr.drain=0
									usr.overlays -= 'Rasengan.dmi'


					else
						sleep(50/usr.Agility)
						flick("Dodge",M)
						flick(usr,"Weapon")

						usr.attacking=0
						usr.overlays -= 'Chidori.dmi'
						usr.drain=0
						usr.overlays -= 'Rasengan.dmi'
						if(Atton)
							sleep(50/usr.Agility)
							viewers() << "[M] manages to dodge [usr]!"
							flick(usr,"Weapon")
							flick("Dodge",M)

							usr.attacking=0
							usr.overlays -= 'Chidori.dmi'
							usr.drain=0
							usr.overlays -= 'Rasengan.dmi'


					M.Ko()
					usr.attacking=0
					usr.Jutsu_Gain()
					/*usr.RAttack()
					if(M.client)
						M.RAttack()*/
					usr.Stamina -= 2
					if(usr.Stamina <0)
						usr.Stamina = 0
					sleep(20)
					usr.attacking=0


			else
				if(!usr.resting&&!usr.KO&&usr.move&&!M.KO&&M.attackable&&!usr.attacking&&usr.Stamina >= 2)

					var/damage = rand((usr.Strength-M.Defence)-usr.Taijutsu,(usr.Strength-M.Defence)+usr.Taijutsu)
					if(damage<=0)
						damage=0

					usr.attacking=1
					if((usr.Agility*rand(1,2)) >= M.Agility)
						random = rand(1,10)
						if(random<=9)
							if((usr.Strength*rand(1,2)) >= M.Defence)
								random = rand(1,10)
								if(random<=9)
									sleep(50/usr.Agility)
									flick("Attack",usr)
									M.Health -= damage
									usr.Taijutsu = usr.MaxTaijutsu
									usr.overlays -= 'Chidori.dmi'
									usr.drain=0
									usr.overlays -= 'Rasengan.dmi'
									usr.attacking=0
									var/random10=rand(1,20)
									if(prob(75))
										usr.Exp += rand(0.18,0.37)
									else
										if(random10==3)
											usr.Exp += rand(0.3,0.38)
									if(usr.Juuken)
										flick("Attack",usr)
										M.Health -= damage
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										M.Chakra -= damage*2
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
										sleep(50/usr.Agility)
										usr.attacking=0
										var/random70=rand(1,20)
										if(prob(75))
											usr.Exp += rand(0.18,0.37)
										else
											if(random70==3)
												usr.Exp += rand(0.3,0.38)

									if(usr.Rasengan)
										flick("Attack",usr)
										M.Health -= damage
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										step(M,usr.dir)
										step(M,usr.dir)
										step(M,usr.dir)
										step(M,usr.dir)
										usr.Rasengan=0
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
										sleep(50/usr.Agility)
										usr.attacking=0
										var/random70=rand(1,20)
										if(prob(75))
											usr.Exp += rand(0.18,0.37)
										else
											if(random70==3)
												usr.Exp += rand(0.3,0.38)

									if(Atton)
										sleep(50/usr.Agility)
										viewers() << "[usr] manages to hit [M]!"
										flick("Attack",usr)
										M.Health -= damage
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'

										usr.attacking=0
										var/random11=rand(1,20)
										if(prob(75))
											usr.Exp += rand(0.18,0.37)
										else
											if(random11==3)
												usr.Exp += rand(0.3,0.38)


								else
									sleep(50/usr.Agility)
									flick("Attack",usr)
									M.Health -= ((damage/M.Defence)/1.5)
									usr.Taijutsu = usr.MaxTaijutsu
									usr.overlays -= 'Chidori.dmi'
									usr.drain=0
									usr.overlays -= 'Rasengan.dmi'

									usr.attacking=0
									var/random20=rand(1,30)
									if(prob(75))
										usr.Exp += rand(0.15,0.29)
									else
										if(random20==3)
											usr.Exp += rand(0.25,0.29)
									if(usr.Juuken)
										flick("Attack",usr)
										M.Health -= ((damage/M.Defence)/1.5)
										M.Chakra -= damage*1.5
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
										sleep(50/usr.Agility)
										usr.attacking=0
										var/random80=rand(1,30)
										if(prob(75))
											usr.Exp += rand(0.15,0.29)
										else
											if(random80==3)
												usr.Exp += rand(0.25,0.29)

									if(usr.Rasengan)
										flick("Attack",usr)
										M.Health -= damage
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										step(M,usr.dir)
										step(M,usr.dir)
										usr.Rasengan=0
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'
										sleep(50/usr.Agility)
										usr.attacking=0
										var/random70=rand(1,20)
										if(prob(75))
											usr.Exp += rand(0.18,0.37)
										else
											if(random70==3)
												usr.Exp += rand(0.3,0.38)
									if(Atton)
										sleep(50/usr.Agility)
										viewers() << "[M] manages to block [usr]!"
										flick("Attack",usr)
										M.Health -= ((damage/M.Defence)/1.5)
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'

										usr.attacking=0
										var/random21=rand(1,30)
										if(prob(75))
											usr.Exp += rand(0.15,0.29)
										else
											if(random21==3)
												usr.Exp += rand(0.25,0.29)



						else
							random = rand(1,10)
							if(random<=8)
								if((usr.Strength*rand(1,2)) >= M.Defence)
									random = rand(1,10)
									if(random<=9)
										sleep(50/usr.Agility)
										flick("Attack",usr)
										M.Health -= damage
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'

										usr.attacking=0
										var/random30=rand(1,20)
										if(prob(75))
											usr.Exp += rand(0.18,0.37)
										else
											if(random30==3)
												usr.Exp += rand(0.3,0.38)
										if(usr.Juuken)
											flick("Attack",usr)
											M.Health -= damage
											M.Chakra -= damage*2
											usr.Taijutsu = usr.MaxTaijutsu
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'
											sleep(50/usr.Agility)
											usr.attacking=0
											var/random90=rand(1,20)
											if(prob(75))
												usr.Exp += rand(0.18,0.37)
											else
												if(random90==3)
													usr.Exp += rand(0.3,0.38)
										if(usr.Rasengan)
											flick("Attack",usr)
											M.Health -= damage
											usr.Taijutsu = usr.MaxTaijutsu
											usr.overlays -= 'Chidori.dmi'
											step(M,usr.dir)
											step(M,usr.dir)
											step(M,usr.dir)
											step(M,usr.dir)
											usr.Rasengan=0
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'
											sleep(50/usr.Agility)
											usr.attacking=0
											var/random70=rand(1,20)
											if(prob(75))
												usr.Exp += rand(0.18,0.37)
											else
												if(random70==3)
													usr.Exp += rand(0.3,0.38)
										if(Atton)
											sleep(50/usr.Agility)
											viewers() << "[usr] manages to hit [M]!"
											flick("Attack",usr)
											M.Health -= damage
											usr.Taijutsu = usr.MaxTaijutsu
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'

											usr.attacking=0
											var/random31=rand(1,20)
											if(prob(75))
												usr.Exp += rand(0.18,0.37)
											else
												if(random31==3)
													usr.Exp += rand(0.3,0.38)


									else
										sleep(50/usr.Agility)
										flick("Attack",usr)
										M.Health -= ((damage/M.Defence)/1.5)
										usr.Taijutsu = usr.MaxTaijutsu
										usr.overlays -= 'Chidori.dmi'
										usr.drain=0
										usr.overlays -= 'Rasengan.dmi'

										usr.attacking=0
										var/random40=rand(1,40)
										if(prob(75))
											usr.Exp += rand(0.15,0.22)
										else
											if(random40==10)
												usr.Exp += rand(0.2,0.27)
										if(usr.Juuken)
											flick("Attack",usr)
											M.Health -= ((damage/M.Defence)/1.5)
											M.Chakra -= damage*1.5
											usr.Taijutsu = usr.MaxTaijutsu
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'
											sleep(50/usr.Agility)
											usr.attacking=0
											var/random100=rand(1,40)
											if(prob(75))
												usr.Exp += rand(0.15,0.22)
											else
												if(random100==10)
													usr.Exp += rand(0.2,0.27)
										if(usr.Rasengan)
											flick("Attack",usr)
											M.Health -= damage
											usr.Taijutsu = usr.MaxTaijutsu
											usr.overlays -= 'Chidori.dmi'
											step(M,usr.dir)
											step(M,usr.dir)
											usr.Rasengan=0
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'
											sleep(50/usr.Agility)
											usr.attacking=0
											var/random70=rand(1,20)
											if(prob(75))
												usr.Exp += rand(0.18,0.37)
											else
												if(random70==3)
													usr.Exp += rand(0.3,0.38)
										if(Atton)
											sleep(50/usr.Agility)
											viewers() << "[M] manages to block [usr]!"
											flick("Attack",usr)
											M.Health -= ((damage/M.Defence)/1.5)
											usr.Taijutsu = usr.MaxTaijutsu
											usr.overlays -= 'Chidori.dmi'
											usr.drain=0
											usr.overlays -= 'Rasengan.dmi'

											usr.attacking=0
											var/random41=rand(1,40)
											if(prob(75))
												usr.Exp += rand(0.15,0.22)
											else
												if(random41==10)
													usr.Exp += rand(0.2,0.27)
							else
								sleep(50/usr.Agility)
								flick("Dodge",M)
								flick("Attack",usr)
								usr.Taijutsu = usr.MaxTaijutsu
								usr.overlays -= 'Chidori.dmi'
								usr.overlays -= 'Rasengan.dmi'
								usr.drain=0
								usr.Rasengan=0
								usr.Chidori=0
								usr.attacking=0
								var/random50=rand(1,40)
								if(prob(75))
									usr.Exp += rand(0.15,0.22)
								else
									if(random50==10)
										usr.Exp += rand(0.2,0.27)

								if(Atton)
									sleep(50/usr.Agility)
									flick("Dodge",M)
									viewers() << "[M] manages to dodge [usr]!"
									flick("Attack",usr)
									usr.Taijutsu = usr.MaxTaijutsu
									usr.overlays -= 'Chidori.dmi'
									usr.overlays -= 'Rasengan.dmi'
									usr.drain=0
									usr.Chidori=0
									usr.Rasengan=0
									usr.attacking=0
									var/random51=rand(1,40)
									if(prob(75))
										usr.Exp += rand(0.15,0.22)
									else
										if(random51==10)
											usr.Exp += rand(0.2,0.27)


					else
						sleep(50/usr.Agility)
						flick("Dodge",M)
						flick(usr,"Attack")
						usr.Taijutsu = usr.MaxTaijutsu
						usr.overlays -= 'Chidori.dmi'
						usr.overlays -= 'Rasengan.dmi'
						usr.drain=0
						usr.Chidori=0
						usr.Rasengan=0
						usr.attacking=0
						var/random60=rand(1,40)
						if(prob(75))
							usr.Exp += rand(0.15,0.22)
						else
							if(random60==10)
								usr.Exp += rand(0.2,0.27)

						if(Atton)
							sleep(50/usr.Agility)
							flick("Dodge",M)
							viewers() << "[M] manages to dodge [usr]!"
							flick(usr,"Attack")
							usr.Taijutsu = usr.MaxTaijutsu
							usr.overlays -= 'Chidori.dmi'
							usr.overlays -= 'Rasengan.dmi'
							usr.drain=0
							usr.Rasengan=0
							usr.Chidori=0
							usr.attacking=0
							var/random61=rand(1,40)
							if(prob(75))
								usr.Exp += rand(0.15,0.22)
							else
								if(random61==10)
									usr.Exp += rand(0.2,0.27)

					M.Ko()
					usr.attacking=0
					usr.Jutsu_Gain()
					/*usr.RAttack()
					if(M.client)
						M.RAttack()*/
					usr.Stamina -= 2
					if(usr.Stamina <0)
						usr.Stamina = 0
					sleep(2)
					usr.attacking=0
					return








mob/proc
	Ko()
		if(src.Health <= 0&&src.client)
			if(src.client==null)
				return
			if(src.Health <=0)
				src.Health = 1
			src.move=0
			src.KO=1
			src.icon_state = "KO"
			viewers(src) << "<font color=silver><b>[src] has been knocked-out"
			src.Kyuubi2_Revert()
			src.Kyuubi1_Revert()
			spawn (rand(500,1200))
			src.UnKo()
			return

		if(istype(src,/mob/KageBunshin)||istype(src,/mob/OboroBunshin))
			New()
			del(src)
		if(istype(src,/mob/Dog))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Wolf))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Snake))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Med_Snake))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Med_Slug))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Slug))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Med_Toad))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Cat))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/Toad))
			if(src.Health <=0)
				src.Health = 0
				New ()
				src.Ko()
				sleep(2)
				usr.attacking=0
		if(istype(src,/mob/TsuchiBunshin))
			if(src.Health <=0)
				src.Health = 0
				viewers(src) << "<font color = white>(*<font color=[src.SayFont]>[src] becomes disfigured as they melt into the ground<font color = white>*)"
				src.overlays = null
				flick('Mud.dmi',src)
				sleep(2)
				usr.attacking=0
				New ()
				del(src)
		if(istype(src,/mob/MizuBunshin))
			if(src.Health <=0)
				src.Health = 0
				viewers(src) << "<font color = white>(*<font color=[src.SayFont]>[src] becomes disfigured as they melt into the ground<font color = white>*)"
				src.overlays = null
				flick('Water.dmi',src)
				sleep(2)
				usr.attacking=0
				del(src)
		if(istype(src,/mob/KatonBunshin))
			if(src.Health <=0)
				src.Health = 0
				viewers(src) << "<font color = white>(*<font color=[src.SayFont]>[src] bursts into flames<font color = white>*)"
				src.overlays = null
				flick('Fire.dmi',src)
				sleep(2)
				usr.attacking=0
				del(src)
		if(istype(src,/mob/RaitonBunshin))
			if(src.Health <=0)
				src.Health = 0
				viewers(src) << "<font color = white>(*<font color=[src.SayFont]>[src] explodes into a number of electrical sparks<font color = white>*)"
				src.overlays = null
				flick(src,'Spark.dmi')
				sleep(2)
				usr.attacking=0
				del(src)

		if(istype(src,/mob/Bunshin))
			viewers(src) << "<font color = white>(*<font color=[src.SayFont]>[src] fades into the air<font color = white>*)"
			src.overlays = null
			flick('Bunshin.dmi',src)
			sleep(2)
			usr.attacking=0
			del(src)


		if(istype(src,/mob/Log/Log))
			if(src.Health <=0)
				src.Health = 0
				viewers(src) << "<font color = white>(*<font color=[src.SayFont]>The [src] breaks<font color = white>*)"
				src.overlays = null
				flick(src,'Broke.dmi')
				sleep(2)
				usr.attacking=0
				del(src)

	UnKo()
		if(src.KO)
			src.move=1
			src.attacking=0
			viewers(6) << "<font color=silver><b>[src] regains consciousness"
			sleep(2)
			src.attacking=0
			src.KO=0
			src.icon_state = ""


