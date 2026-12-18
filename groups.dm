mob/You
	verb
		Group()
			set category="Group"
			if(usr.party==0)
				if(usr.level>=15)
					switch(input("What are you going to do?","Group Alterations")in list("Form New Group","Cancel"))
						if("Form New Group")
							usr.verbs+=/mob/group/verb/Member_Msg
							usr.verbs+=/mob/group/verb/Members
							usr.verbs+=/mob/group/verb/Info
							usr.verbs+=/mob/group/verb/Leave
							usr.party=(input("What is your groups name?","Form New Group") as text)
							usr.rank="Leader"
							usr.leader=usr.name
							usr.benifits=0
							return
				else
					usr<<"You must be level 15 to form a new group"
					return
			else
				switch(input("What are you going to do?","Group Additions")in list("Recruit","Cancel"))
					if("Recruit")
						if(usr.rank=="Leader")
							set src in view()
							switch(alert(src,"[usr] has invited you to join their group","Join Group","Join","Decline"))
								if("Join")
									if(src.party==0)
										world<<"[src] has joined [usr.party]"
										usr.leader<<"[src] has joined your group"
										src<<"You have joined [usr.party]"
										src.verbs+=/mob/group/verb/Member_Msg
										src.verbs+=/mob/group/verb/Members
										src.verbs+=/mob/group/verb/Info
										src.verbs+=/mob/group/verb/Leave
										src.party=usr.party
										src.rank="Member"
										src.leader=usr.leader
										src.benifits=usr.benifits
										return
									else
										src<<"You are already in a member of [src.party]"
										usr<<"[src] accepted your invite but is currently a member of [src.party]"
								if("Decline")
									view()<<"[src] has declined [usr]'s invite"
									return
						else
							usr<<"Only leaders and recruiters may invite new members to their groups"
						return

mob/verb/List()
	set category="Group"
	var/mob/M
	usr << "Groups:"
	for(M in world)
		if(M.party!=0) usr << "<B><SPAN STYLE='color: green'>Name- [M.party]	[M.rank]-[M.name]</SPAN></B>"

mob/group/verb/Member_Msg(T as text)
	set category="Group"
	var/mob/M
	for(M in world)
		if(M.party==usr.party)M<<"Group Message From [usr]: [T]"

mob/group/verb/Members()
	set category="Group"
	var/mob/M
	usr << "Members:"
	for(M in world)
		if(M.party==usr.party) usr << "<B><SPAN STYLE='color: green'>Name- [M.name]	Rank-[M.rank]	Level- [M.level]</SPAN></B>"

mob/group/verb/Leave()
	set category="Group"
	switch(input("What are you going to do?","Group Alterations")in list("Leave Group","Cancel"))
		if("Leave Group")
			if(usr.rank!="Leader")
				world<<"[usr] has left [usr.party]"
				usr.leader<<"[usr] has left your group"
				usr.verbs-=/mob/group/verb/Members
				usr.verbs-=/mob/group/verb/Leave
				usr.verbs-=/mob/group/verb/Info
				usr.party=0
				usr.rank=0
				usr.leader=0
				usr.benifits=0
				return
			else
				usr<<"Leaders cant leave thier groups!"

mob/group/verb/Info()
	set category="Group"
	usr<<"Group Info:"
	usr<<"Group Name: [usr.party]"
	usr<<"Group Leader: [usr.leader]"
	usr<<"Your Name: [usr.name]"
	usr<<"Your Rank: [usr.rank]"
	usr<<"Group Benifits: [usr.benifits]"