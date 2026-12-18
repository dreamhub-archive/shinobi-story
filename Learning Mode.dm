mob/var
	learning=0

mob/verb
	Learning_Mode()
		set category="Combat"
		if(!learning)
			src << "You are now paying attention to those around you to try and learn from them."
			usr.learning=1
			Learning()
		else
			src << "You are no longer paying attention to those around you to try and learn from them."
			usr.learning=0