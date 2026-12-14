-- Auto-generated quest data & start/end link fixes for pfQuest-turtle.
-- Source: tortoise-db-viewer (tortoise.sqlite, built 2026-11-11)
-- Loaded after overwrites.lua and before patchtable.lua so ./db remains untouched.

do -- missing obtainable custom quests (5 entries)
  local qdata = pfDB["quests"]["data-turtle"]
  local qloc = pfDB["quests"]["enUS-turtle"]
  if qdata and not qdata[39980] then -- Slay the Dishonorable
    qdata[39980] = {
      ["lvl"] = 60,
      ["min"] = 1,
      ["start"] = {
        ["U"] = { 60053 },
        ["O"] = { 1000075, 1000076, 1000223 },
      },
      ["end"] = {
        ["U"] = { 60053 },
        ["O"] = { 1000075, 1000076, 1000223 },
      },
    }
  end
  if qloc and not qloc[39980] then
    qloc[39980] = {
      ["T"] = "Slay the Dishonorable",
      ["O"] = "Kill the player with the most dishonorable kills during the past day.",
      ["D"] = "What kind of deranged mind attacks civilians? Countless innocents have died in this conflict already, but there are those that make it their goal to hurt the helpless. And not just the men, but the women and the children too. Such savagery cannot go unanswered. We must act to prevent it. Find the player with the most dishonorable kills during the past day and put an end to their slaughter.",
    }
  end
  if qdata and not qdata[39981] then -- Slay the Honorable
    qdata[39981] = {
      ["lvl"] = 60,
      ["min"] = 1,
      ["start"] = {
        ["U"] = { 60053 },
        ["O"] = { 1000075, 1000076, 1000223 },
      },
      ["end"] = {
        ["U"] = { 60053 },
        ["O"] = { 1000075, 1000076, 1000223 },
      },
    }
  end
  if qloc and not qloc[39981] then
    qloc[39981] = {
      ["T"] = "Slay the Honorable",
      ["O"] = "Kill the player with the most honorable kills during the past day.",
      ["D"] = "What is honorable about mass slaughter? Nothing, it is madness, and we have a duty to prevent it. To stop the war between the Alliance and Horde from consuming us all, we must eliminate those that participate in it most enthusiastically. Find the player with the most honorable kills during the past day and put and end to their bloodlust. Only then can we have peace.",
    }
  end
  if qdata and not qdata[40273] then -- In Search of the Owner
    qdata[40273] = {
      ["lvl"] = 1,
      ["min"] = 1,
      ["race"] = 589,
      ["start"] = {
        ["O"] = { 2010854 },
      },
      ["end"] = {
        ["U"] = { 60517 },
      },
    }
  end
  if qloc and not qloc[40273] then
    qloc[40273] = {
      ["T"] = "In Search of the Owner",
      ["O"] = "Find the owner of the journal in Stormwind.",
      ["D"] = "<A gust of wind opens the enclosed journal>.$B$BSeeking stars down the ocean deep,\nLost grins down by the port\nTears drowned in tobacco smoke\nFalse hopes in cheers.\nI'm cold, tired and I wish to sleep\nDeep and easy to walk through, the empty\nWhere should I begin so I can continue?\nI try to accept who I am\nWho I am and what I wish to be\nIn my hopeless need of love, I bear one single regret.$B$B<As you go through the pages the poetry seems to get darker and darker>.$B$Bof slumber\nDarkness depth\nI was seeking apathy,\nDrowning in misery\nBeginning and end\nStuck in the middle\nNo purpose\nNo goal\nDark skies\nShy moon\nCold night\nWarm bed.$B$B<Turning to the last page you don't know what to make of it>.$B$BWHY\nwhy why why\nWhy me, what did I do wrong?$B$B<The page is scribbled with the word why, on top of all the repetition it's written once again all over the page. At the end of the journal a name and a message is relayed>.",
    }
  end
  if qdata and not qdata[40915] then -- A Mysterious Errand
    qdata[40915] = {
      ["lvl"] = 60,
      ["min"] = 55,
      ["pre"] = { 40914 },
      ["start"] = {
        ["O"] = { 2020028 },
      },
      ["end"] = {
        ["U"] = { 7564 },
      },
    }
  end
  if qloc and not qloc[40915] then
    qloc[40915] = {
      ["T"] = "A Mysterious Errand",
      ["O"] = "Seek out Marin Noggenfogger in Gadgetzan.",
      ["D"] = "We meet again $N. I must say, I am impressed with your progress so far. You have proven far more' resilient... than most.$B$BYou know deep down why I have called you here. You still cheat death with every passing moment. You cling to this mortal coil, despite all adds. Yet, you still hunger for more. I can sate that hunger, assuming you manage to fulfil some... obligations. Only the most fierce souls are worthy of my second blessing, after all.$B$BIf I have divined your spirit accurately, then you will want to go to Gadgetzan and speak to Marin Noggenfogger. Tell him I need the... 52nd package.",
    }
  end
  if qdata and not qdata[40916] then -- The 52nd Package
    qdata[40916] = {
      ["lvl"] = 60,
      ["min"] = 55,
      ["pre"] = { 40915 },
      ["start"] = {
        ["U"] = { 7564 },
      },
      ["end"] = {
        ["O"] = { 2020028 },
      },
    }
  end
  if qloc and not qloc[40916] then
    qloc[40916] = {
      ["T"] = "The 52nd Package",
      ["O"] = "Get the 52nd Package and bring it to the Mysterious Mailbox.",
      ["D"] = "Who told you about that? Hmm? No answer?$B$BFine. The 52nd Package was lost, anyway. Missing straight outta the vault itself, like it just spirited itself away.$B$BI paid a guy to track it down, and he ended up at that centaur tomb in Desolace, Maradon or something? Your guess is as good as mine as to how it got there.$B$B I guess if you want it, you better go get it.",
    }
  end
end

do -- missing ["start"] links on existing quests (47 entries)
  local qdata = pfDB["quests"]["data-turtle"]
  if qdata then
    if type(qdata[138]) == "table" and not qdata[138]["start"] then qdata[138]["start"] = { ["O"] = { 35 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[139]) == "table" and not qdata[139]["start"] then qdata[139]["start"] = { ["O"] = { 36 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[140]) == "table" and not qdata[140]["start"] then qdata[140]["start"] = { ["O"] = { 34 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[597]) == "table" and not qdata[597]["start"] then qdata[597]["start"] = { ["O"] = { 2083 } } end -- The Bloodsail Buccaneers
    if type(qdata[625]) == "table" and not qdata[625]["start"] then qdata[625]["start"] = { ["O"] = { 2553 } } end -- Cortello's Riddle
    if type(qdata[626]) == "table" and not qdata[626]["start"] then qdata[626]["start"] = { ["O"] = { 2555 } } end -- Cortello's Riddle
    if type(qdata[902]) == "table" and not qdata[902]["start"] then qdata[902]["start"] = { ["O"] = { 4141 } } end -- Samophlange
    if type(qdata[1194]) == "table" and not qdata[1194]["start"] then qdata[1194]["start"] = { ["O"] = { 20805 } } end -- Rizzle's Schematics
    if type(qdata[2278]) == "table" and not qdata[2278]["start"] then qdata[2278]["start"] = { ["O"] = { 131474 } } end -- The Platinum Discs
    if type(qdata[2952]) == "table" and not qdata[2952]["start"] then qdata[2952]["start"] = { ["O"] = { 142487 } } end -- The Sparklematic 5200!
    if type(qdata[3481]) == "table" and not qdata[3481]["start"] then qdata[3481]["start"] = { ["O"] = { 149502 } } end -- Trinkets...
    if type(qdata[3844]) == "table" and not qdata[3844]["start"] then qdata[3844]["start"] = { ["O"] = { 161505 } } end -- It's a Secret to Everybody
    if type(qdata[3914]) == "table" and not qdata[3914]["start"] then qdata[3914]["start"] = { ["O"] = { 148504 } } end -- Linken's Sword
    if type(qdata[4605]) == "table" and not qdata[4605]["start"] then qdata[4605]["start"] = { ["O"] = { 175084 } } end -- The Sparklematic 5200!
    if type(qdata[4606]) == "table" and not qdata[4606]["start"] then qdata[4606]["start"] = { ["O"] = { 175085 } } end -- The Sparklematic 5200!
    if type(qdata[5058]) == "table" and not qdata[5058]["start"] then qdata[5058]["start"] = { ["O"] = { 175926 } } end -- Mrs. Dalson's Diary
    if type(qdata[5085]) == "table" and not qdata[5085]["start"] then qdata[5085]["start"] = { ["O"] = { 176091 } } end -- Mystery Goo
    if type(qdata[5464]) == "table" and not qdata[5464]["start"] then qdata[5464]["start"] = { ["O"] = { 176631 } } end -- Menethil's Gift
    if type(qdata[8744]) == "table" and not qdata[8744]["start"] then qdata[8744]["start"] = { ["O"] = { 180743 } } end -- A Carefully Wrapped Present
    if type(qdata[8767]) == "table" and not qdata[8767]["start"] then qdata[8767]["start"] = { ["O"] = { 180746 } } end -- A Gently Shaken Gift
    if type(qdata[8768]) == "table" and not qdata[8768]["start"] then qdata[8768]["start"] = { ["O"] = { 180747 } } end -- A Gaily Wrapped Present
    if type(qdata[8769]) == "table" and not qdata[8769]["start"] then qdata[8769]["start"] = { ["O"] = { 180748 } } end -- A Ticking Present
    if type(qdata[8788]) == "table" and not qdata[8788]["start"] then qdata[8788]["start"] = { ["O"] = { 180746 } } end -- A Gently Shaken Gift
    if type(qdata[8803]) == "table" and not qdata[8803]["start"] then qdata[8803]["start"] = { ["O"] = { 180793 } } end -- A Festive Gift
    if type(qdata[9029]) == "table" and not qdata[9029]["start"] then qdata[9029]["start"] = { ["O"] = { 181073 } } end -- A Bubbling Cauldron
    if type(qdata[41908]) == "table" and not qdata[41908]["start"] then qdata[41908]["start"] = { ["U"] = { 62851 } } end -- Raw Draenethyst Formation
    if type(qdata[41909]) == "table" and not qdata[41909]["start"] then qdata[41909]["start"] = { ["U"] = { 62851 } } end -- Glowing Draenethyst Cluster
    if type(qdata[41910]) == "table" and not qdata[41910]["start"] then qdata[41910]["start"] = { ["U"] = { 62850 } } end -- Ar'lia of the Moro'gai
    if type(qdata[41912]) == "table" and not qdata[41912]["start"] then qdata[41912]["start"] = { ["U"] = { 62986 } } end -- An Ill Omen
    if type(qdata[41913]) == "table" and not qdata[41913]["start"] then qdata[41913]["start"] = { ["U"] = { 62920 } } end -- Draenei Divination
    if type(qdata[41914]) == "table" and not qdata[41914]["start"] then qdata[41914]["start"] = { ["U"] = { 62920 } } end -- Hooves and Horns, Clad in Red
    if type(qdata[41915]) == "table" and not qdata[41915]["start"] then qdata[41915]["start"] = { ["U"] = { 62986 } } end -- Answers from Father
    if type(qdata[41916]) == "table" and not qdata[41916]["start"] then qdata[41916]["start"] = { ["U"] = { 62850 } } end -- The Elder's End
    if type(qdata[41917]) == "table" and not qdata[41917]["start"] then qdata[41917]["start"] = { ["U"] = { 62850 } } end -- A Student's Determination
    if type(qdata[41918]) == "table" and not qdata[41918]["start"] then qdata[41918]["start"] = { ["U"] = { 62993 } } end -- Silken Song
    if type(qdata[41919]) == "table" and not qdata[41919]["start"] then qdata[41919]["start"] = { ["U"] = { 62923 } } end -- More Silk for the Wounded
    if type(qdata[41922]) == "table" and not qdata[41922]["start"] then qdata[41922]["start"] = { ["U"] = { 62863 } } end -- Homecoming
    if type(qdata[41923]) == "table" and not qdata[41923]["start"] then qdata[41923]["start"] = { ["O"] = { 2020302 } } end -- Stone of Dreams, Ashenvale
    if type(qdata[41924]) == "table" and not qdata[41924]["start"] then qdata[41924]["start"] = { ["O"] = { 2020303 } } end -- Stone of Dreams, Feralas
    if type(qdata[41925]) == "table" and not qdata[41925]["start"] then qdata[41925]["start"] = { ["O"] = { 2020304 } } end -- Stone of Dreams, Duskwood
    if type(qdata[41926]) == "table" and not qdata[41926]["start"] then qdata[41926]["start"] = { ["O"] = { 2020305 } } end -- Stone of Dreams, Hinterlands
    if type(qdata[41949]) == "table" and not qdata[41949]["start"] then qdata[41949]["start"] = { ["U"] = { 63047 } } end -- Horns of their Allies
    if type(qdata[41951]) == "table" and not qdata[41951]["start"] then qdata[41951]["start"] = { ["U"] = { 62920 } } end -- Merchant's Knowledge
    if type(qdata[41953]) == "table" and not qdata[41953]["start"] then qdata[41953]["start"] = { ["U"] = { 62920 } } end -- Draenethyst Recovery
    if type(qdata[42003]) == "table" and not qdata[42003]["start"] then qdata[42003]["start"] = { ["O"] = { 2020329 } } end -- The Silver Blade
    if type(qdata[42004]) == "table" and not qdata[42004]["start"] then qdata[42004]["start"] = { ["O"] = { 2020330 } } end -- Drenched in Power
    if type(qdata[42005]) == "table" and not qdata[42005]["start"] then qdata[42005]["start"] = { ["O"] = { 2020330 } } end -- The Rift Calls
  end
end

do -- missing ["end"] links on existing quests (75 entries)
  local qdata = pfDB["quests"]["data-turtle"]
  if qdata then
    if type(qdata[136]) == "table" and not qdata[136]["end"] then qdata[136]["end"] = { ["O"] = { 35 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[138]) == "table" and not qdata[138]["end"] then qdata[138]["end"] = { ["O"] = { 36 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[139]) == "table" and not qdata[139]["end"] then qdata[139]["end"] = { ["O"] = { 34 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[140]) == "table" and not qdata[140]["end"] then qdata[140]["end"] = { ["O"] = { 33 } } end -- Captain Sander's Hidden Treasure
    if type(qdata[595]) == "table" and not qdata[595]["end"] then qdata[595]["end"] = { ["O"] = { 2083 } } end -- The Bloodsail Buccaneers
    if type(qdata[624]) == "table" and not qdata[624]["end"] then qdata[624]["end"] = { ["O"] = { 2553 } } end -- Cortello's Riddle
    if type(qdata[625]) == "table" and not qdata[625]["end"] then qdata[625]["end"] = { ["O"] = { 2555 } } end -- Cortello's Riddle
    if type(qdata[626]) == "table" and not qdata[626]["end"] then qdata[626]["end"] = { ["O"] = { 2556 } } end -- Cortello's Riddle
    if type(qdata[635]) == "table" and not qdata[635]["end"] then qdata[635]["end"] = { ["O"] = { 138492 } } end -- Crystal in the Mountains
    if type(qdata[894]) == "table" and not qdata[894]["end"] then qdata[894]["end"] = { ["O"] = { 4141 } } end -- Samophlange
    if type(qdata[1190]) == "table" and not qdata[1190]["end"] then qdata[1190]["end"] = { ["O"] = { 20805 } } end -- Keeping Pace
    if type(qdata[1393]) == "table" and not qdata[1393]["end"] then qdata[1393]["end"] = { ["O"] = { 32569 } } end -- Galen's Escape
    if type(qdata[2278]) == "table" and not qdata[2278]["end"] then qdata[2278]["end"] = { ["O"] = { 131474 } } end -- The Platinum Discs
    if type(qdata[2701]) == "table" and not qdata[2701]["end"] then qdata[2701]["end"] = { ["O"] = { 141980 } } end -- Heroes of Old
    if type(qdata[2945]) == "table" and not qdata[2945]["end"] then qdata[2945]["end"] = { ["O"] = { 142487 } } end -- Grime-Encrusted Ring
    if type(qdata[2952]) == "table" and not qdata[2952]["end"] then qdata[2952]["end"] = { ["O"] = { 142487 } } end -- The Sparklematic 5200!
    if type(qdata[3373]) == "table" and not qdata[3373]["end"] then qdata[3373]["end"] = { ["O"] = { 148512 } } end -- The Essence of Eranikus
    if type(qdata[3446]) == "table" and not qdata[3446]["end"] then qdata[3446]["end"] = { ["O"] = { 148836 } } end -- Into the Depths
    if type(qdata[3454]) == "table" and not qdata[3454]["end"] then qdata[3454]["end"] = { ["O"] = { 149047 } } end -- The Torch of Retribution
    if type(qdata[3481]) == "table" and not qdata[3481]["end"] then qdata[3481]["end"] = { ["O"] = { 149502 } } end -- Trinkets...
    if type(qdata[3844]) == "table" and not qdata[3844]["end"] then qdata[3844]["end"] = { ["O"] = { 161504 } } end -- It's a Secret to Everybody
    if type(qdata[3913]) == "table" and not qdata[3913]["end"] then qdata[3913]["end"] = { ["O"] = { 148504 } } end -- A Grave Situation
    if type(qdata[4451]) == "table" and not qdata[4451]["end"] then qdata[4451]["end"] = { ["O"] = { 173265 } } end -- The Key to Freedom
    if type(qdata[4605]) == "table" and not qdata[4605]["end"] then qdata[4605]["end"] = { ["O"] = { 175084 } } end -- The Sparklematic 5200!
    if type(qdata[4606]) == "table" and not qdata[4606]["end"] then qdata[4606]["end"] = { ["O"] = { 175085 } } end -- The Sparklematic 5200!
    if type(qdata[5021]) == "table" and not qdata[5021]["end"] then qdata[5021]["end"] = { ["O"] = { 175894 } } end -- Better Late Than Never
    if type(qdata[5058]) == "table" and not qdata[5058]["end"] then qdata[5058]["end"] = { ["O"] = { 175926 } } end -- Mrs. Dalson's Diary
    if type(qdata[5084]) == "table" and not qdata[5084]["end"] then qdata[5084]["end"] = { ["O"] = { 176091 } } end -- Falling to Corruption
    if type(qdata[5164]) == "table" and not qdata[5164]["end"] then qdata[5164]["end"] = { ["O"] = { 176192 } } end -- Catalogue of the Wayward
    if type(qdata[5265]) == "table" and not qdata[5265]["end"] then qdata[5265]["end"] = { ["O"] = { 176317 } } end -- The Argent Hold
    if type(qdata[5463]) == "table" and not qdata[5463]["end"] then qdata[5463]["end"] = { ["O"] = { 176631 } } end -- Menethil's Gift
    if type(qdata[5942]) == "table" and not qdata[5942]["end"] then qdata[5942]["end"] = { ["O"] = { 177544 } } end -- Hidden Treasures
    if type(qdata[7486]) == "table" and not qdata[7486]["end"] then qdata[7486]["end"] = { ["O"] = { 179551 } } end -- A Hero's Reward
    if type(qdata[7761]) == "table" and not qdata[7761]["end"] then qdata[7761]["end"] = { ["O"] = { 179880 } } end -- Blackhand's Command
    if type(qdata[7937]) == "table" and not qdata[7937]["end"] then qdata[7937]["end"] = { ["O"] = { 180025 } } end -- Your Fortune Awaits You...
    if type(qdata[7938]) == "table" and not qdata[7938]["end"] then qdata[7938]["end"] = { ["O"] = { 180024 } } end -- Your Fortune Awaits You...
    if type(qdata[7944]) == "table" and not qdata[7944]["end"] then qdata[7944]["end"] = { ["O"] = { 180055 } } end -- Your Fortune Awaits You...
    if type(qdata[7945]) == "table" and not qdata[7945]["end"] then qdata[7945]["end"] = { ["O"] = { 180056 } } end -- Your Fortune Awaits You...
    if type(qdata[8744]) == "table" and not qdata[8744]["end"] then qdata[8744]["end"] = { ["O"] = { 180743 } } end -- A Carefully Wrapped Present
    if type(qdata[8767]) == "table" and not qdata[8767]["end"] then qdata[8767]["end"] = { ["O"] = { 180746 } } end -- A Gently Shaken Gift
    if type(qdata[8768]) == "table" and not qdata[8768]["end"] then qdata[8768]["end"] = { ["O"] = { 180747 } } end -- A Gaily Wrapped Present
    if type(qdata[8769]) == "table" and not qdata[8769]["end"] then qdata[8769]["end"] = { ["O"] = { 180748 } } end -- A Ticking Present
    if type(qdata[8788]) == "table" and not qdata[8788]["end"] then qdata[8788]["end"] = { ["O"] = { 180746 } } end -- A Gently Shaken Gift
    if type(qdata[8803]) == "table" and not qdata[8803]["end"] then qdata[8803]["end"] = { ["O"] = { 180793 } } end -- A Festive Gift
    if type(qdata[9029]) == "table" and not qdata[9029]["end"] then qdata[9029]["end"] = { ["O"] = { 181073 } } end -- A Bubbling Cauldron
    if type(qdata[41734]) == "table" and not qdata[41734]["end"] then qdata[41734]["end"] = { ["U"] = { 6868 } } end -- Damaged Relic Mechanism
    if type(qdata[41908]) == "table" and not qdata[41908]["end"] then qdata[41908]["end"] = { ["U"] = { 62851 } } end -- Raw Draenethyst Formation
    if type(qdata[41909]) == "table" and not qdata[41909]["end"] then qdata[41909]["end"] = { ["U"] = { 62851 } } end -- Glowing Draenethyst Cluster
    if type(qdata[41911]) == "table" and not qdata[41911]["end"] then qdata[41911]["end"] = { ["U"] = { 62986 } } end -- Wolf in Sheep's Clothing
    if type(qdata[41912]) == "table" and not qdata[41912]["end"] then qdata[41912]["end"] = { ["U"] = { 62920 } } end -- An Ill Omen
    if type(qdata[41913]) == "table" and not qdata[41913]["end"] then qdata[41913]["end"] = { ["U"] = { 62920 } } end -- Draenei Divination
    if type(qdata[41914]) == "table" and not qdata[41914]["end"] then qdata[41914]["end"] = { ["U"] = { 62986 } } end -- Hooves and Horns, Clad in Red
    if type(qdata[41915]) == "table" and not qdata[41915]["end"] then qdata[41915]["end"] = { ["U"] = { 62850 } } end -- Answers from Father
    if type(qdata[41916]) == "table" and not qdata[41916]["end"] then qdata[41916]["end"] = { ["U"] = { 62850 } } end -- The Elder's End
    if type(qdata[41917]) == "table" and not qdata[41917]["end"] then qdata[41917]["end"] = { ["U"] = { 62986 } } end -- A Student's Determination
    if type(qdata[41918]) == "table" and not qdata[41918]["end"] then qdata[41918]["end"] = { ["U"] = { 62923 } } end -- Silken Song
    if type(qdata[41919]) == "table" and not qdata[41919]["end"] then qdata[41919]["end"] = { ["U"] = { 62923 } } end -- More Silk for the Wounded
    if type(qdata[41921]) == "table" and not qdata[41921]["end"] then qdata[41921]["end"] = { ["U"] = { 62863 } } end -- A Familiar Disturbance
    if type(qdata[41922]) == "table" and not qdata[41922]["end"] then qdata[41922]["end"] = { ["U"] = { 91781 } } end -- Homecoming
    if type(qdata[41923]) == "table" and not qdata[41923]["end"] then qdata[41923]["end"] = { ["O"] = { 2020302 } } end -- Stone of Dreams, Ashenvale
    if type(qdata[41924]) == "table" and not qdata[41924]["end"] then qdata[41924]["end"] = { ["O"] = { 2020303 } } end -- Stone of Dreams, Feralas
    if type(qdata[41925]) == "table" and not qdata[41925]["end"] then qdata[41925]["end"] = { ["O"] = { 2020304 } } end -- Stone of Dreams, Duskwood
    if type(qdata[41926]) == "table" and not qdata[41926]["end"] then qdata[41926]["end"] = { ["O"] = { 2020305 } } end -- Stone of Dreams, Hinterlands
    if type(qdata[41929]) == "table" and not qdata[41929]["end"] then qdata[41929]["end"] = { ["O"] = { 2020306 } } end -- Bursting Mana Shard
    if type(qdata[41949]) == "table" and not qdata[41949]["end"] then qdata[41949]["end"] = { ["U"] = { 63047 } } end -- Horns of their Allies
    if type(qdata[41950]) == "table" and not qdata[41950]["end"] then qdata[41950]["end"] = { ["U"] = { 62920 } } end -- Parcel to Nowhere
    if type(qdata[41951]) == "table" and not qdata[41951]["end"] then qdata[41951]["end"] = { ["U"] = { 62994 } } end -- Merchant's Knowledge
    if type(qdata[41952]) == "table" and not qdata[41952]["end"] then qdata[41952]["end"] = { ["U"] = { 62920 } } end -- Out of the Moonlight
    if type(qdata[41953]) == "table" and not qdata[41953]["end"] then qdata[41953]["end"] = { ["U"] = { 62920 } } end -- Draenethyst Recovery
    if type(qdata[42002]) == "table" and not qdata[42002]["end"] then qdata[42002]["end"] = { ["O"] = { 2020329 } } end -- Writhing Eyes
    if type(qdata[42003]) == "table" and not qdata[42003]["end"] then qdata[42003]["end"] = { ["O"] = { 2020330 } } end -- The Silver Blade
    if type(qdata[42004]) == "table" and not qdata[42004]["end"] then qdata[42004]["end"] = { ["O"] = { 2020330 } } end -- Drenched in Power
    if type(qdata[42005]) == "table" and not qdata[42005]["end"] then qdata[42005]["end"] = { ["O"] = { 2020331 } } end -- The Rift Calls
    if type(qdata[42036]) == "table" and not qdata[42036]["end"] then qdata[42036]["end"] = { ["O"] = { 2020340 } } end -- Secrets of Ten Thousand Years
    if type(qdata[80381]) == "table" and not qdata[80381]["end"] then qdata[80381]["end"] = { ["U"] = { 80999 } } end -- Shellcoins
  end
end

do -- missing enUS names for newly linked quest units/objects
  local uloc = pfDB["units"]["enUS-turtle"]
  if uloc then
    if not uloc[60517] then uloc[60517] = "Roheg Clay" end
    if not uloc[62850] then uloc[62850] = "Moro'gai K'la" end
    if not uloc[62863] then uloc[62863] = "Elder Krasheen" end
    if not uloc[62920] then uloc[62920] = "Riftmaster Ral'pekta" end
    if not uloc[62923] then uloc[62923] = "Elder Sage Azh'okar" end
    if not uloc[62993] then uloc[62993] = "Hara'ne" end
    if not uloc[63047] then uloc[63047] = "Chief Defender Hamaam" end
    if not uloc[80999] then uloc[80999] = "Elodia" end
  end
  local oloc = pfDB["objects"]["enUS-turtle"]
  if oloc then
    if not oloc[1000075] then oloc[1000075] = "Stormwind's Bounty Board" end
    if not oloc[1000076] then oloc[1000076] = "Orgrimmar's Bounty Board" end
    if not oloc[1000223] then oloc[1000223] = "Wanted: Vile Criminal!" end
  end
end
