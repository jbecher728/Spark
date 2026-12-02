// Off-Market relationship course. Every lesson is original.
// Each lesson: a short version, a longer "Explain" version, and one thing to try.

class Lesson {
  final String part;
  final String title;
  final String short;
  final String explain;
  final String tryThis;
  const Lesson(this.part, this.title, this.short, this.explain, this.tryThis);
}

const courseName = 'Off-Market Relationships';
const courseIntro =
    'Short lessons on attraction, conversation and dating, built for a sober, '
    'honest life. Read one a day, try the action, and tick it off.';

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
];
