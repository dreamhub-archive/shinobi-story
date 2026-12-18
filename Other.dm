obj/Ninjutsu/DesertFuneral
	var/skill = 1
	Click()
		if(src in usr.contents)
			for(var/mob/M in get_step(usr,usr.dir))
				if((M.Ninjutsu+M.Resistance) <= (usr.Ninjutsu+usr.Control))
					if(usr.Chakra<usr.MaxChakra*(0.45/skill))
						return
					if(usr.firing)
						return
					if(usr.move)
						usr.firing=1
						src.Active=1
						viewers(16) << "<font color=[usr.SayFont]>[usr] yells<font color = white>: Desert Funeral!"
						usr.MaxNinjutsu += (1 *0.001)
						usr.Chakra-=usr.MaxChakra*(0.45/skill)
						M.move=0
						M.overlays += new/obj/Desertfuneral
						usr.move=0
						sleep(75)
						M.move=1
						usr.move=1
						M.overlays -= new/obj/Desertfuneral
						spawn(45)
						usr.firing=0
						src.Active=0

