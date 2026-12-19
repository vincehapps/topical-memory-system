# Scenario walkthroughs, part 3 (s9-s12).
SCENARIOS_3 = [
    {
        "id": "s9",
        "title": "The First Paycheck",
        "description": "A young professional in your church just got a raise. He asks how faith should shape his money and giving.",
        "steps": [
            {
                "situation": "He asks, 'Why should God get the first part of my money? It's my salary.'",
                "question": "Which verse best speaks of honoring the Lord with the first part of your wealth?",
                "options": [
                    {"verse": "D9", "correct": True, "feedback": "Right. Proverbs says to honor the Lord with your wealth and with the firstfruits of all your produce. It puts God first in the use of money."},
                    {"verse": "D10", "correct": False, "feedback": "D10 speaks of giving willingly and cheerfully. It is true, but D9 directly names honoring God with the first part."},
                    {"verse": "C10", "correct": False, "feedback": "C10 is about God's provision. It is true, but it does not answer his question about honoring God with his money."},
                    {"verse": "E11", "correct": False, "feedback": "E11 tells believers to do good to all. It is true, but D9 more directly addresses wealth and firstfruits."},
                ],
            },
            {
                "situation": "He says, 'I'd like to give, but I'm afraid I won't have enough left.'",
                "question": "Which verse grounds God's generosity in his greatest gift?",
                "options": [
                    {"verse": "C9", "correct": True, "feedback": "Right. God did not spare his own Son. Since he gave the greatest gift, Paul reasons he will surely give all needed things with him. That is a strong ground for trusting his generosity."},
                    {"verse": "C10", "correct": False, "feedback": "C10 promises God will supply every need. It is true, but C9 grounds that promise in the cross, which is what his question asks."},
                    {"verse": "D1", "correct": False, "feedback": "D1 says God adds needed things to those who seek his kingdom first. It is true, but C9 more directly grounds God's generosity in his greatest gift."},
                    {"verse": "D9", "correct": False, "feedback": "D9 is about honoring God with the firstfruits. It is the earlier verse; it does not answer his fear about having enough."},
                ],
            },
            {
                "situation": "He asks, 'How much should I give, and how should I decide?'",
                "question": "Which verse best gives the manner and motivation for giving?",
                "options": [
                    {"verse": "D10", "correct": True, "feedback": "Right. Paul says each person should give as he has decided in his heart, not reluctantly or under compulsion, for God loves a cheerful giver. It gives him the right approach to deciding."},
                    {"verse": "D9", "correct": False, "feedback": "D9 calls for firstfruits, but it does not speak to how to decide and the heart attitude."},
                    {"verse": "C10", "correct": False, "feedback": "C10 is about God's provision, not the manner of giving."},
                    {"verse": "E11", "correct": False, "feedback": "E11 is about doing good to all, not about how to decide an amount to give."},
                ],
            },
        ],
    },
    {
        "id": "s10",
        "title": "I Read My Bible but Nothing Changes",
        "description": "A student tells you, 'I read the Bible every day, but I don't feel close to God and I don't feel changed. What am I missing?'",
        "steps": [
            {
                "situation": "She says, 'I read a chapter fast so I can say I did it. But nothing sticks.'",
                "question": "Which verse best ties meditation on God's word to careful obedience?",
                "options": [
                    {"verse": "A6", "correct": True, "feedback": "Right. Joshua is told not to let the Book of the Law leave his mouth, to meditate on it day and night, and to be careful to do it. It connects slow meditation with obedience."},
                    {"verse": "A5", "correct": False, "feedback": "A5 says all Scripture is God-breathed and useful. It is a great foundation, but A6 directly addresses meditation and doing the word."},
                    {"verse": "C12", "correct": False, "feedback": "C12 speaks of storing God's word in the heart. It is related, but A6 more directly pairs meditation with careful obedience."},
                    {"verse": "D2", "correct": False, "feedback": "D2 is about denying self and taking up the cross. It is true, but it does not answer her question about reading the Bible."},
                ],
            },
            {
                "situation": "She asks, 'But how can I be sure God hears me when I pray? I don't feel very spiritual.'",
                "question": "Which verse says confidence in prayer comes from abiding in Christ and his words abiding in us?",
                "options": [
                    {"verse": "A7", "correct": True, "feedback": "Right. Jesus says that if we abide in him and his words abide in us, we may ask what we wish and it will be done for us. Confidence in prayer is tied to abiding, not to feelings."},
                    {"verse": "A8", "correct": False, "feedback": "A8 tells believers to pray with thanksgiving and promises God's peace. It is true, but A7 directly speaks of the ground of confidence in prayer."},
                    {"verse": "C8", "correct": False, "feedback": "C8 says to cast your anxieties on God. It is true, but it does not answer her question about being heard."},
                    {"verse": "C2", "correct": False, "feedback": "C2 is about the Spirit helping us understand God's gifts. It does not answer her question about prayer."},
                ],
            },
            {
                "situation": "She asks, 'How does the Bible actually help me with daily choices and hard conversations?'",
                "question": "Which verse names the ways Scripture equips believers?",
                "options": [
                    {"verse": "A5", "correct": True, "feedback": "Right. Paul says all Scripture is God-breathed and profitable for teaching, for reproof, for correction, and for training in righteousness. It shows the range of how God's word shapes a life."},
                    {"verse": "A6", "correct": False, "feedback": "A6 is about meditating on the law and obeying it. It is true, but A5 names the specific ways Scripture equips her."},
                    {"verse": "C2", "correct": False, "feedback": "C2 speaks of the Spirit helping us understand God's gifts. It is related, but A5 directly lists Scripture's uses."},
                    {"verse": "D5", "correct": False, "feedback": "D5 is about steadfast labor in the Lord. It does not answer her question about Scripture's uses."},
                ],
            },
        ],
    },
    {
        "id": "s11",
        "title": "The Skeptical Colleague",
        "description": "A colleague at work asks why you go to church and seems open to talk. You want to share your faith but feel unsure how.",
        "steps": [
            {
                "situation": "You feel that your friend is smart and skeptical, and that your words are too weak to reach him.",
                "question": "Which verse grounds your confidence in the message itself, not in your own ability?",
                "options": [
                    {"verse": "A12", "correct": True, "feedback": "Right. Paul says he is not ashamed of the gospel, for it is the power of God for salvation to everyone who believes. Your confidence rests on the gospel's power, not on clever words."},
                    {"verse": "A11", "correct": False, "feedback": "A11 is Jesus' call to follow him and become fishers of men. It is a strong witness verse, but A12 directly says the gospel is God's power to save."},
                    {"verse": "C4", "correct": False, "feedback": "C4 is about strength in all circumstances. It is true, but it does not speak of the gospel's power to save."},
                    {"verse": "B7", "correct": False, "feedback": "B7 explains salvation by grace through faith. It is a key gospel truth, but A12 speaks more directly to your confidence in witness."},
                ],
            },
            {
                "situation": "Your colleague says, 'I am not sure I am ready to change. I might want to think about it.'",
                "question": "Which verse shows Christ taking the initiative and inviting a response?",
                "options": [
                    {"verse": "B10", "correct": True, "feedback": "Right. Revelation pictures Christ standing at the door and knocking, inviting anyone who hears to open the door and share a meal with him. He takes the first step and waits for a response."},
                    {"verse": "B9", "correct": False, "feedback": "B9 says to receive Christ and believe in his name. It is true, but B10 shows Christ's initiative more vividly."},
                    {"verse": "A4", "correct": False, "feedback": "A4 is about love and obedience. It is not the best verse for his hesitation."},
                    {"verse": "D2", "correct": False, "feedback": "D2 is about the cost of following Christ. It is true, but it may sound like a burden before he has heard the invitation."},
                ],
            },
            {
                "situation": "He asks, 'So where does this mission start? Do I have to go overseas?'",
                "question": "Which verse speaks of witnesses in expanding circles by the Spirit's power?",
                "options": [
                    {"verse": "D11", "correct": True, "feedback": "Right. Jesus says the Spirit will give power to be witnesses in Jerusalem, Judea, Samaria, and to the end of the earth. Witness starts where you are and reaches outward."},
                    {"verse": "D12", "correct": False, "feedback": "D12 is the Great Commission to all nations. It is true, but D11 names the expanding circles and the Spirit's power for witness."},
                    {"verse": "A11", "correct": False, "feedback": "A11 is about following Christ and being made a fisher of men. It is true, but D11 directly answers his question about where witness starts and how far it reaches."},
                    {"verse": "E12", "correct": False, "feedback": "E12 is about good works that give glory to God. It is true, but it does not answer his question about mission."},
                ],
            },
        ],
    },
    {
        "id": "s12",
        "title": "Why Keep Going?",
        "description": "A Sunday school teacher has served for years with little visible fruit. She tells you, 'I think I'm done. Nothing I do matters.'",
        "steps": [
            {
                "situation": "She says, 'I have taught for years and I have nothing to show for it.'",
                "question": "Which verse grounds persevering work in the resurrection and says labor in the Lord is not in vain?",
                "options": [
                    {"verse": "D5", "correct": True, "feedback": "Right. Because Christ is risen, Paul says our labor in the Lord is not in vain. He calls believers to be steadfast and always abounding in it."},
                    {"verse": "E11", "correct": False, "feedback": "E11 also speaks to not growing weary in doing good. It is a strong verse, but D5 directly grounds the value of her work in the resurrection."},
                    {"verse": "D6", "correct": False, "feedback": "D6 calls her to consider Jesus' endurance. It is helpful, but D5 directly answers her question about fruitfulness."},
                    {"verse": "D7", "correct": False, "feedback": "D7 shows Christ's pattern of service. It is true, but D5 speaks directly to the value of labor in the Lord."},
                ],
            },
            {
                "situation": "She says, 'Some parents even complained about my class. I am tired of people fighting me.'",
                "question": "Which verse points her to Jesus' own endurance as the answer to faintheartedness?",
                "options": [
                    {"verse": "D6", "correct": True, "feedback": "Right. Hebrews says to consider him who endured hostility from sinners, so that you may not grow weary or fainthearted. Jesus' endurance steadies her."},
                    {"verse": "D5", "correct": False, "feedback": "D5 speaks of steadfastness and labor in the Lord. It is true, but D6 directly names considering Jesus' endurance so she will not grow fainthearted."},
                    {"verse": "C3", "correct": False, "feedback": "C3 promises God's presence and help. It is a comfort, but D6 directs her to consider Jesus' endurance."},
                    {"verse": "C4", "correct": False, "feedback": "C4 is about strength through Christ in all circumstances. It is true, but D6 more directly names his example of endurance."},
                ],
            },
            {
                "situation": "She says, 'I still feel tired. Is it wrong to want the work to matter?'",
                "question": "Which verse encourages not growing weary in doing good because a harvest comes in due season?",
                "options": [
                    {"verse": "E11", "correct": True, "feedback": "Right. Paul says not to grow weary in doing good, for in due season we will reap if we do not give up. God promises a harvest at the right time."},
                    {"verse": "E12", "correct": False, "feedback": "E12 says good works should point people to God. It is true, but E11 directly addresses her weariness and the hope of a harvest."},
                    {"verse": "D7", "correct": False, "feedback": "D7 is about serving others. It is true, but E11 directly answers her weariness."},
                    {"verse": "C5", "correct": False, "feedback": "C5 is about God's mercies every morning. It is a comfort, but E11 directly speaks of doing good and reaping in due season."},
                ],
            },
        ],
    },
]
