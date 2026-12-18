mob/var
	profile={"<html>
<head><center><title>Character Profile</title></center></head>
<body>
Text goes here
</body>
"}

mob/verb
	Edit_Profile()
		profile=input(usr,"Edit","Edit Profile",profile) as message

mob/Click()
	if(src.client)
		usr<<browse(src.profile,"window=[src];size=500x350")