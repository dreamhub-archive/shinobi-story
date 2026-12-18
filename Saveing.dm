mob/var/Savable=1
mob
	proc
		Save() // This is the proc that saves the player
			if(usr)

				if(usr.loc==null)
					return
				else
					var/savefile/F=new("Save/[src.ckey]")
					F["x"]<<src.x
					F["y"]<<src.y
					F["z"]<<src.z
					Write(F)

		AutoSave()
			Save()
			spawn(1)
			AutoSave()

		Load()
			if(usr)
				if(fexists("Save/[src.ckey]"))
					var/savefile/F=new("Save/[src.ckey]")
					Read(F)
					F["x"]>>src.x
					F["y"]>>src.y
					F["z"]>>src.z
					src.loc = locate(x,y,z)

				else
					alert("You do not have any characters on this server.")
					usr.Start()