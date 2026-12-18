obj/Character_Reseter
	icon='player.dmi'
	icon_state="human"
	verb
		Redo(mob/M in world)
			M.overlays=""
			M.icon='player.dmi'
			if(M.race=="Human")
				if(M.sex=="Male")
					M.icon_state="human"
				if(M.sex=="Female")
					M.icon_state="human1"
			if(M.race=="Elf")
				M.overlays+=/obj/overlay/elfears
				if(M.sex=="Male")
					M.icon_state="elf"
				if(M.sex=="Female")
					M.icon_state="elf1"
			if(M.race=="Dark Elf")
				M.overlays+=/obj/overlay/darkelfears
				if(M.sex=="Male")
					M.icon_state="darkelf"
				if(M.sex=="Female")
					M.icon_state="darkelf1"
			if(M.race=="Vampire")
				M.overlays+=/obj/overlay/vampireears
				if(M.sex=="Male")
					M.icon_state="vampire"
				if(M.sex=="Female")
					M.icon_state="vampire1"
			if(M.race=="Merfolk")
				M.overlays+=/obj/overlay/merears
				if(M.sex=="Male")
					M.icon_state="mer"
				if(M.sex=="Female")
					M.icon_state="mer1"
			if(M.hair=="Normal Brown")
				M.overlays+=icon('playeroverlays.dmi',icon_state="normalbrown")
			if(M.hair=="Normal Blonde")
				M.overlays+=icon('playeroverlays.dmi',icon_state="normalblonde")
			if(M.hair=="Normal Black")
				M.overlays+=icon('playeroverlays.dmi',icon_state="normalblack")
			if(M.hair=="Long Black&Red")
				M.overlays+=icon('playeroverlays.dmi',icon_state="longblackred")
			if(M.hair=="Long Blonde")
				M.overlays+=icon('playeroverlays.dmi',icon_state="longblonde")
			if(M.hair=="Long Black")
				M.overlays+=icon('playeroverlays.dmi',icon_state="longblack")
			if(M.eyes=="Blue")
				M.overlays+=icon('playeroverlays.dmi',icon_state="blueeyes")
			if(M.eyes=="Red")
				M.overlays+=icon('playeroverlays.dmi',icon_state="redeyes")
//all
obj/Potion
	icon='items.dmi'
	icon_state="potion"
	value=50
	verb
		Examine()
			usr<<"A potion that restores 25% HP"
	verb
		Use()
			if(usr.HP<usr.MHP)
				usr.HP+=(usr.MHP/4)
				usr<<"You use the [src]"
				usr.potion-=1
				if(usr.HP>usr.MHP)
					usr.HP=usr.MHP
				del(src)
			else
				usr<<"That would be a waste of a [src]"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Hi_Potion
	icon='items.dmi'
	icon_state="potion"
	value=100
	verb
		Examine()
			usr<<"A potion that restores 50% HP"
	verb
		Use()
			if(usr.HP<usr.MHP)
				usr.HP+=(usr.MHP/2)
				usr<<"You use the [src]"
				if(usr.HP>usr.MHP)
					usr.HP=usr.MHP
				del(src)
			else
				usr<<"That would be a waste of a [src]"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"

obj/Remedy
	icon='items.dmi'
	icon_state="remedy"
	value=50
	verb
		Examine()
			usr<<"A potion that restores cures status ailments"
	verb
		Use()
			if(usr.status=="")
				usr<<"That would be a waste of a [src]"
				return
			if(usr.status==" (Away)")
				usr<<"That would be a waste of a [src]"
				return
			else
				usr<<"You have recovered from [usr.status]"
				usr.remedy-=1
				usr.status=""
				del(src)
				return
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"

obj/Ether
	icon='items.dmi'
	icon_state="ether"
	value=50
	verb
		Examine()
			usr<<"A potion that restores 25% MP"
	verb
		Use()
			if(usr.MP<usr.MMP)
				usr.MP+=(usr.MMP/4)
				usr.ether-=1
				usr<<"You use the [src]"
				if(usr.MP>usr.MMP)
					usr.MP=usr.MMP
				del(src)
			else
				usr<<"That would be a waste of a [src]"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Hi_Ether
	icon='items.dmi'
	icon_state="ether"
	value=100
	verb
		Examine()
			usr<<"A potion that restores 50% MP"
	verb
		Use()
			if(usr.MP<usr.MMP)
				usr.MP+=(usr.MMP/2)
				usr<<"You use the [src]"
				if(usr.MP>usr.MMP)
					usr.MP=usr.MMP
				del(src)
			else
				usr<<"That would be a waste of a [src]"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"

obj/Coin_Case
	icon = 'player.dmi'
	icon_state="coins"
	value=0
	verb
		Examine()
			switch(input("What do you want to do?","Coin Case")in list("Examine"))
				if("Examine")
					usr<<"You have [usr.gold] gold on hand"
					usr<<"And"
					usr<<"[usr.goldinbank] gold in the bank"
					return
	verb
		Give(mob/M in oview(1))
			if(M.key)
				var/given = input("Give how much gold to [M]?","You have [usr.gold] gold") as num
				if(given>usr.gold)
					usr<<"You dont have that much gold"
					return
				if(given<0)
					usr<<"You cant give negative amounts of gold"
					return
				else
					usr.gold-=given
					M.gold+=given
					view()<<"[usr] gives [M] [given] gold"
					return
			else
				usr<<"You cant give gold to them!"

obj/Scorpion_Tail
	icon='items.dmi'
	icon_state="scorptail"
	value=0
	verb
		Examine()
			usr<<"The tail of the Grand Scorpion, filled with its blood"
			usr<<"Quest Item"
	verb
		Take()
			set src in oview(0)
			if(usr.asickoldman==1)
				usr.asickoldman=2
				usr<<"You take the [src]"
				Move(usr)
			else
				usr<<"You dont need this now"

obj/Niblet_Flute
	icon='items.dmi'
	icon_state="flute"
	value=1000
	verb
		Use(mob/M in world)
			if(M.owner==usr)
				M.x = usr:x
				M.y = usr:y
				M.z = usr:z
				usr<<"You play the flute to summon your niblet"
				sleep(1)
				return
			else
				usr<<"That isnt your niblet"
				return
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
//WEAPONS
obj/Dagger
	icon='equipment.dmi'
	icon_state="dagger"
	value=50
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="dagger")
						view()<<"[usr] equips their [src]"
						usr.Str+=5
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="dagger")
						view()<<"[usr] unequips their [src]"
						usr.Str-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A small dagger, +5 attack"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Sword
	icon='equipment.dmi'
	icon_state="sword"
	value=100
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="sword")
						view()<<"[usr] equips their [src]"
						usr.Str+=10
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="sword")
						view()<<"[usr] unequips their [src]"
						usr.Str-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A long sword, +10 attack"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Scythe
	icon='equipment.dmi'
	icon_state="scythe"
	value=150
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="scythe")
						view()<<"[usr] equips their [src]"
						usr.Str+=10
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="scythe")
						view()<<"[usr] unequips their [src]"
						usr.Str-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A scythe, +10 attack"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Ice_Blade
	icon='equipment.dmi'
	icon_state="iceblade"
	value=250
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="iceblade")
						view()<<"[usr] equips their [src]"
						usr.Str+=15
						usr.Magic+=1
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="iceblade")
						view()<<"[usr] unequips their [src]"
						usr.Str-=15
						usr.Magic-=1
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"An ice elemental sword, +15 attack,+1 magic"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Dual_Swords
	icon='equipment.dmi'
	icon_state="dualswords"
	value=500
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="dualswords")
						view()<<"[usr] equips their [src]"
						usr.Str+=20
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="dualswords")
						view()<<"[usr] unequips their [src]"
						usr.Str-=20
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"2 long swords, +20 attack"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Dark_Sword
	icon='equipment.dmi'
	icon_state="darksword"
	value=1000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="darksword")
						view()<<"[usr] equips their [src]"
						usr.Str+=20
						usr.maxstrgain+=1
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="darksword")
						view()<<"[usr] unequips their [src]"
						usr.Str-=20
						usr.maxstrgain-=1
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A shadow elemental sword, +20 attack, +1 max str gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Claymore
	icon='equipment.dmi'
	icon_state="claymore"
	value=2000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="claymore")
						view()<<"[usr] equips their [src]"
						usr.Str+=30
						usr.maxstrgain+=1
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="claymore")
						view()<<"[usr] unequips their [src]"
						usr.Str-=30
						usr.maxstrgain-=1
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A huge sword, +30 attack,+1 Max Str Gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Saber
	icon='equipment.dmi'
	icon_state="saber"
	value=4000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="saber")
						view()<<"[usr] equips their [src]"
						usr.Str+=35
						usr.maxstrgain+=1
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="saber")
						view()<<"[usr] unequips their [src]"
						usr.Str-=35
						usr.maxstrgain-=1
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A sword with a razor sharp edge, +35 attack,+1 Max Str Gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Soul_Eater
	icon='equipment.dmi'
	icon_state="souleater"
	value=10000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="souleater")
						view()<<"[usr] equips their [src]"
						usr.Str+=40
						usr.verbs+=/mob/souleater/verb/Slash
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="souleater")
						view()<<"[usr] unequips their [src]"
						usr.Str-=40
						usr.verbs-=/mob/souleater/verb/Slash
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Slashing an enemy with this swords allows you to drain their HP, +40 attack"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Dark_Claymore
	icon='equipment.dmi'
	icon_state="darkclay"
	value=0
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="darkclay")
						view()<<"[usr] equips their [src]"
						usr.Str+=20
						usr.maxstrgain+=1
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="darkclay")
						view()<<"[usr] unequips their [src]"
						usr.Str-=20
						usr.maxstrgain-=1
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A shadow elemental claymore, +30 attack,+1 Max Str Gain"
			usr<<"Specially designed for Scythe"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.weapon==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Celestial_Sword
	icon='equipment.dmi'
	icon_state="celestialsaber"
	value=0
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.weapon==0)
						usr.weapon=src
						usr.overlays+=icon('equip.dmi',icon_state="celestialsaber")
						view()<<"[usr] equips their [src]"
						usr.Str+=200
						usr.maxstrgain+=10
						usr.minstrgain+=10
						return
					else
						usr<<"You already have a weapon equiped."
						return
				if("Unequip")
					if(usr.weapon==src)
						usr.weapon=0
						usr.overlays-=icon('equip.dmi',icon_state="celestialsaber")
						view()<<"[usr] unequips their [src]"
						usr.Str-=200
						usr.maxstrgain-=10
						usr.minstrgain-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"The legendary weapon of celestial chaos, +200 attack,+10 min&max Str Gain"

//SHIELDS
obj/Shield
	icon='equip.dmi'
	icon_state="shield"
	value=100
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="shield")
						view()<<"[usr] equips their [src]"
						usr.Def+=10
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="shield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal shield, +10 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Padded_Shield
	icon='equip.dmi'
	icon_state="shield"
	value=200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="shield")
						view()<<"[usr] equips their [src]"
						usr.Def+=15
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="shield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=15
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Padded shield, +15 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Shield
	icon='equip.dmi'
	icon_state="clothshield"
	value=400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=20
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=20
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth shield, +20 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Padded_Cloth_Shield
	icon='equip.dmi'
	icon_state="clothshield"
	value=800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=25
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=25
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Padded Cloth shield, +25 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Shield
	icon='equip.dmi'
	icon_state="clothshield"
	value=1600
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=30
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=30
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather shield, +30 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Padded_Leather_Shield
	icon='equip.dmi'
	icon_state="clothshield"
	value=3200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=35
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="clothshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=35
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Padded Leather shield, +35 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Shield
	icon='equip.dmi'
	icon_state="fireshield"
	value=6400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="fireshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=40
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="fireshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=40
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron shield, +40 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Reinforced_Iron_Shield
	icon='equip.dmi'
	icon_state="fireshield"
	value=12800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="fireshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=45
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="fireshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=45
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Reinforced Iron shield, +45 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Shield
	icon='equip.dmi'
	icon_state="darkshield"
	value=25000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=50
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=50
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel shield, +50 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Reinforced_Steel_Shield
	icon='equip.dmi'
	icon_state="darkshield"
	value=50000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=55
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=55
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Reinforced Steel shield, +55 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Shield
	icon='equip.dmi'
	icon_state="darkshield"
	value=100000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=60
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=60
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium shield, +60 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Reinforced_Titanium_Shield
	icon='equip.dmi'
	icon_state="darkshield"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.shield==0)
						usr.shield=src
						usr.overlays+=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						return
					else
						usr<<"You already have a shield equiped."
						return
				if("Unequip")
					if(usr.shield==src)
						usr.shield=0
						usr.overlays-=icon('equip.dmi',icon_state="darkshield")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Reinforced Titanium shield, +65 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.shield==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
//Armor
obj/Mail
	icon='equip.dmi'
	icon_state="Mail"
	value=50
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="Mail")
						view()<<"[usr] equips their [src]"
						usr.Def+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="Mail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal Mail, +5 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Armor
	icon='equip.dmi'
	icon_state="Armor"
	value=100
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="Armor")
						view()<<"[usr] equips their [src]"
						usr.Def+=10
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="Armor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal Armor, +10 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Mail
	icon='equip.dmi'
	icon_state="earthMail"
	value=200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="earthMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=15
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="earthMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=15
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth Mail, +15 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Armor
	icon='equip.dmi'
	icon_state="earthArmor"
	value=400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="earthArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=20
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="earthArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=20
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth Armor, +20 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Leather_Mail
	icon='equip.dmi'
	icon_state="earthMail"
	value=800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="earthMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=25
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="earthMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=25
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather Mail, +25 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Armor
	icon='equip.dmi'
	icon_state="earthArmor"
	value=1600
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="earthArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=30
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="earthArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=30
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather Armor, +30 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Mail
	icon='equip.dmi'
	icon_state="fireMail"
	value=3200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="fireMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=35
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="fireMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=35
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron Mail, +35 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Armor
	icon='equip.dmi'
	icon_state="fireArmor"
	value=6400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="fireArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=40
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="fireArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=40
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron Armor, +40 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Mail
	icon='equip.dmi'
	icon_state="steelMail"
	value=12800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="steelMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=45
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="steelMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=45
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel Mail, +45 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Armor
	icon='equip.dmi'
	icon_state="steelArmor"
	value=25000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="steelArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=50
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="steelArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=50
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel Armor, +50 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Mail
	icon='equip.dmi'
	icon_state="titaniumMail"
	value=50000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="titaniumMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=55
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="titaniumMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=55
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium Mail, +55 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Armor
	icon='equip.dmi'
	icon_state="titaniumArmor"
	value=100000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="titaniumArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=60
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="titaniumArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=60
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium Armor, +60 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Fire_Mail
	icon='equip.dmi'
	icon_state="fireMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="fireMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minstrgain+=3
						usr.maxstrgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="fireMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minstrgain-=3
						usr.maxstrgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Fire elemental Mail, +65 defense, +3 min&max Strength gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Fire_Armor
	icon='equip.dmi'
	icon_state="fireArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="fireArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minstrgain+=5
						usr.maxstrgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="fireArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minstrgain-=5
						usr.maxstrgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Fire elemental Armor, +70 defense, +5 min&max Strength gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Earth_Mail
	icon='equip.dmi'
	icon_state="earthMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="earthMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.mindefgain+=3
						usr.maxdefgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="earthMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.mindefgain-=3
						usr.maxdefgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Earth elemental Mail, +65 defense, +3 min&max defense gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Earth_Armor
	icon='equip.dmi'
	icon_state="earthArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="earthArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.mindefgain+=5
						usr.maxdefgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="earthArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.mindefgain-=5
						usr.maxdefgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Earth elemental Armor, +70 defense, +5 min&max defense gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Water_Mail
	icon='equip.dmi'
	icon_state="waterMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="waterMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minmagicgain+=3
						usr.maxmagicgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="waterMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minmagicgain-=3
						usr.maxmagicgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Water elemental Mail, +65 defense, +3 min&max Magic gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Water_Armor
	icon='equip.dmi'
	icon_state="waterArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="waterArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minmagicgain+=5
						usr.maxmagicgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="waterArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minmagicgain-=5
						usr.maxmagicgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Water elemental Armor, +70 defense, +5 min&max Magic gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Wind_Mail
	icon='equip.dmi'
	icon_state="windMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="windMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minspeedgain+=3
						usr.maxspeedgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="windMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minspeedgain-=3
						usr.maxspeedgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Wind elemental Mail, +65 defense, +3 min&max Speed gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Wind_Armor
	icon='equip.dmi'
	icon_state="windArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="windArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minspeedgain+=5
						usr.maxspeedgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="windArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minspeedgain-=5
						usr.maxspeedgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Wind elemental Armor, +70 defense, +5 min&max Speed gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Holy_Mail
	icon='equip.dmi'
	icon_state="lightMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="lightMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minmpgain+=3
						usr.maxmpgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="lightMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minmpgain-=3
						usr.maxmpgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Holy elemental Mail, +65 defense, +3 min&max MP gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Holy_Armor
	icon='equip.dmi'
	icon_state="celestialArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="celestialArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minmpgain+=5
						usr.maxmpgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="celestialArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minmpgain-=5
						usr.maxmpgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Holy elemental Armor, +70 defense, +5 min&max MP gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Shadow_Mail
	icon='equip.dmi'
	icon_state="darkMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="darkMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minhpgain+=3
						usr.maxhpgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="darkMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minhpgain-=3
						usr.maxhpgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Shadow elemental Mail, +65 defense, +3 min&max HP gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Shadow_Armor
	icon='equip.dmi'
	icon_state="darkArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="darkArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minhpgain+=5
						usr.maxhpgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="darkArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minhpgain-=5
						usr.maxhpgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Shadow elemental Armor, +70 defense, +5 min&max HP gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Ice_Mail
	icon='equip.dmi'
	icon_state="iceMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="iceMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minmagicgain+=3
						usr.maxmagicgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="iceMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minmagicgain-=3
						usr.maxmagicgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Ice elemental Mail, +65 defense, +3 min&max Magic gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Ice_Armor
	icon='equip.dmi'
	icon_state="iceArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="iceArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minmagicgain+=5
						usr.maxmagicgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="iceArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minmagicgain-=5
						usr.maxmagicgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Ice elemental Armor, +70 defense, +5 min&max Magic gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Lightning_Mail
	icon='equip.dmi'
	icon_state="lightningMail"
	value=150000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="lightningMail")
						view()<<"[usr] equips their [src]"
						usr.Def+=65
						usr.minspeedgain+=3
						usr.maxspeedgain+=3
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="lightningMail")
						view()<<"[usr] unequips their [src]"
						usr.Def-=65
						usr.minspeedgain-=3
						usr.maxspeedgain-=3
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Lightning elemental Mail, +65 defense, +3 min&max Speed gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Lightning_Armor
	icon='equip.dmi'
	icon_state="lightningArmor"
	value=200000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.armor==0)
						usr.armor=src
						usr.overlays+=icon('equip.dmi',icon_state="lightningArmor")
						view()<<"[usr] equips their [src]"
						usr.Def+=70
						usr.minspeedgain+=5
						usr.maxspeedgain+=5
						return
					else
						usr<<"You already have Armor equiped."
						return
				if("Unequip")
					if(usr.armor==src)
						usr.armor=0
						usr.overlays-=icon('equip.dmi',icon_state="lightningArmor")
						view()<<"[usr] unequips their [src]"
						usr.Def-=70
						usr.minspeedgain-=5
						usr.maxspeedgain-=5
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Lightning elemental Armor, +70 defense, +5 min&max Speed gain"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.armor==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"


//HEADGEAR
obj/Helmet
	icon='equip.dmi'
	icon_state="helmet"
	value=25
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="helmet")
						view()<<"[usr] equips their [src]"
						usr.Def+=2
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="helmet")
						view()<<"[usr] unequips their [src]"
						usr.Def-=2
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal helmet, +2 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Helmet
	icon='equip.dmi'
	icon_state="clothhelmet"
	value=50
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="clothhelmet")
						view()<<"[usr] equips their [src]"
						usr.Def+=4
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="clothhelmet")
						view()<<"[usr] unequips their [src]"
						usr.Def-=4
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth helmet, +4 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Helmet
	icon='equip.dmi'
	icon_state="clothhelmet"
	value=100
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="clothhelmet")
						view()<<"[usr] equips their [src]"
						usr.Def+=6
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="clothhelmet")
						view()<<"[usr] unequips their [src]"
						usr.Def-=6
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather helmet, +6 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Helmet
	icon='equip.dmi'
	icon_state="firehelmet"
	value=200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="firehelmet")
						view()<<"[usr] equips their [src]"
						usr.Def+=8
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="firehelmet")
						view()<<"[usr] unequips their [src]"
						usr.Def-=8
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron helmet, +8 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Helm
	icon='equip.dmi'
	icon_state="firehelm"
	value=400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="firehelm")
						view()<<"[usr] equips their [src]"
						usr.Def+=10
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="firehelm")
						view()<<"[usr] unequips their [src]"
						usr.Def-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron knights helmet, +10 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Helmet
	icon='equip.dmi'
	icon_state="steelhelmet"
	value=800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="steelhelmet")
						view()<<"[usr] equips their [src]"
						usr.Def+=12
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="steelhelmet")
						view()<<"[usr] unequips their [src]"
						usr.Def-=12
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel helmet, +12 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Steel_Helm
	icon='equip.dmi'
	icon_state="knightshelm"
	value=1600
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="knightshelm")
						view()<<"[usr] equips their [src]"
						usr.Def+=14
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="knightshelm")
						view()<<"[usr] unequips their [src]"
						usr.Def-=14
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel knight helmet, +14 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Helmet
	icon='equip.dmi'
	icon_state="steelhelmet"
	value=3200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="steelhelmet")
						view()<<"[usr] equips their [src]"
						usr.Def+=16
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="steelhelmet")
						view()<<"[usr] unequips their [src]"
						usr.Def-=16
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium helmet, +16 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Helm
	icon='equip.dmi'
	icon_state="knightshelm"
	value=6400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						hairremove(usr)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="knightshelm")
						view()<<"[usr] equips their [src]"
						usr.Def+=18
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						hairadd(usr)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="knightshelm")
						view()<<"[usr] unequips their [src]"
						usr.Def-=18
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium knight helmet, +18 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

obj/Crown
	icon='equip.dmi'
	icon_state="crown"
	value=0
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.helmet==0)
						usr.helmet=src
						usr.overlays+=icon('equip.dmi',icon_state="crown")
						view()<<"[usr] equips their [src]"
						usr.description="Ruler of the [usr.race]"
						return
					else
						usr<<"You already have head gear equiped."
						return
				if("Unequip")
					if(usr.helmet==src)
						usr.helmet=0
						usr.overlays-=icon('equip.dmi',icon_state="crown")
						view()<<"[usr] unequips their [src]"
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A crown marking the rulers of each race!"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.helmet==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
//HANDGEAR
obj/Gloves
	icon='equip.dmi'
	icon_state="gloves"
	value=25
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="gloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=2
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="gloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=2
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal gloves, +2 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Gauntlets
	icon='equip.dmi'
	icon_state="gloves"
	value=50
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="gloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=4
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="gloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=4
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal gauntlets, +4 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Gloves
	icon='equip.dmi'
	icon_state="clothgloves"
	value=100
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=8
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=8
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth gloves, +8 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Gauntlets
	icon='equip.dmi'
	icon_state="clothgloves"
	value=200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=10
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth gauntlets, +10 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Gloves
	icon='equip.dmi'
	icon_state="clothgloves"
	value=400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=12
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=12
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather gloves, +12 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Gauntlets
	icon='equip.dmi'
	icon_state="clothgloves"
	value=800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=14
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="clothgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=14
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather gauntlets, +14 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Gloves
	icon='equip.dmi'
	icon_state="firegloves"
	value=1600
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="firegloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=16
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="firegloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=16
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron gloves, +16 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Gauntlets
	icon='equip.dmi'
	icon_state="firegloves"
	value=3200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="firegloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=18
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="firegloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=18
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron gauntlets, +18 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Gloves
	icon='equip.dmi'
	icon_state="steelgloves"
	value=6400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=20
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=20
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel gloves, +20 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Gauntlets
	icon='equip.dmi'
	icon_state="steelgloves"
	value=12800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=22
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=22
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel gauntlets, +22 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Gloves
	icon='equip.dmi'
	icon_state="steelgloves"
	value=25000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=24
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=24
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium gloves, +24 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Gauntlets
	icon='equip.dmi'
	icon_state="steelgloves"
	value=50000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.gloves==0)
						usr.gloves=src
						usr.overlays+=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] equips their [src]"
						usr.Def+=26
						return
					else
						usr<<"You already have hand wear equiped."
						return
				if("Unequip")
					if(usr.gloves==src)
						usr.gloves=0
						usr.overlays-=icon('equip.dmi',icon_state="steelgloves")
						view()<<"[usr] unequips their [src]"
						usr.Def-=26
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium gauntlets, +26 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.gloves==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"

//FOOTGEAR
obj/Boots
	icon='equip.dmi'
	icon_state="boots"
	value=25
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="boots")
						view()<<"[usr] equips their [src]"
						usr.Def+=2
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="boots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=2
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal boots, +2 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Greaves
	icon='equip.dmi'
	icon_state="boots"
	value=50
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="boots")
						view()<<"[usr] equips their [src]"
						usr.Def+=4
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="boots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=4
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Normal greaves, +4 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Boots
	icon='equip.dmi'
	icon_state="clothboots"
	value=100
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=6
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=6
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth boots, +6 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Cloth_Greaves
	icon='equip.dmi'
	icon_state="clothboots"
	value=200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=8
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=8
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Cloth greaves, +8 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Boots
	icon='equip.dmi'
	icon_state="clothboots"
	value=400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=10
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=10
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather boots, +10 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Leather_Greaves
	icon='equip.dmi'
	icon_state="clothboots"
	value=800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=12
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="clothboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=12
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Leather greaves, +12 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Boots
	icon='equip.dmi'
	icon_state="fireboots"
	value=1600
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="fireboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=14
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="fireboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=14
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron boots, +14 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Iron_Greaves
	icon='equip.dmi'
	icon_state="fireboots"
	value=3200
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="fireboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=16
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="fireboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=16
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Iron greaves, +16 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Boots
	icon='equip.dmi'
	icon_state="steelboots"
	value=6400
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=18
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=18
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel boots, +18 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Steel_Greaves
	icon='equip.dmi'
	icon_state="steelboots"
	value=12800
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=20
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=20
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Steel greaves, +20 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Boots
	icon='equip.dmi'
	icon_state="steelboots"
	value=25000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=22
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=22
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium boots, +22 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
obj/Titanium_Greaves
	icon='equip.dmi'
	icon_state="steelboots"
	value=50000
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.boots==0)
						usr.boots=src
						usr.overlays+=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] equips their [src]"
						usr.Def+=24
						return
					else
						usr<<"You already have foot wear equiped."
						return
				if("Unequip")
					if(usr.boots==src)
						usr.boots=0
						usr.overlays-=icon('equip.dmi',icon_state="steelboots")
						view()<<"[usr] unequips their [src]"
						usr.Def-=24
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"Titanium greaves, +24 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.boots==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"



//NECKGEAR
obj/Cape
	icon='equip.dmi'
	icon_state="capeview"
	value=25
	dir=1
	verb
		Equipment()
			switch(input("???","[src]")in list("Equip","Unequip","Cancel"))
				if("Equip")
					if(usr.cape==0)
						usr.cape=src
						usr.Def+=1
						usr.overlays+=icon('equip.dmi',icon_state="cape")
						view()<<"[usr] equips their [src]"
						return
					else
						usr<<"You already have neck gear equiped."
						return
				if("Unequip")
					if(usr.cape==src)
						usr.cape=0
						usr.Def-=1
						usr.overlays-=icon('equip.dmi',icon_state="cape")
						view()<<"[usr] unequips their [src]"
						return
					else
						usr<<"You don't have that equiped."
	verb
		Examine()
			usr<<"A red cape, +1 defense"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.cape==src)
				usr<<"Unequip your [src] before droping it."
				return
			else
				Move(usr.loc)
				view()<<"[usr] drops their [src]"
//more all, misc
obj/One_Way_Ticket
	icon='items.dmi'
	icon_state="ticket"
	value=50
	verb
		Examine()
			usr<<"A one way ticket for the boat"
	verb
		Use()
			var/mob/M
			for(M in get_step(usr,usr.dir))
				if(M.name=="Ticketeer")
					switch(input("Wher arr ye headed?","Ticketeer")in list("Bergin","Arial","Zydoc","Desert","Volcano","Cancel"))
						if("Bergin")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(55,58,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Bergin"
							del src
						if("Arial")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(41,26,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Arial"
							del src
						if("Zydoc")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(86,46,6)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Zydoc"
							del src
						if("Desert")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(59,30,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, The Desert"
							del src
						if("Volcano")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(58,72,9)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Volcano Island"
							del src
				else
					usr<<"You cant use that here"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"

obj/Two_Way_Ticket
	icon='items.dmi'
	icon_state="ticket"
	value=75
	verb
		Examine()
			usr<<"A ticket for the boat that you can use twice."
	verb
		Use()
			var/mob/M
			for(M in get_step(usr,usr.dir))
				if(M.name=="Ticketeer")
					switch(input("Wher arr ye headed?","Ticketeer")in list("Bergin","Arial","Zydoc","Desert","Volcano","Cancel"))
						if("Bergin")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(55,58,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Bergin"
							usr.ticket+=1
							if(usr.ticket==2)
								usr.ticket=0
								del src
						if("Arial")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(41,26,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Arial"
							usr.ticket+=1
							if(usr.ticket==2)
								usr.ticket=0
								del src
						if("Zydoc")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(86,46,6)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Zydoc"
							usr.ticket+=1
							if(usr.ticket==2)
								usr.ticket=0
								del src
						if("Desert")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(59,30,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, The Desert"
							usr.ticket+=1
							if(usr.ticket==2)
								usr.ticket=0
								del src
						if("Volcano")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(58,72,9)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Volcano Island"
							usr.ticket+=1
							if(usr.ticket==2)
								usr.ticket=0
								del src
				else
					usr<<"You cant use that here"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Unlimited_Ticket
	icon='items.dmi'
	icon_state="ticket"
	value=500
	verb
		Examine()
			usr<<"A ticket for the boat that you can use as many times as you want"
	verb
		Use()
			var/mob/M
			for(M in get_step(usr,usr.dir))
				if(M.name=="Ticketeer")
					switch(input("Wher arr ye headed?","Ticketeer")in list("Bergin","Arial","Zydoc","Desert","Volcano","Cancel"))
						if("Bergin")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(55,58,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Bergin"
						if("Arial")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(41,26,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Arial"
						if("Zydoc")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(86,46,6)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Zydoc"
						if("Desert")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(59,30,4)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, The Desert"
						if("Volcano")
							usr<<"Ticketeer: Arr matey hop aboard"
							sleep(5)
							usr.sight=1
							usr.loc=locate(58,72,9)
							sleep(5)
							usr.sight=0
							usr<<"Ticketeer: Aye, her we arr, Volcano Island"
				else
					usr<<"You cant use that here"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Costume
	icon='equip.dmi'
	icon_state="costume"
	verb
		Equip()
			usr.overlays+=icon('equip.dmi',icon_state="costume")
		Unequip()
			usr.overlays-=icon('equip.dmi',icon_state="costume")
//ATTACKS
obj/Shuriken
	icon='items.dmi'
	icon_state="star"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does 10 damage to the [M]"
			M.HP-=10
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
			del src
			return
		else
			del src
			return
obj/Fire_Ball
	icon='attacks.dmi'
	icon_state="fireball"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does 10 damage to the [M]"
			M.HP-=10
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
			del src
			return
		else
			del src
			return
obj/Ice_Ball
	icon='attacks.dmi'
	icon_state="iceball"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does [src.damage] damage to the [M]"
			M.HP-=src.damage
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
			del src
			return
		else
			del src
			return
obj/Magic_Missle
	icon='attacks.dmi'
	icon_state="missle"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does [src.damage] damage to the [M]"
			M.HP-=src.damage
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
		del src
		return
obj/Arrow
	icon='items.dmi'
	icon_state="arrow"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does 10 damage to the [M]"
			M.HP-=10
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
			del src
			return
		else
			del src
			return
obj/Blade_Beam
	icon='attacks.dmi'
	icon_state="bladebeam"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does [src.damage] damage to the [M]"
			M.HP-=src.damage
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
				return
			return
		else
			return
obj/Quake
	icon='attacks.dmi'
	icon_state="quake"
	density=1
	var/player=0
	Bump(mob/M)
		if(M.monster==1)
			src.owner<<"Your [src] does [src.damage] damage to the [M]"
			M.HP-=src.damage
			if(M.HP<=0)
				var/mob/E
				for(E in world)
					if(src.owner==E)
						E<<"Your [src] killed the [M]!"
						E<<"You Gained [M.Expg] exp and [M.gold] gold!"
						E.Exp+=M.Expg
						E.gold+=M.gold
						LvlCheck(E)
				M.loc=locate(1,1,1)
				Respawn(M)
				return
			return
		else
			return


obj/enemyfireball
	icon='attacks.dmi'
	icon_state="fireball"
	density=1
	var/player=0
	Bump(mob/M)
		var/damage=(30)
		if(M.monster==0)
			M<<"The fireball damages you for [damage] HP!"
			M.HP-=(damage)
			UserDcheck(M)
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
				M.PK=0
			else
				M<<"<I><small>You died!"
				if(M.monster==0)
					world<<"<SPAN STYLE='color: red'><B>[M] has been killed...</SPAN>"
					M.gold/=2
					M.HP=M.MHP
					M.loc=locate(4,7,2)
					M.PK=0
			del src
			return
		else
			del src
			return
obj/enemyacid
	icon='attacks.dmi'
	icon_state="fireball"
	density=1
	var/player=0
	Bump(mob/M)
		var/damage=(50)
		if(M.monster==0)
			M<<"The acid blast damages you for [damage] HP!"
			M.HP-=(damage)
			UserDcheck(M)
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
				M.PK=0
			else
				M<<"<I><small>You died!"
				if(M.monster==0)
					world<<"<SPAN STYLE='color: red'><B>[M] has been killed...</SPAN>"
					M.gold/=2
					M.HP=M.MHP
					M.loc=locate(4,7,2)
					M.PK=0
			del src
			return
		else
			del src
			return

obj/Portal
	icon='attacks.dmi'
	icon_state="portal"
	layer=MOB_LAYER+7
	verb
		Step_Inside()
			set src in oview(1)
			step_towards(usr,src)
			sleep(10)
			view()<<"[usr] steps into the portal and vanishes"
			usr.loc=locate(src.lastx,src.lasty,src.lastz)
			step(usr,SOUTH)
			return

obj/Copper
	icon='items.dmi'
	icon_state="copper"
obj/Iron
	icon='items.dmi'
	icon_state="iron"
obj/Steel
	icon='items.dmi'
	icon_state="steel"
obj/Titanium
	icon='items.dmi'
	icon_state="titanium"
obj/Cauldron
	icon='items.dmi'
	icon_state="cauldron"
	density=1
obj/Cauldron_
	icon='items.dmi'
	icon_state="cauldron1"
	density=1
obj/Cauldron__
	icon='items.dmi'
	icon_state="cauldron2"
	density=1

obj/Green_Mushroom
	icon='items.dmi'
	icon_state="greenmushroom"
	verb
		Examine()
			usr<<"A green mushroom used for making potions"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Red_Mushroom
	icon='items.dmi'
	icon_state="redmushroom"
	verb
		Examine()
			usr<<"A red mushroom used for making potions"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Blue_Mushroom
	icon='items.dmi'
	icon_state="bluemushroom"
	verb
		Examine()
			usr<<"A blue mushroom used for making potions"
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Music
	icon='items.dmi'
	icon_state="music"
obj/Logs
	icon='items.dmi'
	icon_state="logs"
	value=5
	verb
		Examine()
			usr<<"A pile of logs, good for firewood"
	verb
		Light()
			set src in oview(1)
			view()<<"[usr] sets their logs on fire"
			new/obj/Fire(src.loc)
			del src
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Fire
	icon='items.dmi'
	icon_state="fire"
	density=1
	New()
		sleep(300)
		new/obj/Ashes(src.loc)
		view()<<"The fire goes out..."
		del src
	verb
		Extinguish()
			set src in oview(1)
			new/obj/Ashes(src.loc)
			del src
	verb
		Cook(obj/O in usr.contents)
			set src in oview(1)
			if(O.cookable==1)
				usr<<"You cook your [O]"
			else
				usr<<"You cant cook that!"
obj/Ashes
	icon='items.dmi'
	icon_state="ashes"
	density=0
	New()
		sleep(50)
		del src


obj/Sleeping_Bag
	icon='turf.dmi'
	icon_state="sleepingbag"
	value=5000
	density=0
	verb
		Sleep()
			set src in oview(0)
			switch(input("Recover?","Sleeping Bag")in list("Yes","No"))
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
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Fountain
	icon='items.dmi'
	icon_state="fountain"
	density=1
	value=2500
	verb
		Drink()
			set src in oview(1)
			switch(input("Recover?","Fountain")in list("Yes","No"))
				if("Yes")
					view()<<"[usr] drinks from the [src]."
					usr.HP=usr.MHP
					usr.MP=usr.MMP
					usr.hunger=0
					usr.tired=0
					usr.status=""
					usr<<"You feel much better."
//FOOD
obj/Fish
	icon='items.dmi'
	icon_state="fish"
	value=10
	verb
		Examine()
			usr<<"A normal sized fish"
	verb
		Eat()
			usr.HP+=25
			view()<<"[usr] eats their [src]"
			usr<<"you recovered 25 HP"
			del src
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Frog_Legs
	icon='items.dmi'
	icon_state="froglegs"
	value=10
	verb
		Examine()
			usr<<"Some frog legs"
	verb
		Eat()
			usr.HP+=5
			view()<<"[usr] eats their [src]"
			usr<<"you recovered 5 HP"
			del src
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
obj/Egg
	icon='items.dmi'
	icon_state="egg"
	value=10
	verb
		Examine()
			usr<<"An egg"
	verb
		Eat()
			usr.HP+=10
			view()<<"[usr] eats their [src]"
			usr<<"you recovered 10 HP"
			del src
	verb
		Hatch()
			new/obj/Chick(usr)
			usr<<"You hatch the [src]"
			del src
	verb
		Take()
			set src in oview(0)
			view()<<"[usr] takes the [src]"
			Move(usr)
	verb
		Drop()
			Move(usr.loc)
			view()<<"[usr] drops their [src]"
//FURNITURE
obj/Bed_
	icon='turf.dmi'
	icon_state="bed"
	density=1
	value=2500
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
	verb
		Take()
			set src in oview(1)
			usr<<"You take the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.z==10)
				new/obj/Bed_(usr.loc)
				usr<<"You drop your [src]"
				del src
			else
				usr<<"You cant put that here!"
obj/Dresser
	icon='items.dmi'
	icon_state="cabinet"
	density=1
	value=2500
	verb
		Take()
			set src in oview(1)
			usr<<"You take the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.z==10)
				new/obj/Dresser(usr.loc)
				usr<<"You drop your [src]"
				del src
			else
				usr<<"You cant put that here!"
obj/Desk
	icon='items.dmi'
	icon_state="desk"
	density=1
	value=2500
	verb
		Take()
			set src in oview(1)
			usr<<"You take the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.z==10)
				new/obj/Desk(usr.loc)
				usr<<"You drop your [src]"
				del src
				return
			else
				usr<<"You cant put that here!"
				return
obj/Book_Shelf
	icon='items.dmi'
	icon_state="bookshelf"
	density=1
	value=2500
	verb
		Take()
			set src in oview(1)
			usr<<"You take the [src]"
			Move(usr)
	verb
		Drop()
			if(usr.z==10)
				new/obj/Book_Shelf(usr.loc)
				usr<<"You drop your [src]"
				del src
			else
				usr<<"You cant put that here!"
