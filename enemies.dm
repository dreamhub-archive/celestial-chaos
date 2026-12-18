//REGULAR
mob
	Frog
		icon = 'monsters.dmi'
		icon_state="frog"
		gold = 5
		HP = 10
		MHP = 10
		Def=0
		player = 0
		Str = 15
		Expg = 2
		level = 1
		monster = 1
		PK = 1
		NPC = 0
		summonable = 0
		New()
			. = ..()
			new/obj/Potion(src)
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					step_rand(src)
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Bat
		icon = 'monsters.dmi'
		icon_state="bat"
		gold = 10
		HP = 50
		MHP = 50
		Def=0
		player = 0
		Str = 50
		Expg = 10
		level = 2
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Demon_Rat
		icon = 'monsters.dmi'
		icon_state="demon rat"
		gold = 25
		HP = 100
		MHP = 100
		player = 0
		Str = 100
		Expg = 25
		level = 3
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Lizard_Man
		icon = 'monsters.dmi'
		icon_state="lizardman"
		gold = 50
		HP = 200
		MHP = 200
		player = 0
		Def=10
		Str = 150
		Expg = 50
		level = 5
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Stone_Golem
		icon = 'monsters.dmi'
		icon_state="stonegolem"
		gold = 75
		HP = 500
		MHP = 500
		player = 0
		Str = 200
		Def=20
		Expg = 75
		level = 6
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Fire_Bat
		icon = 'monsters.dmi'
		icon_state="firebat"
		gold = 80
		HP = 600
		MHP = 600
		player = 0
		Str = 300
		Def=35
		Expg = 80
		level = 7
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					var/obj/S=new/obj/enemyfireball
					S.loc=(usr.loc)
					walk(S,usr.dir,2)
					sleep(20)
					del S
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Fire_Golem
		icon = 'monsters.dmi'
		icon_state="firegolem"
		gold = 85
		HP = 1000
		MHP = 1000
		player = 0
		Str = 400
		Def=30
		Expg = 85
		level = 7
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					var/obj/S=new/obj/enemyfireball
					S.loc=(usr.loc)
					walk(S,usr.dir,2)
					sleep(20)
					del S
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)

	Spider
		icon = 'monsters.dmi'
		icon_state="spider"
		gold = 70
		HP = 500
		MHP = 500
		player = 0
		Str = 200
		Def=15
		Expg = 70
		level = 8
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					step_rand(src)
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s bite doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] bites [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Ice_Muck
		icon = 'monsters.dmi'
		icon_state="icemuck"
		gold = 100
		HP = 1000
		MHP = 1000
		player = 0
		Str = 400
		Def=40
		Expg = 100
		level = 9
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s bash doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] bashes [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Scorpion
		icon = 'monsters.dmi'
		icon_state="scorpion"
		gold = 125
		HP = 1500
		MHP = 1500
		player = 0
		Str = 600
		Def=50
		Expg = 125
		level = 10
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					step_rand(src)
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s sting doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] stings [E] for [damage] damage!</SPAN>"
					var/poisoning=rand(0,3)
					if(poisoning==3)
						view()<<"<SPAN STYLE='color: red'>[src]'s sting has poisoned [E]!</SPAN>"
						E.status="(Poison)"
					UserDcheck(E)
	Skeleton
		icon = 'monsters.dmi'
		icon_state="skeleton"
		gold = 150
		HP = 1500
		MHP = 1500
		player = 0
		Str = 700
		Def=75
		Expg = 150
		level = 12
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s bash doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] bashes [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Floating_Eye
		icon = 'monsters.dmi'
		icon_state="eye"
		gold = 200
		HP = 2000
		MHP = 2000
		player = 0
		Str = 800
		Def=80
		Expg = 200
		level = 13
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					step_rand(src)
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s thwap doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] thwaps [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Ghoul
		icon = 'monsters.dmi'
		icon_state="ghoul"
		gold = 250
		HP = 2500
		MHP = 2500
		player = 0
		Str = 900
		Def=85
		Expg = 250
		level = 14
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s bite doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] bites [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	ArchAngel
		icon = 'monsters.dmi'
		icon_state="archangel"
		gold = 300
		HP = 3000
		MHP = 3000
		player = 0
		Str = 1000
		Def=95
		Expg = 300
		level = 15
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s smash doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] smashes [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Samurai
		icon = 'monsters.dmi'
		icon_state="samurai"
		gold = 350
		HP = 3500
		MHP = 3500
		player = 0
		Str = 1100
		Def=100
		Expg = 350
		level = 16
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					step_rand(src)
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s smash doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] smashes [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Froger
		icon = 'monsters.dmi'
		icon_state="frogking"
		gold = 10
		HP = 20
		MHP = 20
		player = 0
		Str = 25
		Expg = 4
		level = 4
		monster = 1
		PK = 1
		NPC = 0
		summonable = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s attack doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] attacks [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
//Boss
mob
	Grand_Scorpion
		icon = 'monsters.dmi'
		icon_state="scorp"
		gold = 250
		HP = 2500
		MHP = 2500
		player = 0
		Str = 650
		Def=65
		Expg = 250
		level = 11
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					src.loc=locate(33,66,19)
					for(P in oview(1))
						src.loc=locate(33,66,19)
						step_towards(src,P)
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s bite doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] bite [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
mob
	Grand_Scorpion_Tail
		icon = 'monsters.dmi'
		icon_state="tail"
		gold = 250
		HP = 1000
		MHP = 1000
		player = 0
		Str = 650
		Def=65
		Expg = 250
		level = 11
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					src.dir=SOUTH
					var/obj/S=new/obj/enemyacid
					S.loc=locate(33,65,19)
					walk(S,usr.dir,2)
					sleep(20)
					del S
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s bite doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] bite [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Right_Claw
		icon = 'monsters.dmi'
		icon_state="rightclaw"
		gold = 250
		HP = 1000
		MHP = 1000
		player = 0
		Str = 650
		Def=65
		Expg = 250
		level = 11
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s pinch doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] pinches [E] for [damage] damage!</SPAN>"
					UserDcheck(E)
	Left_Claw
		icon = 'monsters.dmi'
		icon_state="leftclaw"
		gold = 250
		HP = 1000
		MHP = 1000
		player = 0
		Str = 650
		Def=65
		Expg = 250
		level = 11
		monster = 1
		PK = 1
		NPC = 0
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/You/P)
			while(src)
				if(P in oview(5))
					step_towards(src,P)
					for(P in oview(1))
						break
					for(P in oview(2))
						break
					for(P in oview(3))
						break
					for(P in oview(4))
						break
				else
					sleep(5)
					for(P in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.player == 1)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/E in get_step(usr,usr.dir))
				var/damage = (src.Str+rand(0,3)-E.Def)
				if(damage<=0)
					view()<<"<SPAN STYLE='color: blue'>[src]'s pinch doesnt even faze [E]</SPAN>"
				else
					E.HP -= damage
					view()<<"<SPAN STYLE='color: red'>[src] pinches [E] for [damage] damage!</SPAN>"
					UserDcheck(E)