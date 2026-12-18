mob/proc
	get_steps(atom/ref,dir,num)
		var/x
		var/turf/T=ref:loc
		if(isturf(ref))
			T=ref
		for(x=0;x<num;x++)
			ref=get_step(ref,dir)
			if(!ref)break
			T=ref
		return T
mob/proc
	Quake_Effect(mob/M,duration,strength=1)
		if(!M.client)return
		spawn(1)
			var/x
			for(x=0;x<duration,x++)
				M.client.eye = get_steps(M,pick(NORTH,SOUTH,EAST,WEST),strength)
				sleep(1)
			M.client.eye=M


Effect
{

	var
	{
		atom/orig				// The point of origin for the explosion
		speed = 1				// The rate at which the explosion expands in ticks
		basepower = 2			// The strength of the explosion at ground zero
	}

	proc
	{
		Apply(loc,power,dir)	// The function to override in children classes to change behaviour of explosion.
		{
			return power - 1
		}
	}

	New(atom/p_orig, p_speed, p_basepower)
	{
		orig = p_orig
		speed = p_speed
		basepower = p_basepower
	}

	//------------------------
	//Mystic Wind Effect
	//------------------------

	MysticWind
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
			i = image('Amaterasu1.dmi',loc, dir = get_dir(orig,loc))
			world << i
			spawn(1)
				del(i)
			//Use the base expansion algorithm
			return ..()
		}
	}


}

Explosion
{

	var
	{
		Explosion/Queue/Q
	}

	New(Effect/theeffect)
	{
		var/loc
		var/pow
		var/dir
		var/dist
		var/lastdist = 0
		var/D

		Q = new()

		var/dirlist[] = list(NORTH,SOUTH,EAST,WEST,NORTHWEST,NORTHEAST,SOUTHWEST,SOUTHEAST)
		var/newpow = theeffect.Apply(theeffect.orig,theeffect.basepower,0)

		//Initialize the starting queue
		for(D in dirlist)
		{
			Q.L.Add(D)
			Q.L.Add(get_step(theeffect.orig,D))
			Q.L.Add(newpow)
			Q.L.Add(1)
		}

		while(Q.L.len)
		{
			dir = Q.Pop()
			loc = Q.Pop()
			pow = Q.Pop()
			dist = Q.Pop()
			if(lastdist != dist)
				if(theeffect.speed >= 0)
					sleep(theeffect.speed)
				lastdist = dist

			if(pow > 0 && loc)
			{
				//If there is only one bit set(ie: Cardinal direction)
				//this will return 0
				newpow = theeffect.Apply(loc,pow,dir)

				if(dir & (dir-1))
				{
					if(dir & NORTH)
					{
						Q.L.Add(NORTH)
						Q.L.Add(get_step(loc,NORTH))
						Q.L.Add(newpow)
						Q.L.Add(dist+1)
					}
					if(dir & SOUTH)
					{
						Q.L.Add(SOUTH)
						Q.L.Add(get_step(loc,SOUTH))
						Q.L.Add(newpow)
						Q.L.Add(dist+1)
					}
					if(dir & EAST)
					{
						Q.L.Add(EAST)
						Q.L.Add(get_step(loc,EAST))
						Q.L.Add(newpow)
						Q.L.Add(dist+1)
					}
					if(dir & WEST)
					{
						Q.L.Add(WEST)
						Q.L.Add(get_step(loc,WEST))
						Q.L.Add(newpow)
						Q.L.Add(dist+1)
					}
				}

				Q.L.Add(dir)
				Q.L.Add(get_step(loc,dir))
				Q.L.Add(newpow)
				Q.L.Add(dist+1)
			}
		}

	}

	Queue
	{
		var/L[]
		New()
		{
			L = new()
		}

		Del()
		{
			del(L)
		}

		proc
		{
			Pop()
			{
				. = L[1]
				L.Cut(1,2)
			}
		}
	}

}


atom/movable
	var
		movable = 0

mob/proc
	PotentialSurge()
		usr.Rocks()
		usr.windeffect = 1
		usr.windeffect()
		for(var/mob/A in view(50))
			if(A.client)
				Quake_Effect(A,58,1)
				viewers()<<sound('ep_tobira.wav')
				A << "<B>You feel the ground shake!"
		view(6)<<"<b><font size=1><font color=yellow>[usr]'s chakra pulsates around the area*"
		sleep(50)
		usr.windeffect = 0
		usr.windeffect()
		usr.Health+=1000
		usr.Strength+=75
		usr.Chakra+=125


mob/proc
	Rocks()
		spawn()
			set background = 1
			var/spot1 = usr.x + (rand(-4,4))
			var/spot2 = usr.y + (rand(-4,4))
			spot2 -= 3

			var/obj/dirtrise/R1 = new(locate(spot1,spot2,usr.z))
			walk(R1, NORTH)
			sleep(15)
			R1.movable = 0
			sleep(8)
			flick("break1",R1)
			sleep(12)
			del(R1)