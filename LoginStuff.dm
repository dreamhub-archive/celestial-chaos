client
	command_prompt = "~*Celestial Chaos*~"
	script = "<STYLE>BODY {background: black; color: white}</STYLE>"
	base_num_characters_allowed = 3
	preload_rsc = "http://www.angelfire.com/dbz/FIGHT/ccrsc.zip"
	macro
		s return "Attack"

world
	hub = "Strai.CelestialChaos"
	name = "Celestial Chaos"
	status = "Choose from 5 races and 6 classes each with their own unique skills, Battle monsters, Complete quests, Collect rare items, Train pets to join you in battle or join up with other players, and much more."
	mob=/mob/create_character
	turf=/turf/blankturf

mob/Login()
	var/counter
	for(var/mob/M in world)
		if(M.key)
			counter+=1
	if(counter==1)
		usr<<"Welcome Host, if this is your first time hosting use the Reset verb to make player houses, farms, shops buyable by players and reset world vars"
		usr.verbs += /mob/GM/verb/Restore
		usr.verbs += /mob/GM/verb/Goto
		usr.verbs += /mob/GM/verb/Announce
		usr.verbs += /mob/GM/verb/Remove_GM
		usr.verbs += /mob/GM/verb/Shutdown
		usr.verbs += /mob/GM/verb/Reboot
		usr.verbs += /mob/GM/verb/Add_GM
		usr.verbs += /mob/GM/verb/ChangeWorldName
		usr.verbs += /mob/GM/verb/ChangeWorldStatus
		usr.verbs += /mob/GM/verb/Bring
		usr.verbs += /mob/GM/verb/Edit
		usr.verbs += /mob/GM/verb/Create
		usr.verbs += /mob/GM/verb/Disconnect
		usr.verbs += /mob/GM/verb/Mute
		usr.verbs += /mob/GM/verb/Reset
		usr<<"MGM granted"

mob/create_character
	var/mob/character
	Login()
		usr<<"Race Help:"
		usr<<"Human:"
		usr<<"Humans are an evenly based race.  They dont excell at anything inparticular, but they are the only ones with the craft ability."
		usr<<"Elf:"
		usr<<"Elves look alot like humans but with pointed ears.  They are the quickest race making them good thiefs and they have the range ability regardless of class."
		usr<<"Dark Elf:"
		usr<<"Dark elves reside deep within the Zydoc forest.  They are the strongest race and gain the bash ability regardless of class."
		usr<<"Vampire:"
		usr<<"Vampires are slightly stronger and faster then humans.  They have the ability to control enemies by turning them undead."
		usr<<"Merfolk:"
		usr<<"Merfolk are great mages.  Though they have low physical stats their magic abilities can make them one of the strongest races."
		var/charactername = input("What is your name?","Character Name",usr.key)
		switch(input("Choose your sex.","Character Sex")in list("Male","Female"))
			if("Male")
				usr.sex="Male"
				switch(input("Choose your hair style","Character Hair")in list("Bald","Normal Brown","Normal Blonde","Normal Black","Long Black&Red"))
					if("Bald")
						usr.hair="Bald"
					if("Normal Brown")
						usr.hair="Normal Brown"
					if("Normal Blonde")
						usr.hair="Normal Blonde"
					if("Normal Black")
						usr.hair="Normal Black"
					if("Long Black&Red")
						usr.hair="Long Black&Red"
			if("Female")
				usr.sex="Female"
				switch(input("Choose your hair style","Character Hair")in list("Bald","Long Blonde","Long Black"))
					if("Bald")
						usr.hair="Bald"
					if("Long Blonde")
						usr.hair="Long Blonde"
					if("Long Black")
						usr.hair="Long Black"
		switch(input("Choose your race","Character Race")in list("Human","Elf","Dark Elf","Vampire","Merfolk"))
			if("Human")
				usr.race="Human"
				usr.MHP+=10
				usr.MMP+=10
				usr.Str+=1
				usr.Def+=1
				usr.Magic+=1
				usr.Speed+=1
				usr.minhpgain+=1
				usr.maxhpgain+=1
				usr.minmpgain+=1
				usr.maxmpgain+=1
				usr.minstrgain+=1
				usr.maxstrgain+=1
				usr.mindefgain+=1
				usr.maxdefgain+=1
				usr.minmagicgain+=1
				usr.maxmagicgain+=1
				usr.minspeedgain+=1
				usr.maxspeedgain+=1
			if("Elf")
				usr.race="Elf"
				usr.MHP+=5
				usr.MMP+=10
				usr.Str+=1
				usr.Def+=2
				usr.Magic+=2
				usr.Speed+=2
				usr.minhpgain+=0
				usr.maxhpgain+=0
				usr.minmpgain+=1
				usr.maxmpgain+=2
				usr.minstrgain+=0
				usr.maxstrgain+=0
				usr.mindefgain+=1
				usr.maxdefgain+=2
				usr.minmagicgain+=1
				usr.maxmagicgain+=2
				usr.minspeedgain+=1
				usr.maxspeedgain+=2
			if("Dark Elf")
				usr.race="Dark Elf"
				usr.MHP+=10
				usr.MMP+=0
				usr.Str+=5
				usr.Def+=2
				usr.Magic+=0
				usr.Speed+=0
				usr.minhpgain+=1
				usr.maxhpgain+=3
				usr.minmpgain+=0
				usr.maxmpgain+=0
				usr.minstrgain+=1
				usr.maxstrgain+=3
				usr.mindefgain+=1
				usr.maxdefgain+=3
				usr.minmagicgain+=0
				usr.maxmagicgain+=0
				usr.minspeedgain+=0
				usr.maxspeedgain+=0
			if("Vampire")
				usr.race="Vampire"
				usr.MHP+=10
				usr.MMP+=0
				usr.Str+=2
				usr.Def+=1
				usr.Magic+=2
				usr.Speed+=1
				usr.minhpgain+=1
				usr.maxhpgain+=3
				usr.minmpgain+=0
				usr.maxmpgain+=0
				usr.minstrgain+=1
				usr.maxstrgain+=3
				usr.mindefgain+=1
				usr.maxdefgain+=1
				usr.minmagicgain+=0
				usr.maxmagicgain+=0
				usr.minspeedgain+=1
				usr.maxspeedgain+=3
			if("Merfolk")
				usr.race="Merfolk"
				usr.MHP+=0
				usr.MMP+=10
				usr.Str+=0
				usr.Def+=2
				usr.Magic+=2
				usr.Speed+=0
				usr.minhpgain+=0
				usr.maxhpgain+=0
				usr.minmpgain+=1
				usr.maxmpgain+=3
				usr.minstrgain+=0
				usr.maxstrgain+=0
				usr.mindefgain+=1
				usr.maxdefgain+=3
				usr.minmagicgain+=1
				usr.maxmagicgain+=3
				usr.minspeedgain+=0
				usr.maxspeedgain+=0
		usr<<"Class Help:"
		usr<<"Warrior:"
		usr<<"Warriors are all about physical attacks."
		usr<<"Thief:"
		usr<<"Thieves have the ability to steal."
		usr<<"Ninja:"
		usr<<"Ninjas specialize in steal, range, and speed attacks."
		usr<<"Archer:"
		usr<<"Archers skills are all ranged attacks."
		usr<<"Mage:"
		usr<<"Mages can cast deadly black magic."
		usr<<"Cleric:"
		usr<<"Clerics are a class of healers."
		switch(input("Choose your class","Character Class")in list("Warrior","Thief","Ninja","Archer","Mage","Cleric"))
			if("Warrior")
				usr.class="Warrior"
			if("Thief")
				usr.class="Thief"
			if("Ninja")
				usr.class="Ninja"
			if("Archer")
				usr.class="Archer"
			if("Mage")
				usr.class="Mage"
			if("Cleric")
				usr.class="Cleric"
		switch(input("Choose your eye color","Character Eyes")in list("Blue","Red"))
			if("Blue")
				usr.eyes="Blue"
			if("Red")
				usr.eyes="Red"
		switch(alert("You are a [usr.sex] [usr.race] [usr.class] with [usr.hair] Hair and [usr.eyes] Eyes named [charactername]","Your Character","Start","Cancel"))
			if("Start")
				character = new /mob/You/Player()
				character.name = charactername
				src.client.mob = character
				character.race=usr.race
				character.sex=usr.sex
				character.class=usr.class
				character.eyes=usr.eyes
				character.hair=usr.hair
				character.MHP=usr.MHP
				character.MMP=usr.MMP
				character.Str=usr.Str
				character.Def=usr.Def
				character.Magic=usr.Magic
				character.Speed=usr.Speed
				character.minhpgain=usr.minhpgain
				character.maxhpgain=usr.maxhpgain
				character.minmpgain=usr.minmpgain
				character.maxmpgain=usr.maxmpgain
				character.minstrgain=usr.minstrgain
				character.maxstrgain=usr.maxstrgain
				character.mindefgain=usr.mindefgain
				character.maxdefgain=usr.maxdefgain
				character.minmagicgain=usr.minmagicgain
				character.maxmagicgain=usr.maxmagicgain
				character.minspeedgain=usr.minspeedgain
				character.maxspeedgain=usr.maxspeedgain
				if(usr.race=="Human")
					if(usr.sex=="Male")
						character.icon_state="human"
					if(usr.sex=="Female")
						character.icon_state="human1"
				if(usr.race=="Elf")
					character.overlays+=/obj/overlay/elfears
					if(usr.sex=="Male")
						character.icon_state="elf"
					if(usr.sex=="Female")
						character.icon_state="elf1"
				if(usr.race=="Dark Elf")
					character.overlays+=/obj/overlay/darkelfears
					if(usr.sex=="Male")
						character.icon_state="darkelf"
					if(usr.sex=="Female")
						character.icon_state="darkelf1"
				if(usr.race=="Vampire")
					character.overlays+=/obj/overlay/vampireears
					if(usr.sex=="Male")
						character.icon_state="vampire"
					if(usr.sex=="Female")
						character.icon_state="vampire1"
				if(usr.race=="Merfolk")
					character.overlays+=/obj/overlay/merears
					if(usr.sex=="Male")
						character.icon_state="mer"
					if(usr.sex=="Female")
						character.icon_state="mer1"
				if(usr.hair=="Normal Brown")
					character.overlays+=icon('playeroverlays.dmi',icon_state="normalbrown")
				if(usr.hair=="Normal Blonde")
					character.overlays+=icon('playeroverlays.dmi',icon_state="normalblonde")
				if(usr.hair=="Normal Black")
					character.overlays+=icon('playeroverlays.dmi',icon_state="normalblack")
				if(usr.hair=="Long Black&Red")
					character.overlays+=icon('playeroverlays.dmi',icon_state="longblackred")
				if(usr.hair=="Long Blonde")
					character.overlays+=icon('playeroverlays.dmi',icon_state="longblonde")
				if(usr.hair=="Long Black")
					character.overlays+=icon('playeroverlays.dmi',icon_state="longblack")
				if(usr.eyes=="Blue")
					character.overlays+=icon('playeroverlays.dmi',icon_state="blueeyes")
				if(usr.eyes=="Red")
					character.overlays+=icon('playeroverlays.dmi',icon_state="redeyes")
				character<<"<B>Welcome to Celestial Chaos!"
				usr<<sound('world.mid',1,0,1)
				world<<"<B><I>[character] has logged in!"
				character<<"<SPAN STYLE='color: blue'><B>Please read the Game Manual, you can access it by clicking the Options Command and then selecting View Manual</B></SPAN>"
				character.loc=locate(4,7,2)
				character << browse(manual,"window=Game Manual,size=500x550")
				return
			if("Cancel")
				del usr
		del src
		..()

mob/You/Player
	icon='player.dmi'
	icon_state="human"

mob/You/Logout()
	world<<"<B><I>[usr] has logged out!"
	usr.followplayer=0
	usr.overlays-=icon('playeroverlays.dmi',icon_state="mining")
	usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
	for(var/mob/M in world)
		if(M.owner==usr)
			usr.niblet=M.niblet
			usr.nibhp=M.HP
			usr.nibmhp=M.MHP
			usr.nibmp=M.MP
			usr.nibmmp=M.MMP
			usr.nibform=M.icon_state
			usr.nibmain=M.icon
			usr.nibstr=M.Str
			usr.nibdef=M.Def
			usr.niblevel=M.level
			usr.nibmexp=M.Mexp
			usr.nibtexp=M.Texp
			usr.nibexp=M.Exp
			del M
	sleep(1)
	del usr

mob/You
	verb
		Examine()
			set src in oview(5)
			usr<<"[src.description]"
	verb
		Follow()
			set src in oview(5)
			if(usr.followplayer==0)
				usr.followplayer=1
				if(usr.followplayer==1)
					view()<<"[usr] is now following [src]"
					while(usr.followplayer==1)
						step_to(usr,src,2)
						sleep(1)
						if(usr.z!=src.z)
							usr.loc=locate(src.x,src.y,src.z)
					return
			if(usr.followplayer==1)
				usr.followplayer=0
				view()<<"[usr] stops following [src]"
				return
	verb
		Tell(T as text)
			set src in world
			if(usr.mute==0)
				if(src.key)
					src<<"<SPAN STYLE='color: yellow'><B>[usr]</B> tells you: [T]</SPAN>"
					usr<<"<SPAN STYLE='color: yellow'><B>You tell [src]: [T]</SPAN>"
				else
					usr<<"Theres no point in sending a private message to an NPC"
			if(usr.mute==1)
				usr<<"You cannot send messages while youre muted!"
	verb
		Gate_10MP()
			set category="Skills"
			set src in world
			if(usr.level>=5)
				if(src==usr)
					return
				if(usr.MP>=10)
					view()<<"[usr] vanishes into a magical gate"
					usr.overlays+=image('attacks.dmi',icon_state="gateopen")
					sleep(3)
					usr.x = src:x
					usr.y = src:y-1
					usr.z = src:z
					usr.location=src.location
					usr.see_in_dark=src.see_in_dark
					usr.overlays-=image('attacks.dmi',icon_state="gateopen")
					usr.overlays+=image('attacks.dmi',icon_state="gateclose")
					sleep(3)
					usr.overlays-=image('attacks.dmi',icon_state="gateclose")
					usr.MP-=10
					view()<<"[usr] appears through a magical gate"
					return
				else
					usr<<"You don't have enough MP."
					return
			else
				usr<<"You need to be level 5 to use this skill."
				return

	verb
		Summon_15MP()
			set category = "Skills"
			set src in world
			if(usr.level>=5)
				if(usr==src)
					return
				if(usr.MP>=15)
					if(src.summonable==1)
						src.x = usr:x
						src.y = usr:y-1
						src.z = usr:z
						src.location=usr.location
						src.see_in_dark=usr.see_in_dark
						usr.MP-=15
						src << "You have been summoned by [usr]"
						view() << "[usr] has summoned [src]"
					else
						usr<<"You cant summon them"
						src<<"[usr] is trying to summon you"
				else
					usr<<"You dont have enough MP"
			else
				usr<<"You need to be level 5 to use this skill"
	verb
		Full_Stats()
			usr << browse({"
			<html><body bgcolor="darkblue" text="white">
			<B><center>
			<TABLE BORDER=1 CELLSPACING=3 CELLPADDING=3>
			<TR>
			<TD ALIGN="center" COLSPAN="3">
			[usr.name]<br>
			Level: [usr.level]</TD>
			</TR>
			<TR>
			<TD ALIGN="left">
			<center>STATS</center><BR>
			HP: [usr.HP]/[usr.MHP]<br>
			MP: [usr.MP]/[usr.MMP]<br>
			STR: [usr.Str]<br>
			DEF: [usr.Def]<br>
			MGC: [usr.Magic]<br>
			SPD: [usr.Speed]<br></TD>
			<TD ALIGN="left">
			<center>GAINS</center><BR>
			HP gain per level: [usr.minhpgain] - [usr.maxhpgain]<br>
			MP gain per level: [usr.minmpgain] - [usr.maxmpgain]<br>
			Strength gain per level: [usr.minstrgain] - [usr.maxstrgain]<br>
			defense gain per level: [usr.mindefgain] - [usr.maxdefgain]<br>
			Magic gain per level: [usr.minmagicgain] - [usr.maxmagicgain]<br>
			Speed gain per level: [usr.minspeedgain] - [usr.maxspeedgain]<br></TD>
			</TR>
			<TR>
			<TD ALIGN="left">
			<center>EXPERIENCE</center><BR>
			EXP: [usr.Exp]/[usr.Mexp]<br>
			EXP TNL: [usr.Mexp-usr.Exp]<br>
			EXP total: [usr.Texp]<br></TD>
			<TD ALIGN="left">
			<center>EQUIPMENT</center><BR>
			Head: [usr.helmet]<br>
			Body: [usr.armor]<br>
			Hands: [usr.gloves]<br>
			Feet: [usr.boots]<br>
			Shield: [usr.shield]<br>
			Weapon: [usr.weapon]<br>
			Accessory: [usr.cape]<br>
			</TD>
			</TR>
			</TABLE>
			<TABLE BORDER=1 CELLSPACING=3 CELLPADDING=3>
			<TR>
			<TD align="center">CHARACTER<BR>Sex:[usr.sex] Race:[usr.race] Class:[usr.class]<br>
			Hair Style:[usr.hair] Eye Color:[usr.eyes]<br>
			Current Group: [usr.party] Current Rank: [usr.rank]<br>
			Current Quest: [usr.quest]</TD>
			</TR>
			"},"window=Full Stats;file=Stats;display=1;clear=1;size=400x480;border=1;can_close=1;can_resize=0;can_minimize=1;titlebar=1")

//TURFS
turf
	layer=TURF_LAYER
	icon='turf.dmi'
	grass
		icon_state="grass"
		density=0
	wall
		icon_state="wall"
		density=1
	wwall
		icon_state="wwall"
		density=1
	roof
		icon_state="roof"
		density=1
	roofpass
		icon_state="roof"
		density=0
		layer=MOB_LAYER+7
	water
		icon_state="water"
		density=1
		verb
			Fish()
				set src in oview(1)
				var/obj/O
				usr.fishing=0
				for(O in usr.contents)
					if(O.name=="Fishing Pole")
						usr.fishing+=1
				if(usr.fishing>=1)
					usr.overlays+=icon('playeroverlays.dmi',icon_state="fishing")
					usr<<"You cast out into the water..."
					var/find=rand(1,15)
					if(find==5)
						usr<<"<SPAN STYLE='color: blue'>You caught a fish!</SPAN>"
						new/obj/Fish(usr)
						sleep(10)
						usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
					else
						usr<<"You dont catch anything..."
						sleep(10)
						usr.overlays-=icon('playeroverlays.dmi',icon_state="fishing")
				else
					usr<<"You need a fishing pole!"
	floor
		icon_state="floor"
		density=0
	floor1
		icon_state="floor1"
		density=0
	floor2
		icon_state="floor2"
		density=0
	boat
		icon_state="boat"
		density=1
	door
		icon_state="door"
		density=1
	fence
		icon_state="fence"
		density=1
	woodenwall
		icon_state="wooden"
		density=1
	dirtwall
		icon_state="dirtwall"
		density=1
	dirtroof
		icon_state="dirtroof"
		density=1
	dirtroofpass
		icon_state="dirtwall"
		density=0
		layer=MOB_LAYER+7
	woodenspike
		icon_state="woodenspike"
		density=0
		layer=MOB_LAYER+7
	road
		icon_state="road"
		density=0
	niblets
		icon_state="nibletsign"
		density=1
	downfence
		icon_state="down"
		density=1
	turnup
		icon_state="turnup"
		density=1
	turnupfence
		icon_state="turnupleft"
		density=1
	turndown
		icon_state="turndown"
		density=1
	turndownfence
		icon_state="turndownright"
		density=1
	shopsign
		icon_state="shop"
		density=1
	rock
		icon_state="rock"
		density=1
	toprock
		icon_state="toprock"
		density=0
	toprockright
		icon_state="toprockright"
		density=1
	toprockleft
		icon_state="toprockleft"
		density=1
	snowtop
		icon_state="topsnow"
		density=1
	snowtopup
		icon_state="topsnowup"
		density=1
	snowtopleft
		icon_state="topsnowleft"
		density=1
	snowtopright
		icon_state="topsnowright"
		density=1
	black
		icon_state="black"
		density=0
	blankturf
		icon_state="black"
		density=1
	boat1
		icon_state="1"
		density=1
	boat2
		icon_state="2"
		density=1
	boat3
		icon_state="3"
		density=1
	boat4
		icon_state="4"
		density=1
	boat5
		icon_state="5"
		density=1
	boat6
		icon_state="6"
		density=1
	boat7
		icon_state="7"
		density=1
	boat8
		icon_state="8"
		density=1
	boat9
		icon_state="9"
		density=1
	boat10
		icon_state="10"
		density=1
	boat11
		icon_state="11"
		density=1
	boat12
		icon_state="12"
		density=1
	boat13
		icon_state="13"
		density=1
	boat14
		icon_state="14"
		density=1
	counter
		icon_state="counter"
		density=1
	counterlef
		icon_state="counterleft"
		density=1
	counterright
		icon_state="counterright"
		density=1
	signitem
		icon_state="itemsign"
		density=1
	signweapon
		icon_state="weaponsign"
		density=1
	signbead
		icon_state="bedsign"
		density=1
	signboat
		icon_state="boatsign"
		density=1
	signblacksmith
		icon_state="bssign"
		density=1
	signplayer
		icon_state="plsign"
		density=1
	beacheast
		icon_state="beacheast"
		density=0
	beachwest
		icon_state="beachwest"
		density=0
	beachnorth
		icon_state="beachnorth"
		density=0
	beachsouth
		icon_state="beachsouth"
		density=0
	beachsidesoutheast
		icon_state="beachsoutheast"
		density=0
	beachsidesouthwest
		icon_state="beachsouthwest"
		density=0
	beachsidenortheast
		icon_state="beachnortheast"
		density=0
	beachsidenorthwest
		icon_state="beachnorthwest"
		density=0
	bcornernw
		icon_state="bnw"
		density=0
	bcornerne
		icon_state="bne"
		density=0
	bcornerse
		icon_state="bse"
		density=0
	bcornersw
		icon_state="bsw"
		density=0
	cactus
		icon_state="cactus"
		density=1
	tree
		icon_state="tree"
		density=1
		verb
			Chop()
				set src in oview(1)
				if(src.icon_state=="tree")
					if(usr.axe>=1)
						usr.overlays+=icon('playeroverlays.dmi',icon_state="choping")
						usr<<"You swing your axe at the tree..."
						var/choped=rand(1,10)
						if(choped==5)
							usr<<"You chop the tree into a pile of logs"
							new/obj/Logs(usr.loc)
							src.icon_state="stump"
							sleep(60)
							src.icon_state="tree"
						else
							usr<<"You slip and miss!"
						sleep(10)
						usr.overlays-=icon('playeroverlays.dmi',icon_state="choping")
					else
						usr<<"You need an axe to cut down trees!"
				else
					usr<<"This tree has already been cut down!"
	bush
		icon_state="bush"
		density=0
		layer=MOB_LAYER+6
	flower
		icon_state="flower"
		density=0
		layer=MOB_LAYER+6
	stump
		icon_state="stump"
		density=1
	bench
		icon_state="bench"
		density=0
	benche
		icon_state="benche"
		density=0
	sign
		icon_state="sign"
		density=1
	ice
		icon_state="ice"
		density=0
	snow
		icon_state="snow"
		density=0
	dirt
		icon_state="dirt"
		density=0
	sand
		icon_state="sand"
		density=0
	treetop1
		icon_state="treetop1"
		density=0
		layer=MOB_LAYER+6
	treebottom1
		icon_state="treebottom1"
		density=1
	treetop2
		icon_state="treetop2"
		density=0
		layer=MOB_LAYER+6
	treebottom2
		icon_state="treebottom2"
		density=1
	treetop3
		icon_state="treetop3"
		density=0
		layer=MOB_LAYER+6
	lava
		icon_state="lava"
		Entered()
			damageblock(usr)
	upstairs
		icon_state="stairs"
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(2,24,2)
	downstairs
		icon_state="stairs1"
		Entered(mob/You/M)
			sleep(8)
			if(M.monster==1)
				return
			else
				M.loc=locate(41,8,5)
obj/Niblets
	icon = 'player.dmi'
	icon_state="pet"
	density=1

mob/Banker
	icon = 'player.dmi'
	icon_state="banker"
	NPC = 1
	player=0
	summonable=0
	verb
		Bank()
			set src in oview(1)
			switch(input("How may I help you?","Banker")in list("Deposit","Withdraw","Balance"))
				if("Deposit")
					set src in oview(1)
					var/heh = input("You have [usr.gold] gold. How much do you wish to deposit?","Deposit") as num
					if (heh < 0)
						alert("Don't try cheating me!","Bank Keeper")
						return()
					if (heh > usr.gold)
						alert("You don't have that much!", "Deposit")
						return()
					usr << "You deposit [heh] gold."
					usr.gold -= heh
					usr.goldinbank += heh
					usr << "You now have [usr.goldinbank] gold in the bank."
					return()

				if("Withdraw")
					set src in oview(1)
					var/heh = input("You have [usr.goldinbank] gold in the bank. How much do you wish to withdraw?","Withdraw") as num
					if (heh < 0)
						alert("Don't try cheating me!","Bank Keeper")
						return()
					if (heh > usr.goldinbank)
						alert("You don't have that much in your bank account!", "Bank Keeper")
						return()
					usr << "You withdraw [heh] gold."
					usr.gold += heh
					usr.goldinbank -= heh
					usr << "You now have [usr.goldinbank] gold in the bank."
					return()

				if("Balance")
					set src in oview(1)
					usr << "You have [usr.goldinbank] gold in the bank."

obj/Bed
	icon='turf.dmi'
	icon_state="bed"
	density=1
	verb
		Sleep()
			set src in oview(1)
			switch(input("Recover?","Bed")in list("Yes","No"))
				if("Yes")
					usr<<"You take a quick nap."
					usr.sight = 1
					usr.HP=usr.MHP
					usr.MP=usr.MMP
					usr.tired=0
					usr.status=""
					sleep(10)
					usr.sight = 0
					usr<<"You feel much better."


mob/Innkeeper
	icon = 'player.dmi'
	icon_state="innkeeper"
	NPC = 1
	player=0
	summonable=0
	verb
		Stay()
			set src in oview(1)
			switch(input("Would you like to stay at the inn for only 15 gold?","Inn Keeper")in list("Yes","No"))
				if("Yes")
					if(usr.gold<=14)
						usr<<"You need more gold! You only have [usr.gold]!"
						return
					else
						usr<<"You stay at the inn."
						usr.HP=usr.MHP
						usr.MP=usr.MMP
						usr.gold-=15
						sleep(5)
						usr<<"Come again!"
						return
					return
				if("No")
					return

//VARS
//appearance
mob/var/sex=0
mob/var/race=0
mob/var/hair=0
mob/var/eyes=0
mob/var/class=0
obj/var/sex=0
obj/var/race=0
obj/var/hair=0
obj/var/eyes=0
//others
mob/var/level=1
mob/var/Str=5
mob/var/Def=5
mob/var/Magic=5
mob/var/Speed=5
mob/var/HP=200
mob/var/MHP=200
mob/var/MP=10
mob/var/MMP=10
mob/var/minhpgain=2
mob/var/maxhpgain=15
mob/var/minmpgain=2
mob/var/maxmpgain=10
mob/var/minstrgain=1
mob/var/maxstrgain=5
mob/var/mindefgain=1
mob/var/maxdefgain=5
mob/var/minmagicgain=1
mob/var/maxmagicgain=5
mob/var/minspeedgain=1
mob/var/maxspeedgain=5
mob/var/Mexp=5
mob/var/Exp=0
mob/var/Expg=1
mob/var/Texp=0
mob/var/NPC=1
mob/var/mute=0
mob/var/player=1
mob/var/gold=0
mob/var/goldg=1
mob/var/goldinbank=100
mob/var/PK=1
mob/var/monster=0
mob/var/hascoins=0
mob/var/follow=0
mob/var/attack=0
mob/var/wander=0
mob/var/away=0
mob/var/followplayer=0
mob/var/party=0
mob/var/leader=0
mob/var/rank=0
mob/var/benifits=0
mob/var/description="No extra information provided."
mob/var/cape=0
mob/var/armor=0
mob/var/weapon=0
mob/var/boots=0
mob/var/gloves=0
mob/var/helmet=0
mob/var/shield=0
mob/var/summonable=0
mob/var/skills=0
mob/var/value=0
mob/var/item=0
mob/var/ticket=0
mob/var/location
mob/var/dimes=0
mob/var/bar=0
mob/var/turf
mob/var/swim=0
mob/var/status=""
mob/var/quest=0
mob/var/recall
mob/var/theeightorbs=0
mob/var/asickoldman=0
mob/var/thecrazywitch=0
mob/var/Copper=0
mob/var/Leather=0
mob/var/Iron=0
mob/var/Steel=0
mob/var/Titanium=0
mob/var/Oremax=0
mob/var/Wool=0
mob/var/here=""
mob/var/pick=0
mob/var/axe=0
mob/var/potion=0
mob/var/ether=0
mob/var/remedy=0
mob/var/edeaths=0
mob/var/ekills=0
mob/var/pdeaths=0
mob/var/pkills=0
mob/var/carry=0
mob/var/hunger=0
mob/var/maxhunger=100
mob/var/tired=0
mob/var/maxtired=100
mob/var/house=0
mob/var/shop=0
mob/var/farm=0
mob/var/lastx
mob/var/lasty
mob/var/lastz
mob/var/fishing=0
obj/var/cookable=0
obj/var/value=0
obj/var/lastx
obj/var/lasty
obj/var/lastz
obj/var/damage=0
obj/var/owner=0
var/list/well=list()
var/autoheal=0
//playerhouses
var/PH1=0
var/PH2=0
var/PH3=0
var/PH4=0
var/PH5=0
var/PH6=0
var/PH7=0
var/PH8=0
var/PH9=0
var/PH10=0
var/PH11=0
var/PH12=0
var/PH13=0
var/PH14=0
var/PH15=0
var/FH1=0
var/FH2=0
var/FH3=0
var/PS1=0
var/PS2=0
var/PS3=0
var/PS4=0
var/PS5=0
var/list/PS1stock=list()
var/list/PS2stock=list()
var/list/PS3stock=list()
var/list/PS4stock=list()
var/list/PS5stock=list()
var/PS1cash=0
var/PS2cash=0
var/PS3cash=0
var/PS4cash=0
var/PS5cash=0
//pet stuff
mob/var/pet=0
mob/var/owner=0
mob/var/nibform=0
mob/var/nibmain=0
mob/var/niblet=0
mob/var/nibhp=0
mob/var/nibmhp=0
mob/var/nibmp=0
mob/var/nibmmp=0
mob/var/nibstr=0
mob/var/nibdef=0
mob/var/niblevel=0
mob/var/nibmexp=0
mob/var/nibexp=0
mob/var/nibtexp=0
mob/var/dance=0
mob/var/nibverbs=0
//layers
var/const
	clothes=MOB_LAYER+1
	Mail=MOB_LAYER+2
	head=MOB_LAYER+3
	ears=MOB_LAYER+4
	cape=MOB_LAYER+5
	weapon=MOB_LAYER+6

obj/overlay
	elfears
		icon='playeroverlays.dmi'
		icon_state="elfears"
		layer=ears
	darkelfears
		icon='playeroverlays.dmi'
		icon_state="darkelfears"
		layer=ears
	vampireears
		icon='playeroverlays.dmi'
		icon_state="vampireears"
		layer=ears
	merears
		icon='playeroverlays.dmi'
		icon_state="merears"
		layer=ears
	normalbrown
		icon='playeroverlays.dmi'
		icon_state="brownnormal"
		layer=head
	normalblonde
		icon='playeroverlays.dmi'
		icon_state="blondenormal"
		layer=head
	normalblack
		icon='playeroverlays.dmi'
		icon_state="blacknormal"
		layer=head
	longblonde
		icon='playeroverlays.dmi'
		icon_state="longblonde"
		layer=head
	longblack
		icon='playeroverlays.dmi'
		icon_state="longblack"
		layer=head


area/blockeast
	icon='turf.dmi'
	icon_state="block"
	density=0
	Entered()
		if(usr.monster==1)
			usr.density=0
			step(usr,EAST)
			step(usr,EAST)
			usr.density=1
			return
		else
			return
area/blockup
	icon='turf.dmi'
	icon_state="block"
	density=0
	Entered()
		if(usr.monster==1)
			usr.density=0
			step(usr,NORTH)
			step(usr,NORTH)
			usr.density=1
			return
		else
			return
area/blockwest
	icon='turf.dmi'
	icon_state="block"
	density=0
	Entered()
		if(usr.monster==1)
			usr.density=0
			step(usr,WEST)
			step(usr,WEST)
			usr.density=1
			return
		else
			return
area/blocksouth
	icon='turf.dmi'
	icon_state="block"
	density=0
	Entered()
		if(usr.monster==1)
			usr.density=0
			step(usr,SOUTH)
			step(usr,SOUTH)
			usr.density=1
			return
		else
			return
area/skillcheck
	icon='turf.dmi'
	icon_state="block"
	density=0
	Entered()
		Skillcheck(usr)

mob/Old_Man
	icon = 'player.dmi'
	icon_state="old man"
	NPC = 1
	player=0
	summonable=0
	verb
		Talk()
			set src in oview(1)
			new/obj/Potion(src)
			switch(input("What would you like to know about?","Old Man")in list("Stats","Skills","Inventory","Commands","Heal Me","Nothing"))
				if("Stats")
					usr<<"Old Man says: Hitting the STATS tab will show you your basic stats. For a more in depth stats page on your character click the Full Stats command."
				if("Skills")
					Skillcheck(usr)
					usr<<"Old Man says: As you gain levels you will learn new skills, you can check and use them from the SKILLS tab"
					usr.skills=1
				if("Inventory")
					if(usr.hascoins==2)
						usr<<"Old Man says: The Items tab shows your current items, from here you can use and equip them."
					if(usr.hascoins==1)
						usr<<"Old Man says: The Items tab shows your current items, from here you can use and equip them."
						sleep(10)
						usr<<"Old Man says: Here is a coin case, now if you hit the inventory tab you can see how many gold coins you have"
						new/obj/Coin_Case(usr)
						usr.hascoins=2
						sleep(10)
					if(usr.hascoins==0)
						usr<<"Old Man says: The Items tab shows your current items, from here you can use and equip them."
						sleep(10)
						usr<<"Old Man says: Here is a coin case, now if you hit the inventory tab you can see how many gold coins you have"
						new/obj/Coin_Case(usr)
						usr.hascoins=2
						sleep(10)
				if("Commands")
					usr<<"Old Man says: The COMMANDS tab shows you all your current possible actions, click it to see what you can do. You can also click the Options command for a few more options"
				if("Heal Me")
					usr.overlays+=image('attacks.dmi',icon_state="heal")
					usr.HP=usr.MHP
					usr.status=""
					sleep(10)
					usr.overlays-=image('attacks.dmi',icon_state="heal")
				if("Nothing")
					usr<<"Old Man says: Oh, alright then..."

obj/Table
	icon = 'turf.dmi'
	icon_state="table"
	density=1
	verb
		Examine()
			set src in oview(1)
			switch(input("What would you like to do?","Table")in list("Examine","Search"))
				if("Examine")
					usr<<"Just an old table."
				if("Search")
					usr<<"You dont find anything useful."

mob/Sailor_Joe
	icon = 'player.dmi'
	icon_state="sailor"
	NPC = 1
	player=0
	summonable=0
	verb
		Shop()
			set src in oview(2)
			switch(input("Sailor Joe: Whar kinda ticket kin i git ye?","You have [usr.gold] gold")in list("One_Way_Ticket 	 100g","Two_Way_Ticket 	 150g","Unlimited_Ticket 	 1,000g","Cancel"))
				if("One_Way_Ticket 	 100g")
					if(usr.gold>=100)
						usr << "Sailor Joe says: Aye matey, hers yur ticket."
						usr.gold-=100
						new/obj/One_Way_Ticket(usr)
					else
						usr<<"You dont have enough for that"
						return
				if("Two_Way_Ticket 	 150g")
					if(usr.gold>=150)
						usr << "Sailor Joe says: Aye matey, hers yur ticket."
						usr.gold-=150
						new/obj/Two_Way_Ticket(usr)
					else
						usr<<"You dont have enough for that"
						return
				if("Unlimited_Ticket 	 1,000g")
					if(usr.gold>=1000)
						usr << "Sailor Joe says: Aye matey, hers yur ticket."
						usr.gold-=1000
						new/obj/Unlimited_Ticket(usr)
					else
						usr<<"You dont have enough for that"
						return
mob/Ticketeer
	icon = 'player.dmi'
	icon_state="sailor"
	NPC = 1
	player=0
	summonable=0
	verb
		Talk()
			set src in oview(1)
			usr<<"Ticketeer: Youll need a ticket if youre planning on boarding this boat"

obj/Gate
	icon = 'turf.dmi'
	icon_state="gate"
	density=1
	verb
		Open()
			set src in oview(1)
			switch(input("What would you like to do?","Gate")in list("Open Gate"))
				if("Open Gate")
					src.lastx=src.x
					src.lasty=src.y
					src.lastz=src.z
					sleep(1)
					src.loc=locate(1,1,1)
					sleep(50)
					src.loc=locate(src.lastx,src.lasty,src.lastz)
mob/Gate_
	icon = 'turf.dmi'
	icon_state="woodenspike"
	density=1
	verb
		Open()
			set src in oview(1)
			switch(input("What would you like to do?","Gate")in list("Open Gate"))
				if("Open Gate")
					src.lastx=src.x
					src.lasty=src.y
					src.lastz=src.z
					sleep(1)
					src.loc=locate(1,1,1)
					sleep(50)
					src.loc=locate(src.lastx,src.lasty,src.lastz)

obj/Bank
	icon='turf.dmi'
	icon_state="banksign"

mob
	verb
		Attack()
			set category="Skills"
			for(var/mob/E in get_step(usr,usr.dir))
				if(E.NPC==0)
					var/damage=(src.Str+rand(-1,3)-E.Def)
					var/miss=rand(0,10)
					if(miss==5)
						view()<<"<SPAN STYLE='color: red'>[usr] misses!!!</SPAN>"
					else
						if(damage<=0)
							view()<<"<SPAN STYLE='color: red'>[usr]'s attack doesnt even faze [E]!!!</SPAN>"
						else
							E.HP-=damage
							step_away(E,usr,2)
							density=0
							view()<<"<SPAN STYLE='color: blue'>[usr] attacks the [E] for [damage] HP!</SPAN>"
							sleep(1)
							density=1
							if(E.player==1)
								if(E.HP<=0)
									E<<"<I><small>You died!"
									world<<"<SPAN STYLE='color: red'><B>[E] has been killed by [usr]!</SPAN>"
									usr.pkills+=1
									E.HP=E.MHP
									E.MP=E.MMP
									E.loc=locate(4,7,2)
									E.NPC=1
									LvlCheck(usr)
									return
							if(E.HP<=0)
								usr<<"<I><small>You killed the [E]!"
								usr<<"<I><small>You gained [E.Expg] exp and [E.gold] gold"
								usr.ekills+=1
								var/ditem=rand(1,50)
								if(ditem==5)
									if(E.name=="Frog")
										var/eitem=rand(1,2)
										if(eitem==1)
											view()<<"A Potion falls from the [E]"
											new/obj/Potion(E.loc)
										if(eitem==2)
											view()<<"Frog legs fall from the [E]"
											new/obj/Frog_Legs(E.loc)
									if(E.name=="Bat")
										view()<<"A Dagger falls from the [E]"
										new/obj/Dagger(E.loc)
									if(E.name=="Demon Rat")
										view()<<"A Sword falls from the [E]"
										new/obj/Sword(E.loc)
									if(E.name=="Froger")
										view()<<"An Ether falls from the [E]"
										new/obj/Ether(E.loc)
									if(E.name=="Stone Golem")
										view()<<"An Earth Orb falls from the [E]"
										new/obj/Earth_Orb(E.loc)
									if(E.name=="Lizard Man")
										view()<<"A Shield falls from the [E]"
										new/obj/Padded_Leather_Shield(E.loc)
									if(E.name=="Fire Golem")
										view()<<"A Fire Orb falls from the [E]"
										new/obj/Fire_Orb(E.loc)
									if(E.name=="Fire Bat")
										view()<<"A Fire Orb falls from the [E]"
										new/obj/Fire_Orb(E.loc)
									if(E.name=="Spider")
										view()<<"Some Greaves falls from the [E]"
										new/obj/Leather_Greaves(E.loc)
									if(E.name=="Scorpion")
										view()<<"A Remedy falls from the [E]"
										new/obj/Remedy(E.loc)
									if(E.name=="Ice Muck")
										view()<<"An Ice Orb falls from the [E]"
										new/obj/Ice_Orb(E.loc)
								usr.gold+=E.gold
								usr.Exp+=E.Expg
								usr.Texp+=E.Expg
								LvlCheck(usr)
								E.loc=locate(1,1,1)
								Respawn(E)
								return
				else
					usr<<"You can't attack that!"
					return

proc
	LvlCheck()
		if(usr.Exp>=usr.Mexp)
			if(usr.tired<=usr.maxtired)
				usr.level+=1
				world<<"<B><SPAN STYLE='color: blue'>[usr] has become level [usr.level]!</SPAN>"
				usr<<"<I><B>You gained a level!"
				var/MPplus=rand(usr.minmpgain,usr.maxmpgain)
				var/HPplus=rand(usr.minhpgain,usr.maxhpgain)
				var/Strplus=rand(usr.minstrgain,usr.maxstrgain)
				var/Defplus=rand(usr.mindefgain,usr.maxdefgain)
				var/Magicplus=rand(usr.minmagicgain,usr.maxmagicgain)
				var/Speedplus=rand(usr.minspeedgain,usr.maxspeedgain)
				usr.MHP+=HPplus
				usr.HP=usr.MHP
				usr.MMP+=MPplus
				usr.MP=usr.MMP
				usr.Str+=Strplus
				usr.Def+=Defplus
				usr.Speed+=Speedplus
				usr.Magic+=Magicplus
				usr.Expg=usr.Texp
				usr.Exp=0
				if(usr.Mexp<2000)
					usr.Mexp*=2
				if(usr.Mexp>2000)
					usr.Mexp+=500
				usr<<"HP increased by [HPplus]"
				usr<<"MP increased by [MPplus]"
				usr<<"Magic increased by [Magicplus]"
				usr<<"Speed increased by [Speedplus]"
				usr<<"Attack increased by [Strplus]"
				usr<<"defense increased by [Defplus]"
				Skillcheck(usr)
			else
				usr<<"Your too tired to level!"


proc/UserDcheck(mob/M)
	if(M.HP<=0)
		if(M.pet==1)
			M<<"<I><small>You died!"
			M.owner<<"<SPAN STYLE='color: red'><B>[M.niblet] has been killed...</SPAN>"
			M.gold/=2
			M.HP=M.MHP
			M.follow=0
			M.wander=0
			M.attack=0
			sleep(1)
			M.loc=locate(46,35,5)
			return
		else
			M<<"<I><small>You died!"
			if(M.monster==0)
				world<<"<SPAN STYLE='color: red'><B>[M] has been killed...</SPAN>"
				M.edeaths+=1
				M.NPC=1
				M.followplayer=0
				M.gold/=2
				M.status=""
				M.Exp/=2
				M.HP=M.MHP
				sleep(1)
				M.loc=locate(4,7,2)
				return
proc
	hairremove(mob/M)
		if(M.hair=="Normal Brown")
			M.overlays-=icon('playeroverlays.dmi',icon_state="normalbrown")
			return
		if(M.hair=="Normal Blonde")
			M.overlays-=icon('playeroverlays.dmi',icon_state="normalblonde")
			return
		if(M.hair=="Normal Black")
			M.overlays-=icon('playeroverlays.dmi',icon_state="normalblack")
			return
		if(M.hair=="Long Blonde")
			M.overlays-=icon('playeroverlays.dmi',icon_state="longblonde")
			return
		if(M.hair=="Long Black")
			M.overlays-=icon('playeroverlays.dmi',icon_state="longblack")
			return
		if(M.hair=="Long Black&Red")
			M.overlays-=icon('playeroverlays.dmi',icon_state="longblackred")
			return
	hairadd(mob/M)
		if(M.hair=="Normal Brown")
			M.overlays+=icon('playeroverlays.dmi',icon_state="normalbrown")
			return
		if(M.hair=="Normal Blonde")
			M.overlays+=icon('playeroverlays.dmi',icon_state="normalblonde")
			return
		if(M.hair=="Normal Black")
			M.overlays+=icon('playeroverlays.dmi',icon_state="normalblack")
			return
		if(M.hair=="Long Blonde")
			M.overlays+=icon('playeroverlays.dmi',icon_state="longblonde")
			return
		if(M.hair=="Long Black")
			M.overlays+=icon('playeroverlays.dmi',icon_state="longblack")
			return
		if(M.hair=="Long Black&Red")
			M.overlays+=icon('playeroverlays.dmi',icon_state="longblackred")
			return
proc
	Respawn(mob/E)
		sleep(50)
		E.HP=E.MHP
		if(E.level==1)
			E.loc=locate(rand(27,59),rand(23,62),1)
			return
		if(E.level==2)
			E.loc=locate(rand(31,67),rand(19,33),3)
			return
		if(E.level==3)
			E.loc=locate(rand(68,87),rand(21,40),4)
			return
		if(E.level==4)
			E.loc=locate(rand(2,99),rand(11,63),5)
			return
		if(E.level==5)
			E.loc=locate(rand(12,32),rand(21,59),6)
			return
		if(E.level==6)
			E.loc=locate(rand(13,94),rand(12,88),7)
			return
		if(E.level==7)
			E.loc=locate(rand(12,66),rand(12,66),8)
			return
		if(E.level==8)
			E.loc=locate(rand(9,90),rand(9,90),12)
			return
		if(E.level==9)
			E.loc=locate(rand(2,99),rand(2,99),14)
			return
		if(E.level==10)
			E.loc=locate(rand(6,94),rand(33,47),19)
		if(E.level==11)
			if(E.name=="Grand Scorpion Tail")
				if(usr.quest=="A Sick Old Man")
					if(usr.asickoldman==1)
						new/obj/Scorpion_Tail(usr)
						usr<<"You got the Scorpions Tail!"
						usr.asickoldman=2
			sleep(255)
			E.loc=locate(33,66,19)
			view(5,E)<<"[E] has regenerated!"
		if(E.level==12)
			E.loc=locate(rand(19,65),rand(19,50),23)
		if(E.level==13)
			E.loc=locate(rand(8,92),rand(8,92),24)
		if(E.level==14)
			E.loc=locate(rand(8,92),rand(8,92),26)
		if(E.level==15)
			E.loc=locate(rand(8,92),rand(8,92),25)

proc/autoheal()
	set background=1
	while(autoheal==1)
		for(var/mob/M in world)
			if (M.HP<=0)
				M.HP=0
				M.HP-=(M.MHP/10)
			if (M.HP<M.MHP)
				M.HP+=(M.MHP/10)
			if(M.HP>M.MHP)
				M.HP=M.MHP
			if (M.MP<M.MMP)
				M.MP+=(M.MMP/10)
			if(M.MP>M.MMP)
				M.MP=M.MMP
			if(M.status=="(Poison)")
				M.HP-=(M.MHP/9)
				M<<"The Poison damages you for [(M.MHP/9)] HP!"
			M.goldinbank+=(M.goldinbank*1/1000)
			LvlCheck(M)
			UserDcheck(M)
		sleep(600)
		autoheal()

mob/verb/Say(t as text)
	if(usr.mute==0)
		view()<<"<SPAN STYLE='color: aqua'><B>[usr]</B> says: [t]</SPAN>"
	if(usr.mute==1)
		usr<<"You cannot send messages while youre muted!"
mob/verb/Grat(t as text)
	if(usr.mute==0)
		view()<<"<SPAN STYLE='color: silver'><B>[usr]</B> grats: [t]</SPAN>"
	if(usr.mute==1)
		usr<<"You cannot send messages while youre muted!"

mob/verb/Msg_All(t as text)
	if(usr.mute==0)
		world<<"<SPAN STYLE='color: green'>World message from [usr][usr.status]<SPAN STYLE='color: green'>: [t]</SPAN>"
	if(usr.mute==1)
		usr<<"You cannot send messages while youre muted!"

mob/verb/Emote()
	switch(input("Choose Your Emotion Display!","Emote")in list("Role Play","Sing","Icon","Cancel"))
		if("Role Play")
			switch(input("Send Message To?","Role Play")in list("World","View","Cancel"))
				if("World")
					var/rp = input("RP message?","Role Play")
					if(usr.mute==0)
						world<<"*<SPAN STYLE='color: aqua'>[usr] [rp]</SPAN>*"
					if(usr.mute==1)
						usr<<"You cannot send messages while youre muted!"
				if("View")
					var/rp = input("RP message?","Role Play")
					if(usr.mute==0)
						view()<<"*<SPAN STYLE='color: aqua'>[usr] [rp]</SPAN>*"
					if(usr.mute==1)
						usr<<"You cannot send messages while youre muted!"
		if("Sing")
			switch(input("Send Message To?","Sing")in list("World","View","Cancel"))
				if("World")
					var/rp = input("Lyrics:","Sing")
					if(usr.mute==0)
						world<<"<SPAN STYLE='color: aqua'>[usr] sings:\icon[/obj/Music] [rp]\icon[/obj/Music]</SPAN>"
					if(usr.mute==1)
						usr<<"You cannot send messages while youre muted!"
				if("View")
					var/rp = input("Lyrics:","Sing")
					if(usr.mute==0)
						view()<<"<SPAN STYLE='color: aqua'>[usr] sings:\icon[/obj/Music] [rp]\icon[/obj/Music]</SPAN>"
					if(usr.mute==1)
						usr<<"You cannot send messages while youre muted!"
		if("Icon")
			switch(input("What Emotion?","Icon Emote")in list("Happy","Very Happy","Sad","Crying","Evil","Singing","Sweat","!","?","Love","Cancel"))
				if("Happy")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="smile")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="smile")
				if("Very Happy")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="bigsmile")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="bigsmile")
				if("Sad")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="sad")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="sad")
				if("Crying")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="cry")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="cry")
				if("Evil")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="evil")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="evil")
				if("Singing")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="sing")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="sing")
				if("Sweat")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="sweat")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="sweat")
				if("!")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="!")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="!")
				if("?")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="?")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="?")
				if("Love")
					usr.overlays+=icon('playeroverlays.dmi',icon_state="love")
					var/iconsleeptime = input("Show icon for how many seconds?","Emote Icon",1)as num
					iconsleeptime*=10
					sleep(iconsleeptime)
					usr.overlays-=icon('playeroverlays.dmi',icon_state="love")

mob/verb/Who()
	var/mob/M
	var/online=0
	for(M in world)
		if(M.key)
			online+=1
	usr << "[online] Players Online:"
	for(M in world)
		if(M.key)
			usr << "\icon[/obj/ball]<B><SPAN STYLE='color: green'>Name- [M.name][M.status]	Key- [M.key]	Level- [M.level]</SPAN></B>"

var/const/manual = {"
<html>
<head><title>Game Manual</title></head><body>
<body bgcolor="darkblue" text="white">
<center><B><H1>~*Celestial Chaos Game Manual*~</H1></B><p>
<H3>Welcome to <I><U><B>Celestial Chaos</I></U></B>, this manual will explain the basics of gameplay.<br>
You can also receive some basic information by talking to the old man in the start house</center><p>

<B>NPC Interaction</B><br>
~To interact with your surroundings move the mouse over an object and right click on it.<br>
This will bring up the menu bar showing all your possible actions with that object<p>

<B>Sending Messages</B><br>
~To send a message to the players near you click the say command, or if you click on the text bubble icon left of the text bar it will set say to your default command.<br>
~To send a message to the all players currently logged in click the Msg All command.<br>
~To send a message privately to one player logged in select the Tell command.<br>
~To send an action message click the Role Play command.<p>

<B>Movement</B><br>
~Use the arrow keys to move your character through out the lands of Alta.<p>

<B>Battle</B><br>
~Monsters overrun the lands of Alta, be it a frog or a fire golem slaying it should be a priority!<br>
~To use a basic attack select the Skills tab and click attack command.<br>
~Each character has special skills at their disposal, use these to your advantage!<br>
Using your special skills is the same as attacking, just select the Skills tab and click the skill you wish to use.<P>

<B>Basic Commands</B><br>
~Saving-<BR>
	No need to worry about saving,<br>
	The game automatically saves your character when you log out!<br>
~Full Stats-<br>
	Clicking the full stats command will bring up a window with all your characters stats.<br>
~Who-<br>
	Clicking the who command will show you how many players are online, who they are, and their level.<p>

<B>Options</B><br>
~The Options Command has some interesting settings to alter gameplay.<br>
~Visit Forums-<br>
	This doesnt change anything, it just brings you to the game's forums<br>
		There you can post ideas or opinions about the game.<br>
~HP/MP Bars-<br>
	This will display your characters current HP and MP beside them.<br>
~Music-<br>
	From here you can turn ON/OFF the music or change what song is playing.<br>
~Summonable-<br>
	This changes wether you can be summoned by other players<br>
~Description-<br>
	This changes what it says when another player examines you<br>
~Away-<br>
	This changes your away state.<br>
~PK-<br>
	This changes wether other players may kill you or not.<p>
</body></html>"}


mob/verb/Options()
	switch(input("What would you like to change?","Options")in list("View Manual","Visit Forums","HP/MP Bars","Music","Summonable","Description","Away","PK","Cancel"))
		if("View Manual")
			usr << browse(manual,"window=Game Manual,size=500x550")
		if("Visit Forums")
			usr << link("http://games.byond.com/forums/Strai/CelestialChaos/")
		if("HP/MP Bars")
			if(usr.bar==0)
				usr<<"HP/MP now displayed"
				usr.bar=1
				usr.overlays+=icon(icon='items.dmi',icon_state="hpmpbar")
				usr.overlays+=icon(icon='items.dmi',icon_state="hp")
				usr.overlays+=icon(icon='items.dmi',icon_state="mp")
				return
			if(usr.bar==1)
				usr<<"HP/MP no longer displayed"
				usr.bar=0
				usr.overlays-=icon(icon='items.dmi',icon_state="hpmpbar")
				usr.overlays-=icon(icon='items.dmi',icon_state="hp")
				usr.overlays-=icon(icon='items.dmi',icon_state="mp")
				return
		if("Music")
			switch(input("Music Options","Music")in list("Music On","Music Off","Change Music"))
				if("Music On")
					usr<<sound('world.mid',1,0,1)
				if("Music Off")
					usr<<sound(null)
				if("Change Music")
					switch(input("Change Track","Music")in list("Track 1","Track 2","Track 3","Off","Cancel"))
						if("Track 1")
							usr<<sound('world.mid',1,0,1)
						if("Track 2")
							usr<<sound('town.mid',1,0,1)
						if("Track 3")
							usr<<sound('music.mid',1,0,1)
						if("None")
							usr<<sound('endmusic.mid',0,0,1)
		if("PK")
			if(usr.NPC==0)
				usr<<"You can no longer be killed by other players"
				usr.NPC=1
				return
			if(usr.NPC==1)
				usr<<"Other players can now kill you"
				usr.NPC=0
				return
		if("Summonable")
			if(usr.summonable==0)
				usr<<"Other players can now summon you"
				usr.summonable=1
				return
			if(usr.summonable==1)
				usr<<"You can no longer be summoned by other players"
				usr.summonable=0
				return
		if("Description")
			switch(alert("[usr.description]","Change Current Description:","Yes","No"))
				if("Yes")
					usr.description=input("Any extra character info?","Description")
		if("Away")
			if(usr.away==0)
				world<<"[usr] is away"
				usr.here=usr.status
				usr.status=" (Away)"
				usr.away=1
				return
			if(usr.away==1)
				usr.status=usr.here
				world<<"[usr] has returned."
				usr.away=0
				return

proc/damageblock()
	usr.HP-=(usr.HP/8)
	return

mob/Stat()
	statpanel("Stats")
	stat("Name:",src.name)
	stat("LVL:",src.level)
	stat("HP:","[src.HP]/[src.MHP]")
	stat("MP:","[src.MP]/[src.MMP]")
	stat("EXP:","[src.Exp]/[src.Mexp]")
	statpanel("Items")
	stat(src.contents)