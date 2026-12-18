area
	outside	// lay this area on the map anywhere you want it to change from night to day
		name=""
		layer = MOB_LAYER+100	// set this layer above everything else so the overlay obscures everything
		var
			lit = 1	// determines if the area is lit or dark.
			obj/weather/Weather	// what type of weather the area is having


		proc
			daycycle()
				lit = 1 - lit	// toggle lit between 1 and 0
				if(!lit)
					world << "<center><font color=yellow>The sun rises as a new day begins"
					overlays -= 'black50.dmi'	// remove the 50% dither
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					spawn(72000) daycycle()	// change the 20 to make longer days and nights
				else
					world << "<center><font color=yellow>The sun sets as the day comes to an end"
					overlays += 'black25.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays -= 'black25.dmi'	// remove the dither
					overlays += 'black50.dmi'	// add the 50% dither
					spawn(36000) daycycle()	// change the 20 to make longer days and nights

area
	outside2	// lay this area on the map anywhere you want it to change from night to day
		name=""
		layer = MOB_LAYER+100	// set this layer above everything else so the overlay obscures everything
		var
			lit = 1	// determines if the area is lit or dark.
			obj/weather/Weather	// what type of weather the area is having

		proc
			mistcycle()
				lit = 1 - lit	// toggle lit between 1 and 0
				if(!lit)
					world << "<center><font color=yellow>The sun rises as a new day begins and the mist gets lighter"
					overlays -= 'Mist2.dmi'	// remove the 50% dither
					overlays += 'Mist.dmi'	// add a 25% dither for a fading effect
					sleep(3)
					overlays -= 'Mist.dmi'	// add a 25% dither for a fading effect
					sleep(2000)
					overlays += 'Mist.dmi'	// add a 25% dither for a fading effect
					spawn(72000) mistcycle()
				else
					world << "<center><font color=yellow>The sun sets as the day comes to an end and the mist begins to get darker"
					overlays -= 'Mist.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays += 'Mist2.dmi'	// add the 50% dither
					spawn(36000) mistcycle()
		proc
			raincycle()
				lit = 1 - lit	// toggle lit between 1 and 0
				if(!lit)
					world << "<center><font color=yellow>The clouds close in as rain begins to drop from the sky"
					overlays -= 'Rain2.dmi'	// remove the 50% dither
					overlays += 'Rain.dmi'	// add a 25% dither for a fading effect
					sleep(3)
					overlays -= 'Rain.dmi'	// add a 25% dither for a fading effect
					sleep(2000)
					overlays += 'Rain.dmi'	// add a 25% dither for a fading effect
					spawn(72000) raincycle()
				else
					world << "<center><font color=yellow>The clouds roar as thunder and lighting strike down, the rain comes down heavier"
					overlays -= 'Rain.dmi'	// add a 25% dither for a fading effect
					sleep(3)	// pause a moment
					overlays += 'Rain2.dmi'	// add the 50% dither
					spawn(36000) raincycle()