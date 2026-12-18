Effect

	MysticWind2
	{
		Apply(loc,power,dir)
		{
			var/i
			var/turf/T
			T = loc
			if(T)
				var/mob/M = locate() in T
				if(M&&usr.Strength >= M.Strength)
					step(M,dir)
			if(T.density)
				return 0
			//Show the wind
			i = image('windeffect.dmi',loc, dir = get_dir(orig,loc))
			world << i
			spawn(1)
				del(i)
			//Use the base expansion algorithm
			return ..()
		}
	}



mob
	var
		windeffect = 0

mob
	proc
		windeffect()
			set background = 1
			spawn()
				while(usr.windeffect)
					new /Explosion(new /Effect/MysticWind2(usr.loc,1,9))
					sleep(rand(10,15))
mob
	var
		windeffect2 = 0

mob
	proc
		windeffect2()
			set background = 1
			spawn()
				while(usr.windeffect)
					new /Explosion(new /Effect/MysticWind(usr.loc,1,9))
					sleep(rand(10,15))
obj/Amaterasu
	icon = 'Amaterasu.dmi'
	icon_state = "j"
	density=1
	Bump(mob/M)
		M.Health-=rand(usr.Strength*usr.Chakra)
		icon_state = "i"
		M.windeffect = 0
		M.windeffect()
		M.Death()



obj/dirtrise
	icon = 'dirt_rise.dmi'
	density = 0
	layer = 9


obj/items/Weapon
	String
		icon='String.dmi'
		var/shuriken=1
		verb/Throw()
			var/obj/String/A = new
			A.damage = (usr.Ninjutsu/5)+2
			A.loc=usr.loc
			A.dir = usr.dir
			walk(A,usr.dir)
			if(shuriken==1)
				del(src)
				return
			shuriken-=1
			src.suffix = "You current have [src.shuriken] in this stack"



obj/items/Clothing/Medicsuit
	icon = 'medicsuit.dmi'
	Click()
		if(src in usr.contents)
			if(!src.worn)
				src.worn = 1
				src.suffix = "**Equipped**"
				usr.overlays += src.icon
			else
				src.worn = 0
				src.suffix=""
				usr.overlays -= src.icon

obj/items/Clothing/Medichat
	icon = 'bandann.dmi'
	Click()
		if(src in usr.contents)
			if(!src.worn)
				src.worn = 1
				src.suffix = "**Equipped**"
				usr.overlays += src.icon
			else
				src.worn = 0
				src.suffix=""
				usr.overlays -= src.icon
mob/var
	Skill_Earthprison=0
	Skill_Earthoverturn=0
	Skill_EarthFlowRiver=0



obj/items/Weapon
	Dead_Soul_Scroll

obj/Earthprison
	icon = 'Dotonprison.dmi'
	layer=4
	density=1
	t1
		icon_state="1"
		pixel_x = -16
		pixel_y = 20

	t2
		icon_state="2"
		pixel_x = 16
		pixel_y = 20
	t3
		icon_state="3"
		pixel_x = -16
		pixel_y = -12
	t4
		icon_state="4"
		pixel_x = 16
		pixel_y = -12
	d1
		icon_state="D1"
		pixel_x = -16
		pixel_y = 20
	d2
		icon_state="D2"
		pixel_x = 16
		pixel_y = 20
	d3
		icon_state="D3"
		pixel_x = -16
		pixel_y = -12
	d4
		icon_state="D4"
		pixel_x = 16
		pixel_y = -12

obj/items/Cigarette
	icon = 'Cigarette.dmi'
	Click()
		if(src in usr.contents)
			src.suffix = "**Equipped**"
			usr.overlays += src.icon
		else
			src.suffix=""
			usr.overlays -= src.icon