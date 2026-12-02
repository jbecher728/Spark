// Off-Market relationship course. Every lesson is original.
// Each lesson: a short version, a longer "Explain" version, and one thing to try.

/// A worked example: a weaker and a stronger version, with a note.
/// Chat lines start with "me|" or "them|"; anything else shows as plain text.
class Ex {
  final List<String> weak;
  final List<String> strong;
  final String note;
  const Ex(this.weak, this.strong, this.note);
}

class Lesson {
  final String part;
  final String title;
  final String short;
  final String explain;
  final String tryThis;
  final Ex? ex;
  const Lesson(this.part, this.title, this.short, this.explain, this.tryThis,
      {this.ex});
}

/// A course module groups lessons by their [parts] and has its own quiz.
class Module {
  final String id;
  final String title;
  final String blurb;
  final List<String> parts;
  final String quizId;
  const Module(this.id, this.title, this.blurb, this.parts, this.quizId);
}

const courseName = 'The Off-Market Course';
const courseIntro =
    'Short lessons on people, dating, friendship, confidence and discipline, built '
    'for a sober, honest life. Read one a day, try the action, tick it off, and '
    'take each module’s quiz once you’ve finished it.';

const modules = [
  Module('relationships', 'Relationships',
      'Attraction, flirting, starting conversations and how dating unfolds.',
      ['101', '102', '103', 'Bonus'], 'course'),
  Module('read', 'Reading people',
      'What interest really looks like, in texts and in person, and how to stop guessing.',
      ['read'], 'm_read'),
  Module('plans', 'From texting to real life',
      'Turn conversations into plans, ask clearly, define things, and leave well.',
      ['plans'], 'm_plans'),
  Module('talk', 'Conversation',
      'Questions that go somewhere, listening people feel, stories and humor.',
      ['talk'], 'm_talk'),
  Module('friends', 'Friendship and belonging',
      'How adult friendships form, deepen and last, and how to be the connector.',
      ['friends'], 'm_friends'),
  Module('mind', 'Confidence and mindset',
      'Social nerves, rejection, self-talk and comparison, handled honestly.',
      ['mind'], 'm_mind'),
  Module('bounds', 'Boundaries and conflict',
      'Saying no, hard conversations, repair, and taking criticism well.',
      ['bounds'], 'm_bounds'),
  Module('direction', 'Discipline and direction',
      'Systems over motivation, a sober social life, money and purpose.',
      ['direction'], 'm_direction'),
];

const coursePrinciple =
    'Nothing here is a trick. Every lesson works because it makes you clearer, '
    'kinder or easier to know, and it should still feel right if she knew exactly '
    'what you were doing.';

const lessons = [
  // ---------- 101: the basics ----------
  Lesson('101', 'Why plans fall through',
      'Vague plans fall through. Specific, easy plans happen. If she cancels twice without offering another time, that is your answer.',
      'People rarely cancel something specific and low-pressure that they were looking forward to. "Coffee sometime" has no time, place or reason, so it fades. '
          '"Thursday at 6, the coffee place on Main" is easy to say yes to and easy to keep. Confirm the day before with a short, friendly message. '
          'If she cancels and offers a new time, great. If she cancels twice without offering one, take it as a polite no and stay friendly.',
      'Turn your next "we should hang out" into a day, a time and a place.'),
  Lesson('101', 'Flirting, lightly',
      'Flirting is playful, warm attention with a little interest showing. Keep it light, and match her energy rather than pushing past it.',
      'Good flirting is mostly teasing gently, noticing something specific about her, and letting a little interest show in your tone and eye contact. '
          'It works best with women you already know from your regulars, where there is trust. Watch her response: if she plays along, you can turn it up a little; '
          'if she goes quiet or polite, ease off and stay friendly. Flirting is an invitation she can decline, never pressure.',
      'Give one specific, genuine compliment about a choice she made (not her body), then ask about it.'),
  Lesson('101', 'Starting a conversation',
      'Start with something you both share right now: the place, the event, the task. Ask an open question, then listen.',
      'The easiest openers come from the shared moment: "How long have you been coming to this?" or "What did you think of the speaker?" '
          'At your regulars you have a built-in reason to talk every week, so there is no need for a big approach. '
          'Ask open questions, follow up on what she actually says, and share a little about yourself too. '
          'End while it is still going well; it leaves both of you wanting to talk again.',
      'At your next regular, start one conversation with someone new using the shared moment.'),
  Lesson('101', 'Understanding her as a person',
      'There is no single "how women think." Get curious about how this woman thinks: what she cares about, how she spends her time, what she is working toward.',
      'General rules about women or men are rough averages at best and stereotypes at worst. They make you guess instead of listen. '
          'The useful skill is curiosity: ask about her work, her week, what she is excited about, and remember the answers. '
          'People feel attracted to someone who actually sees them. That comes from paying attention, not from theories.',
      'Remember one detail someone tells you this week and ask about it next time you see them.'),

  // ---------- 102: going deeper ----------
  Lesson('102', 'Where attraction comes from',
      'Attraction mostly comes from how you live: energy, steadiness, direction and kindness. Build those and the rest gets easier.',
      'First impressions take in your energy, posture, grooming and how you treat people around you, before any words. '
          'Over time, attraction grows from seeing someone keep promises, have direction and be good company. '
          'That is why this program puts most of its effort into Foundations: daily habits change what she sees without you trying to show off.',
      'Pick the one Foundations habit you skip most often and do it every day this week.'),
  Lesson('102', 'Reading body language',
      'Look for clusters, not single signs: open posture, facing you, relaxed smiling and staying in the conversation usually mean comfort.',
      'One gesture means little; crossed arms might just mean cold. Look for several signs together and for changes over time. '
          'Comfort looks like facing you, relaxed shoulders, real smiles, asking you questions back and staying when she could leave. '
          'Discomfort looks like angling away, short answers, checking her phone or looking for an exit. '
          'Your own body language matters too: stand tall, keep your hands relaxed, and put your phone away.',
      'In your next three conversations, notice whether the other person is turned toward you or away.'),
  Lesson('102', 'Confidence you earn',
      'Real confidence is trust in yourself, built by keeping promises to yourself. A calm minute before you walk in helps too.',
      'Confidence that holds up comes from evidence: you said you would train, and you did; you said you would show up, and you did. '
          'Before a social event, try a calm minute: breathe in for 4, out for 6, five times, then picture yourself walking in relaxed and saying hello to one person. '
          'Nerves are normal. You do not need to get rid of them, just walk in anyway.',
      'Before your next event, do the calm minute in the car or at the door.'),
  Lesson('102', 'How dating actually unfolds',
      'Most good relationships grow in steps: knowing each other in a group, a one-on-one plan, a few dates, then a clear conversation about what you both want.',
      'Rushing skips the part where trust gets built; stalling leaves things unclear. A healthy pace looks like this: '
          'get to know her in your shared world, invite her to something one-on-one, follow up within a day with a specific next plan, '
          'and after a few dates, say plainly what you are looking for and ask what she wants. Clarity early saves both of you time.',
      'Write down, in one sentence, what kind of relationship you want right now.'),
  Lesson('102', 'Knowing when to move on',
      'Interest shows up as effort: she replies, says yes, or offers another time. If the effort only comes from you, step back.',
      'Chasing someone who is unsure rarely changes her mind, and it costs you time and self-respect. '
          'Ask once, clearly. A vague answer or repeated "maybe" usually means no. Stay friendly, keep showing up to your regulars, '
          'and put your energy into the people who meet you halfway.',
      'Look at where you are putting in all the effort. Decide whether to step back.'),
  Lesson('102', 'Signs of interest, and why you still ask',
      'Long eye contact, finding reasons to talk, and remembering details can all show interest. They never replace asking clearly and hearing her answer.',
      'Signals are hints, not permission. People are friendly for many reasons. '
          'If you think there is interest, make a clear, easy invitation: "I enjoy talking with you. Want to get coffee Saturday?" '
          'Her answer is the only signal that counts. A yes is great; a no, handled warmly, keeps your reputation and your regulars intact.',
      'Next time you think someone is interested, check yourself: what would a clear, easy invite sound like?'),
  Lesson('102', 'Patterns from your past',
      'How you were treated growing up and in past relationships shapes what feels normal now. Notice the patterns that do not serve you.',
      'Some people chase partners who are unavailable; others pull away when things get close. Those patterns often started long ago and feel natural, not chosen. '
          'Notice when you keep ending up in the same situation. Ask what it reminds you of, and what you would choose if it were not on autopilot. '
          'Talking it through with a trusted friend or a counselor can help.',
      'Write down one relationship pattern you would like to stop repeating.'),
  Lesson('102', 'Asking for her number',
      'Ask for her number with a reason: a plan you mentioned. "Let me get your number so I can send you the details" is natural and easy.',
      'A number with no plan behind it often goes nowhere. Tie it to something real: the hike on Saturday, the game night, the book you talked about. '
          'Ask simply and accept the answer either way. Then message within a day with the details, so the conversation has somewhere to go.',
      'Next time you mention a plan, offer to send the details and ask for her number.'),
  Lesson('102', 'Beliefs worth checking',
      'Beliefs like "I have to be rich first" or "nice guys finish last" quietly steer what you do. Check each one against real life.',
      'Most unhelpful dating beliefs are half truths. Being kind is not the problem; being vague, passive or needy is. '
          'Money helps with stability, but direction and steadiness matter more than a number. '
          'For each belief, ask: is it fully true? Who do I know who proves it wrong? What would I do differently if I dropped it?',
      'Write down one belief about dating you hold, and one real example that goes against it.'),
  Lesson('102', 'Getting over a breakup',
      'Expect it to hurt for a while. Keep your routine, lean on friends, limit checking her socials, and give it time before dating again.',
      'Grief after a breakup is normal, even when it was the right call. Your daily habits and regulars give you structure when everything else feels off. '
          'Mute or unfollow for a while so you are not reopening the wound. Write down what you learned and what you want next time. '
          'If the low mood does not lift after a few weeks, talk to someone you trust or a counselor.',
      'If you are getting over someone, mute their socials and keep your regulars this week.'),
  Lesson('102', 'Building real value',
      'Being worth knowing means a life with direction, people who trust you, and kindness, not status, flashing money or acting aloof.',
      'Status games can work briefly, but they attract people who play status games. '
          'Real value is what you bring into someone\'s life: steadiness, fun, honesty, and help when it matters. '
          'It shows in how your friends talk about you and how you treat people who can do nothing for you.',
      'Do one useful thing for someone at a regular this week without being asked.'),

  // ---------- 103: next level ----------
  Lesson('103', 'Steady presence',
      'Grounded confidence looks like calm, direction and decisiveness: you know what you are doing this week, you make plans, and you stay steady when things go sideways.',
      'People feel at ease around someone who is not easily rattled. That steadiness comes from having a purpose you are working toward, a routine that holds, '
          'and the habit of making decisions instead of waiting to be told. In social settings it shows as suggesting the plan, slowing down when you speak, '
          'and staying kind under pressure. It is not dominance or coldness; it is being someone others can lean on.',
      'This week, be the one who suggests a specific plan to your friends, and follow through.'),
  Lesson('103', 'Your inner game',
      'Your inner game is how you talk to yourself before, during and after social moments. Treat a no as information, not a verdict on you.',
      'Most nerves come from making one conversation mean too much. Shift the goal from "she has to like me" to "I want to find out if we click." '
          'Then any answer teaches you something. Notice harsh self-talk after a miss and replace it with what you would tell a friend: '
          'you put yourself out there, here is what to try next time. Keep going to your regulars; repetition shrinks the fear faster than any pep talk.',
      'After your next awkward moment, write one kind, honest sentence about it and one thing to try next time.'),
  Lesson('103', 'A profile that shows your real life',
      'Use a clear, smiling, recent photo, then show what you actually do: friends, projects, outdoors, causes. A short bio says where, what and 2–3 interests.',
      'Photos do most of the work. Lead with a well-lit face shot with no sunglasses or hat, then add photos of you doing things, ideally with other people. '
          'Avoid group shots where it is hard to tell which one is you, and anything staged. Keep the bio short, specific and warm; '
          'one detail ("restoring an old truck", "learning to cook Thai") starts more conversations than a list of adjectives.',
      'Swap your weakest profile photo for one of you doing something you love.'),
  Lesson('103', 'From friends to more',
      'If you want more than friendship, change one thing: make a clear, one-on-one plan that feels like a date, and let her see your interest.',
      'Friendships stay friendships when nothing signals a change: group hangouts, vague texts, never any flirting. '
          'To move toward romance, invite her to something one-on-one in the evening or with a little intention behind it, like dinner or a drive to see the lights. '
          'Be warm and a little playful, and at some point say it plainly: "I like spending time with you, and I\'d like to take you on a real date." '
          'Respect her answer either way. A kind, clear question protects the friendship far better than years of hinting.',
      'If there is someone you are unsure about, plan one clearly date-like invitation to ask her to.'),
  Lesson('103', 'Being a great partner',
      'Once you are dating, the basics matter most: pay attention, keep your word, talk openly about what you each want, and always check in rather than assume.',
      'Closeness grows from trust. Notice what she enjoys and remember it, show up when you said you would, and talk about expectations early instead of guessing. '
          'With physical closeness, go at a pace you are both comfortable with, ask and listen, and treat her comfort as more important than any plan. '
          'Good partners keep growing on their own too: your habits, friends and goals still matter once you are together.',
      'Think of one way you can show more attention to someone you care about this week.'),

  // ---------- bonus ----------
  Lesson('Bonus', 'Owning your day',
      'Decide the night before: wake time, your 3 most important tasks, and when you will train. Do the hardest task first.',
      'A day you planned feels very different from a day that happens to you. Each evening, set tomorrow\'s wake time, pick 3 priorities, and block your workout. '
          'In the morning, skip the phone for the first 30 minutes and start on the hardest task. '
          'Momentum carries into everything else, including how you show up socially.',
      'Tonight, write tomorrow\'s wake time and your top 3 tasks.'),
  // ---------- Reading people ----------
  Lesson('read', 'Read the effort, not the words',
      'Words over text cost nothing. Effort costs time: starting conversations, asking questions back, suggesting plans, and showing up. Count that.',
      'A warm “haha yes we should!” and a short “free Thursday?” can mean opposite things. The first costs nothing; the second is a plan. '
          'Watch four kinds of effort: who starts conversations, who asks questions back, who proposes a time, and whether plans actually happen. '
          'Someone high on these is interested even if their texts are short. Someone low on them is not invested yet, however friendly the words. '
          'This also works for friendships and work contacts: effort is the honest signal everywhere.',
      'Scroll back two weeks with one person. Count who started each conversation and who suggested each plan.',
      ex: Ex(['me|Did I do something? You’ve been quiet', 'them|lol no just busy'],
          ['them|How did the interview go??', 'them|Also free Thursday if you still want tacos'],
          'The second message asks a question and proposes a plan unprompted. That is effort.')),
  Lesson('read', 'Patterns, not moments',
      'One slow reply is noise. Three or four signs pointing the same way over a few weeks are a pattern. Judge the pattern.',
      'Everyone has busy days, bad moods and dry spells. Reacting to single moments makes you anxious and makes you misread people. '
          'Zoom out: over the last few weeks, is effort rising, steady or fading? Did something change, like a new job or a hard week, that explains it? '
          'A fading pattern is information, not an insult. A rising one is your cue to invite. '
          'Write the pattern down if you catch yourself spiraling; it is calmer on paper.',
      'Next time a reply feels off, wait a day and look at the last three weeks before you react.'),
  Lesson('read', 'Reading the room in person',
      'In person, look for clusters: facing you, asking follow-ups, staying longer than planned. When unsure, ask. Signals are hints, never permission.',
      'Comfort shows up as several things at once: body turned toward you, relaxed shoulders, easy laughter, questions back, and lingering when she could leave. '
          'Slow down when you see a cluster the other way: short answers, angling away, checking the phone or the door. '
          'Context matters. Someone tired, cold or shy can look closed while being interested, which is why clusters and changes over time beat single gestures. '
          'Interest is never permission for touch. Physical contact should be clearly welcome, and asking is always fine.',
      'In your next group setting, notice who leans in when you talk and who drifts away. Adjust who you spend time with.'),
  Lesson('read', 'Your own signals',
      'People read you too. Phone away, facing them, steady eye contact and real follow-up questions say “I’m interested in you” before you say it.',
      'Most people underestimate how much they show. Half-listening while checking a phone tells someone they are second place. '
          'Small changes do a lot: put the phone face down or away, turn your shoulders toward the person, and ask a second question about their answer. '
          'Your tone matters more than your words. A relaxed, unhurried voice reads as confident; rushing reads as nervous. '
          'If you are nervous, it is fine to say so lightly. Honesty is disarming.',
      'For one day, keep your phone out of sight in every conversation and notice how they go.'),

  // ---------- From texting to real life ----------
  Lesson('plans', 'Texting is the hallway',
      'Texting gets you to the door. Time together is the room. Keep texts for a bit of banter and logistics, and save the real talk for in person.',
      'Long threads feel like progress, but you can text someone for months and still be strangers. '
          'A simple rhythm works: a little back and forth, a specific invite with a day, a time and a place, then confirm. '
          'If a text conversation is going great, that is the moment to suggest meeting, not to keep it going for three more hours. '
          'This works for friends too: the friend you text daily but never see is drifting.',
      'Turn your next “we should…” into a plan with a day, a time and a place.',
      ex: Ex(['me|We should get food sometime', 'them|Yeah def!'],
          ['me|Tacos at Rosa’s Thursday at 7? I’ll grab a table', 'them|Yes! See you there'],
          'Day, time, place. Nothing left to negotiate.')),
  Lesson('plans', 'Match effort, stop chasing',
      'Reply at about the length and energy they send. Don’t send a second message until they answer the first. Leave room for them to invest.',
      'When one person sends three messages for every one back, both people feel it. The chaser gets anxious; the other person feels pressure or gets used to not trying. '
          'Matching is not playing it cool. It is leaving space so you can actually see what they want. '
          'If you planned the last two hangouts, let them suggest the next. If you asked the last question, let them carry the next beat. '
          'The cure for chasing is a full life: when your days are busy with things you care about, a slow reply is just a slow reply.',
      'For one week, never double-text. Notice who fills the space.',
      ex: Ex(['me|Hey!', 'me|How was your day?', 'me|Oh you’re probably busy haha'],
          ['me|Hope the presentation went well. Tell me how it went when you’re free'],
          'One warm, complete message that doesn’t need an instant reply.')),
  Lesson('plans', 'Ask clearly, skip the reassurance loop',
      'Say what you want in one sentence, with no apology and no escape hatch. Then be fine with either answer.',
      'Clear asks feel risky but are kinder: easy to answer, easy to decline. Hiding an invite inside a joke or three apologies makes it hard for anyone to say yes. '
          'Drop the reassurance habits: “are we good?”, “are you mad?”, over-explaining a simple message. They signal anxiety and put the other person in charge of your mood. '
          'If something genuinely worries you, raise it calmly in person, once.',
      'Rewrite your last invite in one sentence with no apology.',
      ex: Ex(['me|Sorry if this is weird but would you maybe want to get dinner sometime? No pressure lol'],
          ['me|I’d like to take you to dinner Friday. Are you in?'],
          'Short, warm, clear. Easy to answer either way.')),
  Lesson('plans', 'Defining the relationship',
      'After real time together, say what you want and ask what they want. Talk about your feelings, not their behavior, and be ready for any answer.',
      'Situationships stall because nobody says anything. Hinting feels safe, but it keeps both people guessing for months. '
          'Good timing: you have spent real time together in person, you notice you want more, and you would rather know than guess. '
          'Good form: in person or on a call if you can, about you rather than an accusation, ending with a real question, and no ultimatums. '
          'A yes is great. A no or “I don’t know” is information you did not have yesterday, and it frees your time.',
      'Write the one sentence you would want to say. Say it out loud once so it’s ready.',
      ex: Ex(['me|So what are we even doing? You never text first'],
          ['me|I really like spending time with you and I’d like it to be more than friends. How do you feel about that?'],
          'About you, not their behavior, with a real question at the end.')),
  Lesson('plans', 'Leaving with dignity',
      'When the answer is no, or effort only flows one way, step back. Quietly if little was said; with one kind message if something was real.',
      'Walking away is not losing. It is choosing where your time goes. '
          'Signs it is time: you said what you want and got a no or a long maybe, you stopped initiating and nothing came back, or you feel worse after most conversations. '
          'If nothing much was ever said, simply stop initiating and stay friendly. If there was something real, send one warm, clear message with no blame. '
          'Then protect your regulars: stay polite and normal there, so your social life survives.',
      'If you are unsure about someone, stop initiating for two weeks. Their next move will make the decision easier.',
      ex: Ex(['me|Clearly you don’t care so I’m done. Have a nice life'],
          ['me|I’ve enjoyed our time together. I want more than this is, so I’m going to step back. No hard feelings, I wish you the best'],
          'Warm, clear, no blame. You leave the way you’d want to be remembered.')),

  // ---------- Conversation ----------
  Lesson('talk', 'Questions that go somewhere',
      'The second question matters more than the first. Ask about their answer: why, how, what was that like. That is where real conversation starts.',
      'Most small talk stalls because each question starts a new topic. “What do you do?” then “Where are you from?” feels like an interview. '
          'Instead, follow the thread: “What got you into that?”, “What’s the hardest part?”, “What would you do if you weren’t doing it?” '
          'Move from facts to feelings to meaning over time: what they do, what they like about it, why it matters to them. '
          'Share something of your own after a couple of questions so it is a conversation, not an interrogation.',
      'In your next conversation, ask at least two follow-up questions about the same topic before changing it.'),
  Lesson('talk', 'Listening people can feel',
      'Listening isn’t waiting to talk. Reflect back what you heard, ask about it, and let pauses be. People remember how heard they felt.',
      'Three habits make listening visible: summarize in a few words (“So the move was harder than you expected”), name the feeling you notice (“That sounds frustrating”), and ask one more question. '
          'Resist topping their story with yours, jumping to advice, or filling every pause. A short silence often brings out the real answer. '
          'If they want advice, they will usually ask. If you are unsure, ask: “Do you want ideas, or just to vent?”',
      'Today, before giving any opinion, repeat back what someone said in your own words.'),
  Lesson('talk', 'Stories and open loops',
      'A good story has a setup, a moment of tension, and a payoff. Opening a loop gets attention; closing it builds trust. Always pay it off.',
      'Spark’s hooks work in conversation too: “The weirdest thing happened at the hardware store” makes people lean in. '
          'Keep stories short: where you were, what went wrong or surprised you, how it turned out, and why it mattered. Cut every detail that doesn’t serve the ending. '
          'Leaving a loop open on purpose, like “I’ll tell you how the build turns out”, gives people a reason to come back. But close it next time. '
          'An open loop you never close feels like a tactic.',
      'Prepare one 60-second story from this week, with a clear ending. Tell it to someone.'),
  Lesson('talk', 'Humor and teasing, kindly',
      'Light teasing builds closeness when it is about something small and chosen, never about looks, weight or insecurities. Laugh at yourself first.',
      'Playful humor signals comfort. The safe zone is choices and situations: their terrible coffee order, your own failed DIY project. '
          'Watch the reaction. If they laugh and tease back, you can play. If they go quiet, apologize lightly and move on. '
          'Self-deprecating humor works in small doses; too much reads as low confidence. '
          'Humor is never a cover for a real criticism. Say real things plainly.',
      'Make one light, kind joke about yourself today, then move the attention back to the other person.'),

  // ---------- Friendship and belonging ----------
  Lesson('friends', 'Friendship takes hours',
      'Research suggests it takes roughly 50 hours together to go from acquaintance to casual friend, and 200 or more for a close friend. Repetition does the work.',
      'Adults lose friends mostly because the built-in time disappears: no school, no dorm, fewer shared routines. '
          'Friendship needs three things: repeated contact, unplanned time, and a setting where people can let their guard down. Your weekly regulars give you all three. '
          'Don’t judge a new connection by one great or awkward conversation. Judge it after a dozen meetings.',
      'Count how many hours you spent with friends last week. Pick one regular to protect next week.'),
  Lesson('friends', 'From acquaintance to friend',
      'Most acquaintances stay acquaintances because nobody makes the first invite. Be the one who says “Want to grab food after?”',
      'The jump from “person I see at the gym” to “friend” almost always starts with one small invite outside the usual setting. It feels risky, but most people are quietly hoping someone else will ask. '
          'Start small: food right after, a related event, helping with a project. '
          'Share a little more each time, and match what they share back. Closeness grows in small, reciprocal steps, not one big confession.',
      'Invite one acquaintance to something small outside your usual setting this week.'),
  Lesson('friends', 'Keeping friends',
      'Friendships fade from neglect, not conflict. A recurring ritual and a quick check-in every few weeks keep them alive.',
      'The friends who last usually have a rhythm: a monthly breakfast, a weekly game, a yearly trip. Rituals remove the planning work. '
          'Between meetups, small touches count: sending something that reminded you of them, remembering a big day, asking how the thing they were worried about turned out. '
          'Show up when it matters most: moves, losses, celebrations. Those moments build more loyalty than a hundred casual hangouts.',
      'Set up one recurring plan with a friend, with a fixed day.'),
  Lesson('friends', 'Being the connector',
      'The person who brings people together becomes the center of a social circle. Host, introduce people, and make newcomers feel welcome.',
      'Every group has someone who organizes and someone who notices the person standing alone. Be both. '
          'Introduce people with a hook: “You two both restore old electronics.” Then step back and let them talk. '
          'Hosting doesn’t need to be fancy: a cookout, a game night, a build night. Consistency beats polish. '
          'Connectors get invited to more things, hear about more opportunities, and meet more people, partners included.',
      'At your next gathering, introduce two people who don’t know each other, with a reason they should talk.'),

  // ---------- Confidence and mindset ----------
  Lesson('mind', 'Climbing the comfort ladder',
      'Social nerves shrink with practice, not avoidance. Make a ladder of small steps, from easy to hard, and climb one rung at a time.',
      'Avoiding what scares you feels good now and makes it bigger later. Facing it in small, repeated doses teaches your nervous system that it is safe. '
          'Build a ladder: say hi to a cashier, ask a stranger for a recommendation, chat at a regular, invite someone to food, host an event. '
          'Stay on a rung until it feels boring, then step up. Expect some nerves every time; the goal is to act anyway, not to feel nothing. '
          'If anxiety is heavy or constant, a therapist who works with social anxiety can speed this up a lot.',
      'Write a 5-step comfort ladder for yourself and do step 1 today.'),
  Lesson('mind', 'Rejection is information',
      'A no is about fit, timing or their situation far more often than your worth. Take it warmly, learn what you can, and keep your next ask.',
      'Everyone who has a full social life has been turned down a lot. They just kept asking. '
          'Separate the ask from your identity: you made a clear, kind invitation. That was the win. Their answer is information about fit. '
          'Respond with warmth (“No worries, glad I asked”) and keep things normal next time you see them. That grace is remembered. '
          'Track asks made, not yeses. The yeses follow the asks.',
      'Make one ask this week where a no is possible. Count it as a win whatever the answer.'),
  Lesson('mind', 'Talking to yourself like a coach',
      'Notice harsh self-talk, then rewrite it the way a good coach would: honest about the mistake, clear about the next step.',
      'Thoughts like “I always mess this up” or “I’m boring” feel like facts but are usually exaggerations. '
          'Catch them, then check: is it fully true? What would I say to a friend who said this? What is one thing I can do next? '
          'A coach doesn’t lie (“that was perfect”) or crush (“you’re hopeless”). They say: “That conversation stalled. Next time, ask a follow-up.” '
          'Over weeks, this rewrites the voice in your head.',
      'Write down one harsh thought you had this week and rewrite it as a coach would.'),
  Lesson('mind', 'Your own lane',
      'Comparing your behind-the-scenes to others’ highlight reels is a losing game. Compare yourself to who you were 12 weeks ago.',
      'Social media shows everyone’s best moments, carefully chosen. It is not a fair measure. '
          'Use your scorecard instead: are you showing up more, talking to more people, keeping more promises than three months ago? '
          'If someone’s life inspires you, ask what one habit of theirs you could borrow. Envy turns into a plan. '
          'If certain accounts reliably make you feel worse, mute them. You are allowed to curate your inputs.',
      'Mute three accounts that make you feel worse about your life.'),

  // ---------- Boundaries and conflict ----------
  Lesson('bounds', 'Saying no without the guilt',
      'A clear, kind no is a gift: it protects your time and makes your yes mean something. Keep it short and skip the long excuses.',
      'People who can’t say no end up resentful, overbooked and less reliable. '
          'A good no is warm, brief and final: “Thanks for asking, I can’t make it this time.” You don’t owe a detailed reason. Long excuses invite negotiation. '
          'If you want to keep the door open, offer what you can do: “I can’t help Saturday, but I can drop off the ladder Friday.” '
          'This includes drinks: “I’m good with a soda” is a complete answer.',
      'Say one clean no this week, without an excuse.',
      ex: Ex(['me|Ugh I’m so sorry, I would totally come but I have this thing and also I’m kind of tired and…'],
          ['me|Thanks for the invite. I can’t make it this time, have a great night'],
          'Warm, short, no negotiation.')),
  Lesson('bounds', 'Hard conversations',
      'Raise one issue at a time, in person, calmly. Describe what happened, how it affected you, and what you’d like. Then listen.',
      'Most conflicts grow because nobody raises them, then they explode all at once. '
          'A simple shape: “When X happened, I felt Y. Going forward, could we Z?” Stick to one specific event, not “you always.” '
          'Pick a calm time, not in the heat of the moment, and not over text if you can avoid it. '
          'Then genuinely listen to their side. You might learn something that changes your view, and that is a good outcome too.',
      'Think of one small thing that’s been bothering you. Write it in the “When X, I felt Y, could we Z” shape.'),
  Lesson('bounds', 'Repair after conflict',
      'Strong relationships aren’t the ones without conflict; they’re the ones that repair well. A real apology names what you did and what you’ll change.',
      'Weak apologies sound like “sorry you feel that way” or “sorry, but…”. They protect you, not the relationship. '
          'A real one has three parts: what you did, how it likely affected them, and what you will do differently. No excuses attached. '
          'If you were wronged, accepting a sincere apology gracefully matters just as much. Repair is a two-person skill. '
          'Check back later: “Are we good after last week?” shows you care about the relationship, not just winning.',
      'If you owe someone an apology, give a three-part one this week.'),
  Lesson('bounds', 'Taking criticism well',
      'When someone criticizes you, get curious before you get defensive. Ask for an example, thank them, and decide later what to keep.',
      'Defensiveness is automatic; curiosity takes practice. In the moment, slow down and ask: “Can you give me an example?” '
          'You don’t have to agree on the spot. “Thanks, let me think about that” is a strong answer. '
          'Later, sort it: what is true, what is partly true, what is about them. Keep the useful part. '
          'People who take feedback well get more of it, and grow faster than everyone around them.',
      'Ask someone you trust: “What’s one thing I could do better?” Thank them, then think about it for a day.'),

  // ---------- Discipline and direction ----------
  Lesson('direction', 'Systems beat motivation',
      'Motivation comes and goes. Design your environment so the right thing is easy: clothes laid out, phone outside the bedroom, healthy food in sight.',
      'Willpower is a poor plan. People who seem disciplined usually just have better setups. '
          'Make good habits obvious and easy: gym bag by the door, book on the pillow, water bottle on the desk. '
          'Make bad habits hard: apps logged out, junk food not in the house, phone charging in another room. '
          'Attach new habits to existing ones: after coffee, 10 minutes of reading. After work, change into gym clothes.',
      'Make one change to your home tonight that makes tomorrow’s habit easier.'),
  Lesson('direction', 'A sober social life',
      'Sobriety and a full social life go together fine. Plan the drink you’ll order, choose activities over bar-sitting, and leave when you’re ready.',
      'The hardest part is usually the first few events and the question “why aren’t you drinking?” A short, calm answer works: “I don’t drink, I feel better without it.” '
          'Have your order ready: soda and lime, NA beer, mocktail. A drink in hand ends most questions. '
          'Choose plans built around doing something: hikes, games, sports, cooking, trivia. Late nights at bars get less fun sober, and that is useful information. '
          'Have your own ride and leave when the night turns sloppy. A strong early exit is a skill.',
      'Write your one-line answer to “why aren’t you drinking?” and practice it once.'),
  Lesson('direction', 'Money as stability',
      'Money in this program isn’t about showing off. It’s about calm: a cushion for surprises, spending that matches your values, and a plan you stick to.',
      'Financial stress leaks into everything: mood, sleep, patience with people. '
          'The basics are dull and powerful: know where your money goes each month, build an emergency cushion, avoid high-interest debt, and invest steadily for the long term. '
          'Spend on what matters to you, like experiences with friends, tools for your projects, and health, and cut what doesn’t. '
          'Stability reads as attractive because it is calm, not because it’s flashy.',
      'Look at last month’s spending and find one thing to cut and one thing that was worth every dollar.'),
  Lesson('direction', 'Knowing what you’re for',
      'Direction is attractive and steadying. Write down your top values and one goal for this year in each part of life, then check your weeks against them.',
      'People with direction are easier to be around: they make decisions faster, waste less time, and have something to talk about. '
          'Pick 3 to 5 values you actually live by, like honesty, building, family or health. '
          'Set one goal for the year in a few areas of life: body, work or money, friends, mind, purpose. Keep them small enough to measure. '
          'Once a week, ask: did my calendar match my values? Adjust next week, not your whole life.',
      'Write your top 3 values and one goal for the next 90 days.'),
];
