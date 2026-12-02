// Quiz questions for the Off-Market program. Each question has one correct
// answer and three wrong ones, usually the opposite or a common mistake.

class QuizQ {
  final String prompt;
  final String correct;
  final List<String> wrong; // exactly 3
  final String explain;
  const QuizQ(this.prompt, this.correct, this.wrong, this.explain);
}

class QuizSet {
  final String id;
  final String title;
  final int tab; // index of the matching Off-Market tab
  final List<QuizQ> questions;
  const QuizSet(this.id, this.title, this.tab, this.questions);
}

const quizSets = [
  QuizSet('start', 'The big idea', 0, [
    QuizQ('What is the one rule the whole program runs on?', 'Never fake the life', [
      'Always show your best side, even if you have to stage it',
      'Post as often as possible so people see you',
      'Keep your real life private until the first date',
    ], "Every post, conversation and plan should be something you'd actually do anyway."),
    QuizQ('What does the program have you spend most of your effort on?', 'Building the life itself', [
      'Perfecting your opening lines',
      'Growing your follower count',
      'Going out to bars more often',
    ], 'Most effort goes into the life, a little into letting people see it, and a small amount into invitations.'),
    QuizQ('How are you meant to meet women in this program?', 'Through your real life, where they get to know you first', [
      'By approaching as many strangers as possible',
      'Mostly through dating apps',
      'At bars and clubs on weekends',
    ], 'The idea is to let women who share your values come to know you before you ask them out.'),
    QuizQ('How many engines does the program run on?', 'Four: foundations, social engine, visibility, invitations', [
      'One: confidence',
      'Two: looks and money',
      'Six: one for each day you go out',
    ], 'The four engines run in that order of priority.'),
    QuizQ('Which engine comes first in priority?', 'Foundations', [
      'Invitations',
      'Visibility',
      'Social media growth',
    ], 'The daily habits come first, because everything else rests on them.'),
    QuizQ('How long is the program?', '12 weeks, in three phases of four', [
      '30 days, all at once',
      'One weekend bootcamp',
      'A full year before you ask anyone out',
    ], 'Build the base, get known, then start inviting.'),
    QuizQ('What role does sobriety play?', 'It keeps you sharp and makes you the dependable one in any group', [
      "It's optional and doesn't affect anything",
      'It means you should avoid all social events',
      'You should hide it so you fit in',
    ], 'Sobriety is part of the foundation, not a reason to stay home.'),
    QuizQ("What's the bar-and-app model's main problem, according to the program?", 'It asks you to sell yourself to strangers in bad conditions', [
      "It's too slow and needs more effort",
      "It's the best way to meet values-aligned women",
      'It works fine if you drink enough',
    ], 'The program flips this: build a life, let people see it, then invite.'),
  ]),
  QuizSet('foundations', 'Foundations', 1, [
    QuizQ('Why do daily habits matter more than lines or tactics?', 'Attraction is mostly a read of how you live: energy, steadiness and direction', [
      'Women judge mostly on what you say in the first minute',
      'Habits only matter for your health, not for meeting people',
      'Good lines can cover for a messy life',
    ], 'Energy, steadiness and direction come from daily habits.'),
    QuizQ("What's the point of a fixed wake time?", 'It steadies sleep, energy and mood, and the other habits build on it', [
      "It doesn't matter as long as you get enough sleep",
      'Sleeping in on weekends helps you recover',
      'It mainly helps you get more done at work',
    ], "It's the anchor habit."),
    QuizQ('How many daily non-negotiables should you pick?', 'Four, and keep them for 12 weeks', [
      'As many as you can think of',
      'None. Just go with the flow',
      'A new set every week',
    ], 'Four habits kept consistently beat ten habits dropped by week two.'),
    QuizQ('How often does the program say to train?', '4 times a week, plus a daily walk', [
      'Once a month',
      'Twice a day, every day',
      'Only when you have a date coming up',
    ], 'Consistent training builds the physical confidence people notice.'),
    QuizQ('Why have a go-to non-alcoholic drink order?', 'So you can stay social and sober without awkwardness', [
      'So you can avoid going out at all',
      'To hide that you are sober',
      "It isn't needed if you skip social events",
    ], 'Soda and lime or an NA beer lets you be in the room without drinking.'),
    QuizQ('How many good everyday outfits should you have?', 'About five that fit well', [
      'One outfit worn every day',
      'Thirty, so you never repeat',
      "Clothes don't matter",
    ], 'A small, well-fitting wardrobe covers first impressions in person and in photos.'),
    QuizQ('Why keep your home clean and guest-ready?', 'So you can say yes to hosting anytime', [
      'So you never have to leave it',
      "It doesn't matter if you always go out",
      'Only to impress a date once',
    ], 'Hosting is a big part of the social engine.'),
    QuizQ('Why does one real conversation a day matter?', 'Social skill is a muscle, and daily reps make talking to anyone feel normal', [
      'It wastes time you could spend on yourself',
      'You should save your conversations for women only',
      'Talking more makes you seem needy',
    ], 'Small daily reps make bigger conversations easier.'),
    QuizQ('What builds confidence that holds up?', "Keeping promises to yourself, so it rests on what you've actually done", [
      'Repeating affirmations without changing anything',
      'Getting compliments from strangers',
      'Pretending until people believe it',
    ], 'Real confidence is earned by keeping your word to yourself.'),
  ]),
  QuizSet('social', 'Social engine', 2, [
    QuizQ('How should you treat your three weekly regulars?', 'Same day, same time, every week', [
      'Try a new place every week to meet more people',
      'Go whenever you feel like it',
      'Go once, and only return if you met someone',
    ], 'Showing up consistently is the whole trick.'),
    QuizQ("What's the mere-exposure effect?", 'People tend to like whoever they see often', [
      'People get tired of you if they see you too often',
      'First impressions can never be changed',
      'People only remember loud strangers',
    ], "Each time you show up, you're a little less of a stranger."),
    QuizQ('How many names should you learn per visit?', 'Three, and use them next time', [
      "None, so you don't come on too strong",
      "Only the names of women you're interested in",
      'As many as possible, even if you forget them',
    ], 'Using names next time makes people feel known.'),
    QuizQ('How do you get known fast at a regular?', 'Help out: set up, bring snacks, organize', [
      'Stand in the back and observe',
      'Show up late and leave early',
      'Only talk to the most popular person there',
    ], 'People who pitch in get known fast.'),
    QuizQ('Which mix of regulars does the program suggest?', 'One active, one purpose-driven, one social or creative', [
      'Three bars on different nights',
      'Three gyms',
      'Only online groups',
    ], 'Different kinds of places bring different people into your life.'),
    QuizQ('When do you start hosting?', 'From week 5, once a month', [
      'Week 1, every night',
      'Never. Only attend other people\'s events',
      'Only after you have a girlfriend',
    ], 'Phase 2 is about getting known, and hosting is a big part of it.'),
    QuizQ('Who should you invite to your events?', 'Guys and women, and tell everyone to bring a friend', [
      "Only women you're interested in",
      'Only your closest friends, no plus-ones',
      'Strangers from the internet',
    ], '"Bring a friend" is how friends of friends meet you.'),
    QuizQ('What should you tell 3–5 trusted friends?', "That you're open to meeting someone, and what you value", [
      'Nothing. Keep it secret',
      'That you only want to meet models',
      'To set you up with anyone available',
    ], 'Many good relationships start through people we already know.'),
    QuizQ('Why do friendships form at weekly regulars?', 'They give you many hours together and regular contact', [
      'Because people there are lonely',
      'Because you only need one meeting',
      "They don't; regulars are only for exercise",
    ], 'Time and repeated contact are what build friendships.'),
  ]),
  QuizSet('visibility', 'Visibility', 3, [
    QuizQ('How much time does the weekly visibility routine take?', 'About 20 minutes, on Sunday', [
      'An hour every day',
      'None. Post only when inspired',
      'A full weekend once a month',
    ], 'Pick photos, post, then reply and follow back.'),
    QuizQ('Which of these belongs in your posts?', 'You with friends and groups', [
      'Gym-mirror flexing',
      'Venting and political fights',
      'Flashing money or cars',
    ], 'Share doing things, friends, progress and community.'),
    QuizQ('What kind of profile photo should you use?', 'A clear, smiling, recent photo with your face visible', [
      'A group photo where it is hard to tell which one is you',
      'A photo in sunglasses from five years ago',
      'A picture of your car',
    ], 'People want to see who they would be meeting.'),
    QuizQ('Who should you connect with on social?', "People you've met in person", [
      'As many random strangers as possible',
      'Only influencers',
      'Nobody. Keep it private',
    ], 'The profile supports your real-life circle, not a stranger audience.'),
    QuizQ('Why does an honest profile help an invitation?', "It answers \"who is this guy?\" before she asks, so saying yes feels less risky", [
      'It replaces the need to ever invite anyone',
      'It makes you look more impressive than you are',
      "It doesn't help; profiles don't matter",
    ], 'Most people look someone up before saying yes to a plan.'),
    QuizQ('What should you do with old party-era posts?', 'Clear them out', [
      'Pin them to the top',
      'Post more like them',
      'Leave them; nobody scrolls back',
    ], "They don't match the life you're showing now."),
    QuizQ('How should you respond when a woman replies to a story?', 'Be friendly and ask a question back, like chatting at a party', [
      'Ignore it so you seem busy',
      'Ask her out in your very first reply',
      'Send a long message about yourself',
    ], 'If it flows for a few messages, invite her.'),
    QuizQ('How should you use open-loop hooks in posts?', 'To start an honest conversation, then close the loop', [
      'Never close the loop, to keep her hanging',
      'Make up stories that never happened',
      'Use them in every message to control the conversation',
    ], 'A loop you never close starts to feel like a tactic.'),
    QuizQ('How does a full, honest profile act as a filter?', 'Women who like that life lean in, and the others move on', [
      'It attracts everyone equally',
      'It scares everyone away',
      "It doesn't filter at all",
    ], 'Showing your real life draws people who want that life.'),
  ]),
  QuizSet('invitations', 'Invitations', 4, [
    QuizQ("What's the invitation formula?", "Something you're doing + a specific time + an easy out", [
      'Keep it vague: "We should hang out sometime"',
      'A big special plan + persistence until she says yes',
      'Wait for her to ask you first',
    ], 'A specific plan is easy to say yes to.'),
    QuizQ('What do you do if she gives a vague answer?', 'Take it as a no, stay friendly and move on', [
      'Keep asking until you get a clear yes',
      'Stop going to that regular spot',
      'Ask her friends what she meant',
    ], 'Ask once. A no or a vague answer means no.'),
    QuizQ('Why include an easy out?', 'It takes the pressure off, so her answer is honest', [
      'So you have an excuse to cancel',
      "It makes you look like you don't care",
      "It isn't needed if you're confident",
    ], 'Low pressure gets you real answers.'),
    QuizQ('Why invite her to something you were already doing?', 'It shows your real life and keeps you from seeming needy', [
      'So you can bail if she says no',
      "So it's cheaper",
      'It looks more impressive than a real date',
    ], 'The plan happens either way, which takes the weight off her answer.'),
    QuizQ('After one or two group hangs, what comes next?', 'Ask her out one-on-one so your intent is clear', [
      'Keep it group-only for months',
      'Wait for her to make the first move',
      'Tell her friends you like her',
    ], "Don't hide your intent for weeks."),
    QuizQ('Which values-filter question checks for drama?', 'How does she treat servers, friends and exes?', [
      'How many followers does she have?',
      'What car does she drive?',
      'How much does she drink?',
    ], 'You are listening for kindness and accountability.'),
    QuizQ('What should you listen for when she reacts to your sobriety?', 'Respect, not pressure to drink', [
      'Whether she will drink for both of you',
      "Nothing. It's not worth noticing",
      'Whether she thinks it is boring',
    ], 'A partner should respect your standards.'),
    QuizQ('When should you say whether you want something serious or casual?', 'Early', [
      'Never',
      'After a year together',
      'Only if she asks directly',
    ], 'Being honest early saves both of you time.'),
    QuizQ('After a good date, when should you follow up?', 'Within 24 hours, with a specific next plan', [
      'Wait a week so you seem busy',
      'Never. Let her reach out',
      'Only if she texts first',
    ], 'A quick, specific follow-up shows real interest.'),
    QuizQ('Why keep your regulars comfortable when inviting?', "So you can still show up there if it doesn't work out", [
      'So she feels pressured to say yes',
      'It does not matter if things get awkward',
      'So you can ask everyone there out',
    ], 'Your social life should survive a no.'),
  ]),
  QuizSet('roadmap', '12-week roadmap', 5, [
    QuizQ('What is Phase 1 called?', 'Build the base (weeks 1–4)', [
      'Invite (weeks 1–4)',
      'Get known (weeks 1–4)',
      'Party (weeks 1–4)',
    ], 'You start with habits, regulars and profile setup.'),
    QuizQ('What is Phase 2 called?', 'Get known (weeks 5–8)', [
      'Build the base (weeks 5–8)',
      'Rest (weeks 5–8)',
      'Date as much as possible (weeks 5–8)',
    ], 'Volunteering, hosting and connecting.'),
    QuizQ('What is Phase 3 called?', 'Invite (weeks 9–12)', [
      'Build the base (weeks 9–12)',
      'Quit (weeks 9–12)',
      'Go back to apps (weeks 9–12)',
    ], 'This is when one-on-one invitations begin.'),
    QuizQ('What happens in week 1?', 'Pick your non-negotiables and go to the first of each regular', [
      'Ask out the first woman you meet',
      'Host a big party',
      'Spend the week planning without acting',
    ], 'Start the habits and show up.'),
    QuizQ('When do you do the profile setup?', 'Week 2', [
      'Week 12',
      'Before you build any habits',
      'Never',
    ], 'Week 2, alongside the haircut and wardrobe reset.'),
    QuizQ('When do you host your first small event?', 'Week 6', [
      'Week 1',
      'Week 12',
      'Only after your first date',
    ], 'You have a few weeks of regulars behind you by then.'),
    QuizQ('When do you make your first one-on-one invitation?', 'Week 9', [
      'Week 1',
      'Week 3',
      'Never; let her ask',
    ], 'After weeks of being known, the ask feels natural.'),
    QuizQ('What happens in week 4?', "First weekly review: keep what works, swap a regular you dread", [
      'Quit the program if nothing has happened',
      'Double every habit',
      'Delete your profile',
    ], 'Adjust early so you can keep going.'),
    QuizQ('What do you do in week 12?', 'Full review, then set your next 12 weeks', [
      'Stop all the habits',
      'Celebrate and go back to old routines',
      'Start over from scratch with no review',
    ], 'The program is meant to keep going.'),
  ]),
  QuizSet('scorecard', 'Scorecard', 6, [
    QuizQ('What should you track on the scorecard?', 'Effort: showing up, names, conversations, invitations', [
      'Outcomes: how many women said yes',
      'Followers and likes',
      'Nothing. Tracking makes it feel forced',
    ], 'You control showing up, not who says yes.'),
    QuizQ('When do you fill in the scorecard?', 'Every Sunday', [
      'Once at the end of 12 weeks',
      'Only after a good week',
      'Every hour',
    ], 'It pairs with the Sunday visibility routine.'),
    QuizQ("What's the weekly target for non-negotiables?", '6 of 7 days', [
      '1 of 7 days',
      'Only weekdays',
      'Perfect 7 of 7 or the week is a fail',
    ], 'High consistency, with room for one off day.'),
    QuizQ('How many regulars should you attend each week?', '3', [
      '0',
      '10',
      'Only when you feel like it',
    ], 'One visit to each of your three regulars.'),
    QuizQ('How many new names should you aim to learn each week?', '5 or more', [
      'None',
      'Exactly one',
      '100',
    ], 'Three per visit adds up fast.'),
    QuizQ('How many real conversations should you aim for each week?', '7 or more', [
      'One a month',
      'None. Texting counts instead',
      'Only with women',
    ], 'About one a day.'),
    QuizQ('When do invitations start counting on the scorecard?', 'From week 8', [
      'Week 1',
      'Never',
      'Week 12 only',
    ], 'Phase 2 ends with group invitations.'),
    QuizQ('Which is one of the review questions?', 'Where did I feel most like myself?', [
      'How can I look more impressive than I am?',
      'Who rejected me this week?',
      'How many likes did I get?',
    ], 'The questions look for what to keep and what to drop.'),
  ]),
  QuizSet('videos', 'Videos', 7, [
    QuizQ('How should you use the masterclass videos?', 'Alongside the program, not instead of it', [
      'Instead of the program',
      'Binge them all before starting anything',
      'Ignore the program once you watch them',
    ], 'They supplement the habits and actions.'),
    QuizQ('Which video fits Foundations in weeks 1–4?', 'Unshakable confidence & masculine energy', [
      'How to be a masterful lover',
      'Escape the friend zone',
      'How to date online',
    ], 'Watch it while you build your daily habits.'),
    QuizQ('Where does real confidence come from, per the notes?', 'Keeping the daily habits', [
      'Watching a 2-hour video',
      'Reprogramming your mind on autopilot',
      'Faking it until people believe it',
    ], 'Ignore the "autopilot" claims.'),
    QuizQ('Why watch the online dating class if you skip apps?', 'Its photo and bio tips help your profile setup', [
      'To go back on dating apps',
      'To learn how to swipe faster',
      "There's no reason to watch it",
    ], 'It fits week 2.'),
    QuizQ('When should you watch "Escape the friend zone"?', 'Weeks 8–9, before your first one-on-one ask', [
      'Week 1',
      'After a breakup',
      'Never',
    ], 'It helps you move from familiar to romantic clearly.'),
    QuizQ('When does "How to be a masterful lover" fit?', "Later, once you're dating someone", [
      'Week 1, before anything else',
      'Before your first conversation at a regular',
      'Instead of the Invitations tab',
    ], "It's not about meeting people."),
    QuizQ('What should you expect from the free "book a call" offer?', 'A pitch for paid coaching', [
      'A completely free coaching program',
      'A guaranteed girlfriend',
      'Nothing at all',
    ], "Go in knowing what you want, and don't decide on the call."),
    QuizQ('How should you treat hype claims like "biological level" in the videos?', 'Skip the hype and keep the ideas you can use', [
      'Take them literally',
      'Stop watching at the first claim',
      'Repeat them to women you meet',
    ], 'Pull out the useful one or two ideas.'),
  ]),
  QuizSet('course', 'Relationships course', 8, [
    QuizQ('Which plan is most likely to actually happen?', '"Thursday at 6, the coffee place on Main"', [
      '"We should hang out sometime"',
      '"Let me know when you\'re free"',
      '"Maybe coffee one of these days?"',
    ], 'Specific, easy plans are easy to say yes to and easy to keep.'),
    QuizQ('She cancels twice without offering another time. What does it usually mean?', 'A polite no, so stay friendly and step back', [
      'Keep asking until she says yes',
      'She is testing you, so push harder',
      'Stop speaking to her at your regulars',
    ], 'Interest shows up as effort, like offering a new time.'),
    QuizQ('What is the best kind of compliment when flirting?', 'A specific one about a choice she made', [
      'A comment about her body',
      'The same line you use on everyone',
      'None, because compliments look weak',
    ], 'Notice something she chose, then ask about it.'),
    QuizQ('What makes the easiest conversation opener?', 'Something you both share in the moment', [
      'A memorized pickup line',
      'A joke at her expense',
      'Telling her your accomplishments first',
    ], 'The place, the event or the task gives you a natural start.'),
    QuizQ('How should you read body language?', 'Look for several signs together and changes over time', [
      'Trust any single gesture, like crossed arms',
      'Ignore it completely',
      'Treat a smile as a yes',
    ], 'One gesture means little; clusters tell you more.'),
    QuizQ('Where does confidence that holds up come from?', 'Keeping promises to yourself', [
      'Acting like you never feel nervous',
      'Looking more successful than you are',
      'Getting approval from strangers',
    ], 'It rests on evidence of what you have done.'),
    QuizQ('You think she might be interested. What should you do?', 'Make a clear, easy invitation and accept her answer', [
      'Assume the signals mean yes',
      'Wait for her to ask you out',
      'Hint for weeks without asking',
    ], 'Signals are hints, not permission. Her answer is what counts.'),
    QuizQ('When is the best time to ask for her number?', 'When there is a plan to send her details about', [
      'Right after saying hello',
      'Only at the end of the night at a bar',
      'Never, just wait to run into her',
    ], 'A number tied to a real plan has somewhere to go.'),
    QuizQ('What does "building real value" mean here?', 'A life with direction, trust and kindness', [
      'Flashing money and acting aloof',
      'Winning status games',
      'Pretending not to care',
    ], 'Status games attract people who play status games.'),
    QuizQ('What helps most after a breakup?', 'Keeping your routine and regulars, and muting her socials', [
      'Checking her profile every day',
      'Jumping straight into dating to forget',
      'Staying home and avoiding everyone',
    ], 'Your habits give you structure while it hurts.'),
  ]),
  QuizSet('m_read', 'Reading people', -1, [
    QuizQ('What is the most honest signal of interest?', 'Effort: starting conversations, asking back, proposing plans, showing up', [
      'Lots of emojis and “haha”',
      'How fast they reply to one message',
      'Whether they say “we should hang out”',
    ], 'Words are cheap; effort costs time.'),
    QuizQ('Who is more interested: short texts with a plan, or warm texts with no plan?', 'Short texts that propose a plan', [
      'Warm texts with no plan',
      'They are exactly the same',
      'Neither; texting tells you nothing',
    ], 'Proposing a time is investment. Warm words alone are not.'),
    QuizQ('She takes a day to reply once. What should you do?', 'Treat it as noise and look at the pattern over weeks', [
      'Ask if she is mad at you',
      'Send two more messages to keep it going',
      'Decide she has lost interest',
    ], 'One moment is noise; a pattern is information.'),
    QuizQ('What counts as a real pattern?', 'Three or four signs pointing the same way over a few weeks', [
      'One late reply',
      'A single dry conversation',
      'Your gut feeling in the moment',
    ], 'Judge the trend, not the latest message.'),
    QuizQ('In person, what usually signals comfort?', 'A cluster: facing you, asking follow-ups, staying longer than planned', [
      'Crossed arms alone',
      'One glance in your direction',
      'Being polite to everyone',
    ], 'Clusters and changes over time beat single gestures.'),
    QuizQ('You think she is interested. Does that mean touch is welcome?', 'No. Interest is never permission; contact should be clearly welcome, and asking is fine', [
      'Yes, signals are enough',
      'Yes, if she laughed at your joke',
      'Only if her friends say so',
    ], 'Signals are hints, never permission.'),
    QuizQ('What does keeping your phone out of sight say?', '“I’m interested in you, you have my attention”', [
      '“I’m too busy for this”',
      'Nothing; people don’t notice',
      '“I’m nervous”',
    ], 'People read your signals as much as you read theirs.'),
    QuizQ('You feel nervous in a conversation. What helps?', 'Saying so lightly; honesty is disarming', [
      'Hiding it by acting aloof',
      'Leaving immediately',
      'Talking faster to fill the silence',
    ], 'A relaxed admission takes the pressure off both of you.'),
  ]),
  QuizSet('m_plans', 'From texting to real life', -1, [
    QuizQ('What is texting for, in this course?', 'A little banter and logistics on the way to meeting in person', [
      'The main way to build a relationship',
      'Long deep conversations every night',
      'Testing someone before you ever meet',
    ], 'Texting is the hallway; time together is the room.'),
    QuizQ('A text conversation is going great. What should you do?', 'Suggest meeting up with a specific plan', [
      'Keep it going for hours',
      'Stop replying so you seem busy',
      'Wait until she suggests meeting',
    ], 'A great conversation is the moment to invite.'),
    QuizQ('She hasn’t answered your last message. What now?', 'Wait. Don’t send a second message until she answers', [
      'Send a follow-up every few hours',
      'Ask if you did something wrong',
      'Send a long message explaining yourself',
    ], 'Leave room for her to invest.'),
    QuizQ('Which invite is strongest?', '“I’d like to take you to dinner Friday. Are you in?”', [
      '“Sorry if this is weird, but maybe dinner sometime? No pressure lol”',
      '“We should do something sometime”',
      '“If you ever want to, I guess we could hang out”',
    ], 'One clear sentence, no apology, easy to answer.'),
    QuizQ('What is a “reassurance loop”?', 'Repeatedly asking things like “are we good?” after slow replies', [
      'A healthy way to stay close',
      'Confirming plans the day before',
      'Asking follow-up questions',
    ], 'It signals anxiety and hands your mood to someone else.'),
    QuizQ('How should you bring up defining the relationship?', 'Talk about your feelings and ask a real question, ideally in person', [
      'Accuse her of not texting first',
      'Give an ultimatum',
      'Hint for months and hope she says it',
    ], 'About you, not their behavior, with a real question.'),
    QuizQ('Little was ever said and things are fading. How do you step back?', 'Quietly stop initiating and stay friendly', [
      'Send a long angry message',
      'Ghost her at your shared regulars',
      'Ask her friends to tell her',
    ], 'Quiet exits fit when nothing much was said.'),
    QuizQ('After stepping back, how do you act at shared regulars?', 'Polite and normal, so your social life survives', [
      'Stop going for good',
      'Avoid eye contact',
      'Bring a date to make a point',
    ], 'Your regulars are yours to keep.'),
  ]),
  QuizSet('m_talk', 'Conversation', -1, [
    QuizQ('Which matters more in conversation?', 'The follow-up question about their answer', [
      'The first question',
      'Having a list of topics ready',
      'Talking about yourself first',
    ], 'The second question is where real conversation starts.'),
    QuizQ('Why does small talk often feel like an interview?', 'Each question starts a new topic instead of following the thread', [
      'Because people are boring',
      'Because you asked too many follow-ups',
      'Because silence is always bad',
    ], 'Follow the thread instead of hopping topics.'),
    QuizQ('What does visible listening look like?', 'Summarizing what you heard and asking one more question', [
      'Topping their story with a better one',
      'Jumping straight to advice',
      'Filling every pause',
    ], 'People remember how heard they felt.'),
    QuizQ('Not sure if they want advice?', 'Ask: “Do you want ideas, or just to vent?”', [
      'Always give advice',
      'Never give advice',
      'Change the subject',
    ], 'Asking saves you both from a mismatch.'),
    QuizQ('What makes a good short story?', 'Setup, tension, payoff, and cutting details that don’t serve the ending', [
      'Every detail, in order',
      'No ending, so people wonder',
      'Making it longer for suspense',
    ], 'Short and with a clear ending.'),
    QuizQ('What should you do with an open loop you start?', 'Close it next time; always pay it off', [
      'Leave it open to keep them hooked',
      'Pretend you never said it',
      'Open three more',
    ], 'An open loop you never close feels like a tactic.'),
    QuizQ('What is safe to tease about?', 'Small choices and situations, like a bad coffee order', [
      'Looks or weight',
      'Their insecurities',
      'Their family',
    ], 'Keep teasing small, chosen and kind.'),
    QuizQ('A tease lands badly and they go quiet. What now?', 'Apologize lightly and move on', [
      'Double down so you don’t look weak',
      'Explain why it was funny',
      'Leave the conversation',
    ], 'Watch the reaction and adjust.'),
  ]),
  QuizSet('m_friends', 'Friendship and belonging', -1, [
    QuizQ('Roughly how much time does it take to become casual friends?', 'Around 50 hours together', [
      'One great conversation',
      'About 2 hours',
      'Exactly one year, no matter what',
    ], 'Research puts casual friendship around 50 hours, close friendship around 200.'),
    QuizQ('Why do adults lose friends?', 'The built-in shared time disappears', [
      'Adults don’t need friends',
      'Because of big fights, mostly',
      'Friendships always end after college',
    ], 'Neglect, not conflict, is the usual cause.'),
    QuizQ('How do acquaintances usually become friends?', 'Someone makes a small invite outside the usual setting', [
      'They just happen on their own',
      'By sharing your deepest secrets on day one',
      'By waiting for the other person to ask',
    ], 'Be the one who asks first.'),
    QuizQ('How does closeness grow?', 'In small, reciprocal steps of sharing', [
      'One big confession',
      'Never sharing anything personal',
      'Sharing everything at once',
    ], 'Share a little more each time, and match what they share.'),
    QuizQ('What keeps friendships alive over years?', 'Recurring rituals and small check-ins', [
      'Only meeting when there’s a crisis',
      'Waiting for them to reach out',
      'One big trip every decade',
    ], 'Rituals remove the planning work.'),
    QuizQ('When does showing up build the most loyalty?', 'During moves, losses and celebrations', [
      'Only on ordinary weekends',
      'Never; loyalty is automatic',
      'Only when it’s convenient',
    ], 'Big moments matter most.'),
    QuizQ('How should you introduce two people?', 'With a hook about something they share, then step back', [
      'Just say their names and walk away',
      'Tell each of them the other’s secrets',
      'Do all the talking for them',
    ], 'A shared hook gives them a reason to talk.'),
    QuizQ('Why be the connector?', 'Connectors get invited more and meet more people', [
      'It’s a lot of work for nothing',
      'Only so people owe you favors',
      'It makes you look busy',
    ], 'Bringing people together puts you at the center.'),
  ]),
  QuizSet('m_mind', 'Confidence and mindset', -1, [
    QuizQ('How do social nerves shrink?', 'With small, repeated practice steps', [
      'By avoiding scary situations',
      'By waiting until you feel ready',
      'With one huge leap',
    ], 'Avoidance makes fear bigger later.'),
    QuizQ('When do you move up a rung on your comfort ladder?', 'When the current rung feels boring', [
      'After one try, no matter what',
      'Never; stay comfortable',
      'Skip straight to the top',
    ], 'Boring means your nervous system learned it’s safe.'),
    QuizQ('What’s the goal with nerves?', 'To act anyway, not to feel nothing', [
      'To feel no nerves at all first',
      'To hide them completely',
      'To quit when they show up',
    ], 'Some nerves every time is normal.'),
    QuizQ('A no is usually about…', 'Fit, timing or their situation', [
      'Your worth as a person',
      'Proof you should stop asking anyone',
      'A sign to argue your case',
    ], 'Rejection is information about fit.'),
    QuizQ('What should you track to stay motivated?', 'Asks made', [
      'Only yeses',
      'Rejections, to prove a point',
      'Nothing',
    ], 'The yeses follow the asks.'),
    QuizQ('How does a good coach talk about a mistake?', 'Honest about what happened, clear about the next step', [
      '“That was perfect”',
      '“You’re hopeless”',
      'They ignore it',
    ], 'Neither lying nor crushing.'),
    QuizQ('Who should you compare yourself to?', 'Yourself 12 weeks ago', [
      'People’s highlight reels online',
      'Your most successful friend',
      'Celebrities',
    ], 'Use your scorecard, not social media.'),
    QuizQ('Certain accounts always make you feel worse. What do you do?', 'Mute them', [
      'Check them more often',
      'Comment on them',
      'Copy their life exactly',
    ], 'You’re allowed to curate your inputs.'),
  ]),
  QuizSet('m_bounds', 'Boundaries and conflict', -1, [
    QuizQ('What makes a good no?', 'Warm, brief and final, with no long excuse', [
      'A long detailed explanation',
      'Saying yes and not showing up',
      'Ignoring the invite',
    ], 'Long excuses invite negotiation.'),
    QuizQ('Someone pushes you to drink. A complete answer is…', '“I’m good with a soda.”', [
      'Giving in so you fit in',
      'A long explanation of your history',
      'Leaving without a word',
    ], 'Short and calm is enough.'),
    QuizQ('Which is the right shape for raising an issue?', '“When X happened, I felt Y. Could we Z?”', [
      '“You always do this”',
      '“Everyone thinks you’re selfish”',
      'Saying nothing until you explode',
    ], 'One specific event, your feelings, a clear request.'),
    QuizQ('When should you raise a hard topic?', 'At a calm time, ideally in person', [
      'In the heat of the moment',
      'In a long text at 2 am',
      'In front of a group',
    ], 'Calm and private works best.'),
    QuizQ('Which is a real apology?', 'Naming what you did, its effect, and what you’ll change', [
      '“Sorry you feel that way”',
      '“Sorry, but you started it”',
      '“Whatever, sorry”',
    ], 'No excuses attached.'),
    QuizQ('What makes relationships strong?', 'Repairing well after conflict', [
      'Never having any conflict',
      'Always winning arguments',
      'Avoiding hard topics forever',
    ], 'Repair is a two-person skill.'),
    QuizQ('Someone criticizes you. What’s the first move?', 'Get curious and ask for an example', [
      'Defend yourself immediately',
      'Criticize them back',
      'Agree with everything to end it',
    ], 'Curiosity before defensiveness.'),
    QuizQ('Is “Thanks, let me think about that” a good response to criticism?', 'Yes; you can sort what’s true later', [
      'No; you must agree on the spot',
      'No; it sounds weak',
      'Only if they’re your boss',
    ], 'Keep the useful part, leave the rest.'),
  ]),
  QuizSet('m_direction', 'Discipline and direction', -1, [
    QuizQ('What beats motivation?', 'Systems and an environment that makes good habits easy', [
      'More willpower',
      'Waiting until you feel like it',
      'Big New Year’s resolutions',
    ], 'Disciplined people usually just have better setups.'),
    QuizQ('Which is an example of making a bad habit harder?', 'Charging your phone in another room', [
      'Keeping junk food on the counter',
      'Staying logged into every app',
      'Putting the TV remote in your hand',
    ], 'Add friction to what you want less of.'),
    QuizQ('What is habit stacking?', 'Attaching a new habit to one you already do', [
      'Doing ten new habits at once',
      'Stacking up excuses',
      'Only doing habits on weekends',
    ], 'After coffee, 10 minutes of reading.'),
    QuizQ('Someone asks why you aren’t drinking. Best answer?', 'A short, calm line like “I feel better without it”', [
      'A long story about your past',
      'Have one drink to avoid the question',
      'Leave immediately',
    ], 'Short and calm ends most questions.'),
    QuizQ('Which plans suit a sober social life best?', 'Activity-based plans like hikes, games, sports and cooking', [
      'Long nights sitting at bars',
      'Staying home every weekend',
      'Only events with an open bar',
    ], 'Doing something together beats bar-sitting.'),
    QuizQ('What is money for in this course?', 'Calm and stability, not showing off', [
      'Impressing people on the first date',
      'Buying status symbols',
      'Nothing; money doesn’t matter at all',
    ], 'Stability reads as attractive because it’s calm.'),
    QuizQ('Which is one of the money basics?', 'An emergency cushion and avoiding high-interest debt', [
      'Spending everything each month',
      'Using credit to look successful',
      'Never knowing where your money goes',
    ], 'Dull and powerful.'),
    QuizQ('How often should you check your calendar against your values?', 'Once a week, adjusting next week', [
      'Never',
      'Once every five years',
      'Only when something goes wrong',
    ], 'Small weekly adjustments beat big overhauls.'),
  ]),
];
