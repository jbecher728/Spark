// Content for the Off-Market Life program. Every line is original.

class Why {
  final String title;
  final List<String> lines;
  const Why(this.title, this.lines);
}

class Habit {
  final String text;
  final String why;
  const Habit(this.text, this.why);
}

class RoadStep {
  final int week;
  final String text;
  const RoadStep(this.week, this.text);
}

class Phase {
  final String name;
  final List<RoadStep> steps;
  const Phase(this.name, this.steps);
}

class Video {
  final String title;
  final String host;
  final String url;
  final String when;
  final String note;
  const Video(this.title, this.host, this.url, this.when, this.note);
}

class Measure {
  final String name;
  final String target;
  const Measure(this.name, this.target);
}

const programIntro =
    'Build a sober, disciplined life worth joining, let people see it, and let '
    'the right women get to know you through it.';

const programEngines = [
  ['Foundations', 'the daily habits that make you worth knowing.'],
  ['Social engine', 'the same 2–3 places every week, so people get to know you.'],
  ['Visibility', 'an honest profile and 20 minutes a week.'],
  ['Invitations', 'clear, low-pressure plans, filtered by values.'],
];

const programRule =
    'Never fake the life. Every post, conversation and plan should be something '
    "you'd actually do anyway.";

// Foundations
const foundationsWhy = Why('Why this works', [
  'Attraction in real life is mostly a read of how you live: energy, steadiness '
      'and direction. Those come from daily habits, not lines or tactics.',
  "Keeping promises to yourself also builds confidence that holds up, because it "
      "rests on what you've actually done.",
]);

const foundationAreas = [
  ['Sobriety', 'No alcohol; a go-to order (soda + lime, NA beer).', 'You stay sharp and dependable.'],
  ['Body', 'Train 4x a week, walk daily, 7+ hours of sleep, fixed wake time.', "Energy and presence you can't fake."],
  ['Grooming', 'Haircut every 3–4 weeks; 5 good-fitting outfits.', 'First impressions in person and in photos.'],
  ['Money', 'Track spending weekly; one savings goal; one income project.', 'Stability and less stress.'],
  ['Home', 'Clean and guest-ready, with things to host with.', 'Lets you host instead of going out.'],
  ['Mind', '10 minutes of reading daily; phone off at a set time.', 'Grounded and interesting to talk to.'],
];

const dailyHabits = [
  Habit('Same wake time',
      'A fixed wake time steadies your sleep, energy and mood, and the other habits build on it.'),
  Habit('Workout or long walk',
      'Builds the physical confidence and calm people notice before you speak.'),
  Habit('One real conversation with someone',
      'Social skill is a muscle. Daily reps make talking to anyone, including her, feel normal.'),
  Habit('10 minutes reading',
      'Gives you new ideas, which makes you more interesting to talk to.'),
  Habit('Tidy up before bed',
      'A guest-ready home means you can say yes to hosting anytime.'),
];

// Social engine
const socialWhy = Why('Why this works', [
  'People tend to like whoever they see often, which psychologists call the '
      "mere-exposure effect. Each time you show up, you're a little less of a stranger.",
  'Friendships usually need many hours together and regular contact. Weekly '
      'regulars give you both without any forced effort.',
]);

const regularOptions = [
  ['Active', 'Run club, climbing gym, BJJ, rec league'],
  ['Purpose', 'Church or faith group, food bank, Habitat, mentoring'],
  ['Social / creative', 'Cooking class, maker space, dance, trivia, board game café'],
];

const regularRules = [
  'Same day, same time, every week.',
  'Learn three names per visit and use them next time.',
  'Help out: set up, bring snacks, organize. People who pitch in get known fast.',
];

const hostingText =
    'Once a month from week 5, host a cookout, game night or hike + breakfast. '
    'Invite guys and women, and tell everyone to bring a friend. That is how '
    'friends of friends meet you.';

const friendNetworkText =
    "Tell 3–5 friends you trust that you're open to meeting someone, and what you value.";

// Visibility
const visibilityWhy = Why('Why this works', [
  'Most people look someone up before saying yes to a plan. An honest profile '
      'answers "who is this guy?" before she asks, so the invitation feels less like a risk.',
  'Showing a full life with friends, projects and causes also filters for you: '
      'women who like that life lean in, and the ones looking for something else move on.',
]);

const setupSteps = [
  'A clear, smiling, recent profile photo (no sunglasses)',
  'A short bio: city, what you do, 2–3 interests',
  'Clear out old party-era or low-effort posts',
  '6–9 starter posts: training, a build, cooking, outdoors, friends, a cause',
  "Connect with people you've met in person, not strangers",
];

const sundayRoutine = [
  'Pick 2–3 photos of things you actually did (5 min).',
  'Post one; add one or two to stories during the week (5 min).',
  'Reply warmly to every comment; follow back people you met in person (10 min).',
];

const postShareAvoid = [
  ['Doing things: hikes, builds, workouts, cooking', 'Gym-mirror flexing, flashing money'],
  ['You with friends and groups', 'Thirst-trap selfies, constant solo shots'],
  ['Progress on your apps and hardware', 'Venting, political fights'],
  ['Hosting, volunteering, community', 'Anything staged'],
];

const storyReplyText =
    'When a woman replies to a story, treat it like chatting at a party: be '
    'friendly and ask a question back. If it flows for a few messages, invite her.';

const hookGuardrail =
    'Use a hook to start an honest conversation, then close the loop. '
    'A loop you never close starts to feel like a tactic.';

// Invitations
const invitationsWhy = Why('Why this works', [
  'A specific plan is easy to say yes to, while "we should hang out sometime" is '
      'easy to forget. The easy out takes the pressure off, so her answer is honest.',
  'Inviting her to something you were already doing shows your real life and '
      'keeps you from being needy, because the plan happens either way.',
]);

const inviteExamples = [
  'A few of us are hiking Saturday morning, then breakfast. Want to come?',
  "I'm trying the new coffee place on Main Thursday after work. Want to join me?",
  'Hosting game night next Friday. Bring a friend if you want.',
];

const valuesFilter = [
  ['How does she spend a free Saturday?', 'Overlap with your rhythm'],
  ['How does she treat servers, friends, exes?', 'Kindness, accountability, no drama'],
  ['What is she working toward?', 'Some kind of direction'],
  ['How does she react to your sobriety?', 'Respect, not pressure to drink'],
];

const conductRules = [
  'Ask once. A no or a vague answer means no, so stay friendly and move on.',
  "Keep your regulars comfortable. You still want to show up there if it doesn't work out.",
  'Say early whether you want something serious or casual.',
  'After a good date, follow up within 24 hours with a specific next plan.',
];

// Roadmap
const phases = [
  Phase('Phase 1 · Build the base', [
    RoadStep(1, 'Pick your 4 daily non-negotiables; set a fixed wake time'),
    RoadStep(1, 'Choose your 3 regulars and go to the first of each'),
    RoadStep(2, 'Haircut, cut wardrobe to 5 good outfits, deep-clean your place'),
    RoadStep(2, 'Do the profile setup and post your first 3 photos'),
    RoadStep(3, 'Learn 3 names at every regular; start the Sunday routine'),
    RoadStep(4, 'First weekly review: keep what works, swap a regular you dread'),
  ]),
  Phase('Phase 2 · Get known', [
    RoadStep(5, 'Volunteer for a small role at one regular'),
    RoadStep(5, "Tell 3–5 trusted friends you're open to meeting someone"),
    RoadStep(6, 'Host your first small event; "bring a friend"'),
    RoadStep(7, "Connect on social with everyone you've met in person"),
    RoadStep(8, 'Make 2 group invitations to people from your regulars'),
  ]),
  Phase('Phase 3 · Invite', [
    RoadStep(9, 'Ask one woman you know out for coffee or a walk, one-on-one'),
    RoadStep(10, 'Host your second event; aim for a few new faces'),
    RoadStep(11, 'Keep 1–2 invitations a week going; follow up within 24 hours'),
    RoadStep(12, 'Full review, then set your next 12 weeks'),
  ]),
];

// Scorecard
const measures = [
  Measure('Non-negotiables hit', 'days, target 6 of 7'),
  Measure('Regulars attended', 'target 3'),
  Measure('New names learned', 'target 5+'),
  Measure('Real conversations', 'target 7+'),
  Measure('Posts + stories', 'target 1 post, 2 stories'),
  Measure('Invitations made', 'target 1–2 (from week 8)'),
];

const reviewQuestions = [
  'Where did I feel most like myself?',
  'Who did I enjoy seeing, and how do I see them again?',
  "What's one thing to do more of, and one to drop?",
];

// Videos
const videos = [
  Video('Unshakable confidence & masculine energy', 'Mark Sing',
      'https://youtu.be/yV4KUQKWfEk', 'Weeks 1–4 · Foundations',
      'Probably the most useful one. Ignore the "autopilot" claims: real confidence comes from keeping the daily habits.'),
  Video('Master your inner game', 'Brian Begin', 'https://youtu.be/-NvV4YvPt5Y',
      'Weeks 2–5 · Foundations',
      'Same territory as the first one. Skip the "biological level" hype and keep the one or two ideas you can actually use.'),
  Video('How to date online', 'Marni & Jamie', 'https://youtu.be/Ys1vmHgNPZw',
      'Week 2 · Visibility',
      "You're skipping apps, but the photo and bio tips apply directly to your profile setup."),
  Video('Escape the friend zone', 'Darren, Nikki & Marni',
      'https://youtu.be/_IRfvpGQPvc', 'Weeks 8–9 · Invitations',
      'Watch before your first one-on-one ask, to move from familiar to romantic clearly.'),
  Video('How to be a masterful lover', 'Helena Nista',
      'https://youtu.be/1_RKg2UlKko', 'Later · optional',
      "Not about meeting people. Save it for once you're dating someone."),
];

const callNote =
    'About the "book a call" offer: it\'s free, but expect a pitch for paid '
    "coaching. Go in knowing what you want, and don't decide on the call.";
