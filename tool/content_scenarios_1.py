# Scenario walkthroughs, part 1 (s1-s4).
SCENARIOS_1 = [
    {
        "id": "s1",
        "title": "The 2 A.M. Worrier",
        "description": "Your friend has surgery in the morning. She texts you late at night: 'I can't turn my brain off.' Walk through the night with her.",
        "steps": [
            {
                "situation": "She says, 'I know God is strong. But how do I even pray right now? I just keep going over the same fears.'",
                "question": "Which verse best tells her what to do with the anxiety tonight?",
                "options": [
                    {"verse": "A8", "correct": True, "feedback": "Right. Paul speaks directly to anxious believers: pray about everything with thanksgiving, and God's peace will stand guard over her heart and mind. It gives her an action and a promise."},
                    {"verse": "A7", "correct": False, "feedback": "A7 is about abiding in Christ and answered prayer. It is true, but it does not address anxiety or give her a pattern for prayer tonight."},
                    {"verse": "C3", "correct": False, "feedback": "C3 is a strong comfort: God is with her and will uphold her. Keep it for later. It does not tell her what to do with her racing mind right now."},
                    {"verse": "D5", "correct": False, "feedback": "D5 is about steadfastness in the Lord's work. It does not fit her immediate need for help with anxiety."},
                ],
            },
            {
                "situation": "The next morning she says, 'I feel ashamed that I am still anxious. Does God even care about small fears like mine?'",
                "question": "Which verse most directly answers her question about God's care?",
                "options": [
                    {"verse": "C8", "correct": True, "feedback": "Right. Peter says to cast all your anxieties on him because he cares for you. The reason for casting is God's personal care, and 'all' includes small fears."},
                    {"verse": "C7", "correct": False, "feedback": "C7 promises peace to the mind stayed on God. It is a good next step, but it does not answer her question about whether God cares."},
                    {"verse": "E3", "correct": False, "feedback": "E3 is about humility and looking out for others' interests. It is not about God's care for her fears."},
                    {"verse": "C6", "correct": False, "feedback": "C6 says God does not lie or change his mind. True, but it does not speak to his compassion for her anxiety."},
                ],
            },
            {
                "situation": "She asks, 'How do I stop my mind from running at night? I want to think about something steadier.'",
                "question": "Which verse best speaks of a mind kept steady by trust in God?",
                "options": [
                    {"verse": "C7", "correct": True, "feedback": "Right. Isaiah says God keeps in perfect peace the one whose mind is stayed on him, because he trusts in him. It gives her a picture of a mind resting on God."},
                    {"verse": "A8", "correct": False, "feedback": "A8 led her to pray, which is good. But this question is about where her thoughts rest, and C7 speaks more directly to a mind stayed on God."},
                    {"verse": "C11", "correct": False, "feedback": "C11 is about Christ's help in temptation. Night fears are not the same as temptation, and the verse does not address her thought life."},
                    {"verse": "C5", "correct": False, "feedback": "C5 speaks of God's mercy each morning. It is a lovely morning truth, but it does not tell her how to steady her mind at night."},
                ],
            },
        ],
    },
    {
        "id": "s2",
        "title": "I'm a Good Person",
        "description": "A coworker tells you at lunch: 'I try to be a decent person. I think God will accept me because my good deeds outweigh my bad ones.' How do you walk through the gospel with him?",
        "steps": [
            {
                "situation": "He asks, 'Do you really think I am a sinner like everyone else? I am not a bad person.'",
                "question": "Which verse best starts with the problem of sin?",
                "options": [
                    {"verse": "B1", "correct": True, "feedback": "Right. Paul says all have sinned and fall short of the glory of God. It answers his question directly and begins with common ground before the remedy."},
                    {"verse": "B7", "correct": False, "feedback": "B7 jumps to salvation by grace through faith. That is the good news he needs, but you have not yet shown him why he needs it."},
                    {"verse": "E12", "correct": False, "feedback": "E12 is about good works that give glory to God. It is a true verse, but it does not answer his question about sin."},
                    {"verse": "D1", "correct": False, "feedback": "D1 tells people to seek first God's kingdom. It calls for a response, but it assumes he already knows why he needs a Savior."},
                ],
            },
            {
                "situation": "He says, 'But my flaws are small compared to other people. I'm not a murderer.'",
                "question": "Which verse best shows that going our own way is the problem for everyone, not just for 'bad' people?",
                "options": [
                    {"verse": "B2", "correct": True, "feedback": "Right. Isaiah pictures all people as sheep who wander and turn to their own way. That describes 'decent' people too, and it points to the servant who carries the guilt."},
                    {"verse": "B4", "correct": False, "feedback": "B4 says people die once and then face judgment. It is true, but it does not answer his comparison with worse sinners."},
                    {"verse": "E7", "correct": False, "feedback": "E7 is about honesty and truth-telling. It is a good verse, but not the best for this moment."},
                    {"verse": "D5", "correct": False, "feedback": "D5 is about being steadfast in the Lord's work. It does not address his sense that his sins are small."},
                ],
            },
            {
                "situation": "He says, 'So how does anyone get right with God? I still feel like my good deeds should count for something.'",
                "question": "Which verse most clearly answers how a person is saved?",
                "options": [
                    {"verse": "B7", "correct": True, "feedback": "Right. Paul says salvation is by grace through faith, God's gift, not a result of works, so that no one may boast. It meets his trust in good deeds."},
                    {"verse": "B9", "correct": False, "feedback": "B9 says we must receive Christ. It is the next step in the conversation, but B7 best answers his question about works."},
                    {"verse": "B3", "correct": False, "feedback": "B3 speaks of sin's wage and God's gift. It is close, but B7 directly addresses the idea of earning salvation by works."},
                    {"verse": "E11", "correct": False, "feedback": "E11 tells believers to keep doing good. It is for those already saved and does not answer how a person gets right with God."},
                ],
            },
            {
                "situation": "He asks, 'What do I need to do, then?'",
                "question": "Which verse best invites him to respond to Christ?",
                "options": [
                    {"verse": "B9", "correct": True, "feedback": "Right. John says that to all who receive Christ, who believe in his name, he gives the right to become children of God. It makes the call clear: receive him by faith."},
                    {"verse": "B10", "correct": False, "feedback": "B10 is a warm picture of Christ knocking. But in context it is addressed to a lukewarm church, so it is better as a picture than as the main call to an unbeliever."},
                    {"verse": "A12", "correct": False, "feedback": "A12 says Paul is not ashamed of the gospel. It is a strong verse, but it does not tell him how to receive Christ."},
                    {"verse": "C10", "correct": False, "feedback": "C10 speaks of God's provision for his children. It does not tell him how to receive Christ."},
                ],
            },
        ],
    },
    {
        "id": "s3",
        "title": "The Tired Volunteer",
        "description": "A woman who serves at church tells you, 'I worry that God loves me less when I miss a week of serving.' Walk with her through grace, renewal, and purpose.",
        "steps": [
            {
                "situation": "She says, 'I serve because I'm afraid God will be disappointed if I stop. How can I know he still accepts me?'",
                "question": "Which verse best gives the basis of her acceptance before God?",
                "options": [
                    {"verse": "B7", "correct": True, "feedback": "Right. Salvation is by grace through faith, not by works. Her acceptance rests on God's gift, so missing a week of serving cannot undo it."},
                    {"verse": "D7", "correct": False, "feedback": "D7 shows Christ's pattern of service, which is a good model. It does not answer how she is accepted by God."},
                    {"verse": "E11", "correct": False, "feedback": "E11 tells believers not to grow weary in doing good. It is true, but it could deepen her fear that her service earns God's love."},
                    {"verse": "A3", "correct": False, "feedback": "A3 calls for whole-life worship, which is true. But she is asking about acceptance, not about commitment."},
                ],
            },
            {
                "situation": "She asks, 'Then how does God change me, if not by pushing myself to work harder?'",
                "question": "Which verse speaks of God's work of renewal in her?",
                "options": [
                    {"verse": "B8", "correct": True, "feedback": "Right. Paul says God saved us by his mercy, not our works, through the washing of regeneration and renewal of the Holy Spirit. Change is God's work in her."},
                    {"verse": "D2", "correct": False, "feedback": "D2 speaks of denying self and taking up a cross. It is a real part of discipleship, but B8 answers her question about how God renews her."},
                    {"verse": "C4", "correct": False, "feedback": "C4 is about strength in all circumstances. It is close, but B8 speaks more directly of the Holy Spirit's renewal."},
                    {"verse": "B9", "correct": False, "feedback": "B9 is about receiving Christ and becoming God's child. It is a foundation, but not the answer about growth and renewal."},
                ],
            },
            {
                "situation": "She asks, 'So what are my good works for, if not to earn God's love?'",
                "question": "Which verse best gives the purpose of visible good works?",
                "options": [
                    {"verse": "E12", "correct": True, "feedback": "Right. Jesus says to let your light shine so that people may see your good works and give glory to your Father in heaven. Works point away from us and toward God."},
                    {"verse": "E11", "correct": False, "feedback": "E11 encourages us not to grow weary in doing good. It is true, but it does not state the purpose as clearly as E12."},
                    {"verse": "D7", "correct": False, "feedback": "D7 shows that greatness is measured by service. It is lovely, but it does not answer her purpose question."},
                    {"verse": "E2", "correct": False, "feedback": "E2 says love must be shown in deed and truth. It is true, but it speaks about the manner of love, not the purpose of good works."},
                ],
            },
        ],
    },
    {
        "id": "s4",
        "title": "The Friend Who Stopped Coming",
        "description": "A friend who used to join your small group has not come for months. He says, 'I can follow Jesus on my own.' What do you say, and how do you say it?",
        "steps": [
            {
                "situation": "He says, 'I can be a Christian on my own, without a church. I don't need a group to follow God.'",
                "question": "Which verse best shows God's command about gathering together?",
                "options": [
                    {"verse": "A10", "correct": True, "feedback": "Right. Hebrews says not to neglect meeting together and calls believers to encourage one another all the more as the Day approaches. Gathering is a clear command."},
                    {"verse": "A9", "correct": False, "feedback": "A9 is a promise of Christ's presence when his people gather. It is a reason to gather, but A10 gives the direct command not to stop meeting."},
                    {"verse": "A4", "correct": False, "feedback": "A4 ties love for Christ to keeping his commands. That is true, but it does not name the command about gathering."},
                    {"verse": "D3", "correct": False, "feedback": "D3 warns against loving the world. It is not the best fit for his question about going it alone."},
                ],
            },
            {
                "situation": "He softens and says, 'I just don't think I need other people to feel close to God. Why are we together in the first place?'",
                "question": "Which verse best shows God's design for his people to meet, and his presence with them?",
                "options": [
                    {"verse": "A9", "correct": True, "feedback": "Right. In the context of his gathered people, Jesus says, 'Where two or three are gathered in my name, there am I among them.' Christ himself meets his gathered people."},
                    {"verse": "C1", "correct": False, "feedback": "C1 says the church is God's temple and the Spirit dwells in them. That is a strong truth, but A9 directly speaks of Christ's presence with gathered believers."},
                    {"verse": "E1", "correct": False, "feedback": "E1 is Jesus' command to love one another. It is true, but A9 speaks more directly to his question about why believers meet."},
                    {"verse": "A7", "correct": False, "feedback": "A7 is about prayer and abiding in Christ. It is not about the gathering of his people."},
                ],
            },
            {
                "situation": "He asks, 'What should I even do, then? I don't have much to offer.'",
                "question": "Which verse best shows that love in the church family is outward and practical?",
                "options": [
                    {"verse": "E2", "correct": True, "feedback": "Right. John says to love not in word or talk but in deed and in truth. He does not need to bring great things; he can receive love and offer simple, concrete care."},
                    {"verse": "E1", "correct": False, "feedback": "E1 is the command to love one another. It is true, but E2 more directly answers his practical question about what to do."},
                    {"verse": "E3", "correct": False, "feedback": "E3 is about putting others first. It is a good attitude, but it does not answer his question as directly as E2."},
                    {"verse": "A11", "correct": False, "feedback": "A11 is about following Christ and being made a fisher of men. It is a good verse, but E2 more directly answers his question about showing love in deeds."},
                ],
            },
        ],
    },
]
