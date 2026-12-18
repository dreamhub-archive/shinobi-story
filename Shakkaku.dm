mob/Bijuu/MouseDrag()
	if(src.displaykey==usr.key)
		mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)
mob/Bijuu/New()
	..()
	mouse_drag_pointer=icon(src.icon,src.icon_state,src.dir)


mob/Bijuu/MouseDrop(o_o,s_l,o_l) //make it so if an object has been dragged to someplace...
	if(isturf(o_l)) //making sure it was dropped on the map, and not in a statpanel or off the map
		walk_towards(src,o_l)

obj/Shukaku
	Part1
		icon_state="1"
		layer=MOB_LAYER+1
		pixel_x = -32
		pixel_y = -32
	Part2
		icon_state="2"
		layer=MOB_LAYER+1
		pixel_y = -32
	Part3
		icon_state="3"
		layer=MOB_LAYER+1
		pixel_x = 32
		pixel_y = -32
	Part4
		icon_state="4"
		layer=MOB_LAYER+1
		pixel_x = -32
	Part5
		icon_state="6"
		layer=MOB_LAYER+1
		pixel_x = 32
	Part6
		icon_state="7"
		layer=MOB_LAYER+1
		pixel_x = -32
		pixel_y = 32
	Part7
		icon_state="8"
		layer=MOB_LAYER+1
		pixel_y = 32
	Part8
		icon_state="9"
		layer=MOB_LAYER+1
		pixel_x = 32
		pixel_y = 32
mob/Bijuu
	Shukaku
		icon='Shukaku.dmi'
		icon_state="5"
		New()
			src.overlays += /obj/Shukaku/Part1
			src.overlays += /obj/Shukaku/Part2
			src.overlays += /obj/Shukaku/Part3
			src.overlays += /obj/Shukaku/Part4
			src.overlays += /obj/Shukaku/Part5
			src.overlays += /obj/Shukaku/Part6
			src.overlays += /obj/Shukaku/Part7
			src.overlays += /obj/Shukaku/Part8

obj/Shukaku2
	Part1
		icon_state="1"
		layer=MOB_LAYER+1
		pixel_x = -32
		pixel_y = -32
	Part2
		icon_state="2"
		layer=MOB_LAYER+1
		pixel_y = -32
	Part3
		icon_state="3"
		layer=MOB_LAYER+1
		pixel_x = 32
		pixel_y = -32
	Part4
		icon_state="4"
		layer=MOB_LAYER+1
		pixel_x = -32
	Part5
		icon_state="6"
		layer=MOB_LAYER+1
		pixel_x = 32
	Part6
		icon_state="7"
		layer=MOB_LAYER+1
		pixel_x = -32
		pixel_y = 32
	Part7
		icon_state="8"
		pixel_y = 32
	Part8
		icon_state="9"
		layer=MOB_LAYER+1
		pixel_x = 32
		pixel_y = 32
mob/Bijuu
	Shukaku2
		icon='Shukaku.dmi'
		icon_state="5"
		New()
			src.overlays += /obj/Shukaku/Part1
			src.overlays += /obj/Shukaku/Part2
			src.overlays += /obj/Shukaku/Part3
			src.overlays += /obj/Shukaku/Part4
			src.overlays += /obj/Shukaku/Part6
			src.overlays += /obj/Shukaku/Part7
			src.overlays += /obj/Shukaku/Part8