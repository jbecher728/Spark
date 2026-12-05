// Content for the Reset tab. Every line is original.

class RoutineItem {
  final String id;
  final String title;
  final String sub;
  const RoutineItem(this.id, this.title, this.sub);
}

class PlanSection {
  final String heading;
  final List<String> steps;
  const PlanSection(this.heading, this.steps);
}

class ResetPlan {
  final String id;
  final String title;
  final String blurb;
  final List<PlanSection> sections;
  const ResetPlan(this.id, this.title, this.blurb, this.sections);
}

const resetIntro =
    'Discipline is not a personality trait. It is a loop you can build: small '
    'wins, earned rewards, and proof that you keep your word to yourself.';

// ---------- Today ----------

const dailyRoutine = [
  RoutineItem('morning', 'Phone-free first 30–60 minutes',
      'Water, daylight, a little movement. Your first win comes from you.'),
  RoutineItem('task', 'One task done before breakfast',
      'Chosen last night, under 20 minutes. A small win your brain counts.'),
  RoutineItem('move', 'Moved my body',
      'A walk, a workout or a stretch. 10 minutes counts.'),
  RoutineItem('deep', 'Deep work block finished',
      'Phone out of reach, one task, a timer on.'),
  RoutineItem('reward', 'Rewards earned, not taken early',
      'The good stuff came after the work.'),
  RoutineItem('audit', 'Night audit done',
      'Answer the three questions below before bed.'),
];

const auditPrompts = [
  'Today I finished…',
  'My hardest moment was…',
  'Tomorrow I will…',
];

const neverMissTwice =
    'Missed yesterday? That is fine. The rule is never miss two days in a row. '
    'On a bad day, do a smaller version so you never have a zero day.';

// ---------- Plans ----------

const resetPlans = [
  ResetPlan('weekend', 'One-weekend reset',
      'No January, no 90-day challenge. One focused weekend to clear your head and set up the week.', [
    PlanSection('Friday night', [
      'Clear and clean the room you wake up in',
      'Brain dump: write down everything on your mind',
    ]),
    PlanSection('Saturday', [
      'Walk 60–90 minutes somewhere green, no phone',
      'Clean up your feed: unfollow or mute what drains you',
      'Plan next week: one priority, three key tasks, time blocks',
    ]),
    PlanSection('Sunday', [
      'Write a few lines about who you are becoming',
      'Pick one habit and tie it to a cue ("after coffee, I read 10 pages")',
      'Set a 15-minute weekly check-in so the reset keeps going',
    ]),
  ]),
  ResetPlan('14day', '14-day reset',
      'Two weeks of simple rules for your mind, discipline and energy. Tick each once you are doing it daily.', [
    PlanSection('Reset your mind', [
      'Cut added sugar, fizzy drinks and sweet coffees',
      'Write what excites you, what you would fight for, and how you could help others',
      'No mindless scrolling or background noise',
    ]),
    PlanSection('Build discipline', [
      'Give one skill or project 1–3 focused hours a day',
      'Train daily (new to it? push-ups, squats and planks)',
      'Build meals around protein, whole foods and plenty of plants',
    ]),
    PlanSection('Recharge', [
      '7–9 hours of sleep: dark room, screens off an hour before bed, same wake time',
      'Finish one book in the 14 days',
      '20–30 minutes a day with no music or podcasts',
    ]),
    PlanSection('Lock it in', [
      'On day 14, write down what improved',
      'Decide which rules you keep from now on',
    ]),
  ]),
  ResetPlan('30day', '30-day reset',
      'Four weeks, one layer at a time. Do not start the next week until the last one feels normal.', [
    PlanSection('Week 1 · Foundation', [
      'Same wake time every day',
      'A 10-minute walk outside every morning',
      'Last hour before bed phone-free',
    ]),
    PlanSection('Week 2 · Upgrade', [
      'Journal for 10 minutes a day, even if it is messy',
      'Read 5 pages daily, any book',
      'Reset your room every Sunday',
    ]),
    PlanSection('Week 3 · Push through', [
      'Choose one skill and practice it daily',
      'Do one hard thing each day',
      'Spend less time with what drains you, more with what grows you',
    ]),
    PlanSection('Week 4 · Lock in', [
      'Write your goals down and keep them where you see them',
      'Review the month honestly',
      'Choose what continues next month',
    ]),
  ]),
  ResetPlan('sunday', 'Sunday 10-minute plan',
      'Run this every week so the week does not run you. Untick everything with Reset when you start fresh.', [
    PlanSection('Plan the week', [
      'Brain dump everything onto the page first',
      'Rate last week 1–10: energy, work, people, home, mind',
      'Pick your one priority for the week',
      'Choose the big three tasks that move it forward',
      'Give each of the three a time slot',
      'Decide what you will protect and what you will say no to',
    ]),
  ]),
  ResetPlan('evening', 'Home tired at 7 pm',
      'An evening routine for long workdays, so the night does not disappear into the couch.', [
    PlanSection('7:00 – 9:00 pm', [
      'Change clothes the moment you walk in',
      'Eat a real meal before you sit on the couch',
      'Take a 20-minute walk or stretch',
      'Do one small thing for your home',
    ]),
    PlanSection('9:00 – 10:30 pm', [
      'Prepare tomorrow in 10 minutes: clothes, bag, food, list',
      'Screens off 30–60 minutes before bed',
      'Read or do the night audit, then sleep',
    ]),
  ]),
  ResetPlan('shutdown', '5-minute night shutdown',
      'Three steps that help your mind switch off.', [
    PlanSection('Every night', [
      'Write tomorrow’s to-do list',
      'Make each item specific ("send the draft to Mike", not "work on project")',
      'Circle the one task that matters most',
    ]),
  ]),
  ResetPlan('mind7', '7-day mind reset',
      'A calm week to clear the noise. Tick each rule once you have kept it for all seven days.', [
    PlanSection('Rules for all 7 days', [
      'Wake at the same time, drink water, get daylight',
      'Eat lunch offline',
      'One walk outside every day',
      'Real meals, no grazing in front of a screen',
      'One in-person conversation a day',
      'No screens after 9 pm',
      'Five minutes of writing before bed',
    ]),
  ]),
];

// ---------- Check-ups ----------

/// Life check: rate each 1–5.
const lifeCheck = [
  ['Sleep', 'I sleep enough and wake at a steady time.'],
  ['Body & energy', 'I move most days and have energy for my life.'],
  ['Food', 'I mostly eat real meals, not whatever is fastest.'],
  ['Money', 'I know where my money goes and have some cushion.'],
  ['Work or study', 'My days move something forward that matters to me.'],
  ['Home & space', 'My space is clean enough to feel calm in.'],
  ['Close friendships', 'I have people I enjoy who make an effort back.'],
  ['Support circle', 'I know who I would call for a ride or a rough week.'],
  ['Mind & mood', 'I feel mostly steady, not stuck or overwhelmed.'],
  ['Direction', 'I know what I am working toward this season.'],
  ['Life admin', 'I can find my accounts, insurance and bill dates fast.'],
];

const lifeCheckTips = {
  'Sleep': 'Start with the Recharge part of the 14-day reset.',
  'Body & energy': 'Add a 10-minute walk to your daily routine.',
  'Food': 'Build meals around protein, whole foods and plants this week.',
  'Money': 'Write down every purchase for a week, then cut one thing.',
  'Work or study': 'Protect one deep work block a day.',
  'Home & space': 'Clear one zone completely in the next 24 hours.',
  'Close friendships': 'Text a friend you miss with a specific plan.',
  'Support circle': 'Name two people you could call, and check in with one.',
  'Mind & mood': 'Try the 7-day mind reset, and talk to someone if it lasts.',
  'Direction': 'Take the Finding direction module and pick one 90-day goal.',
  'Life admin': 'Set up account recovery and put key details in one place.',
};

/// Energy check: yes/no signs of running on empty.
const energyCheck = [
  'I put off tasks that feel heavy, even simple ones.',
  'I am busy all day but cannot say what I got done.',
  'Small decisions, like what to eat, feel exhausting.',
  'I am harder on myself than anyone else is.',
  'I wake up tired even after enough sleep.',
  'Things I used to enjoy feel flat.',
  'I rely on scrolling to switch off.',
];

String energyResult(int yes) {
  if (yes <= 2) {
    return 'Doing okay. Keep your routine steady and protect your sleep.';
  }
  if (yes <= 4) {
    return 'Running low. Slow down a little: fewer commitments, earlier nights, more time outside. The Hard resets module can help.';
  }
  return 'Running on empty. Lower the bar for a while, drop what you can, and rebuild in small steps. If this has lasted for weeks, talk to a doctor or counselor.';
}

/// Honest questions: reflection prompts, one at a time.
const reflectionPrompts = [
  'What did I keep saying yes to this year that I wish I had refused?',
  'What am I pretending not to know?',
  'What does one ordinary good day look like a year from now?',
  'If someone saw my screen time, what would they think I value?',
  'When did I last do something that scared me?',
  'Am I protecting my peace, or hiding from my potential?',
  'What would I try tomorrow if nobody was watching?',
  'What have I learned to put up with?',
  'If a smart friend ran my life for a year, what would they cut first?',
  'What would I do this week if I trusted myself?',
  'Which habit would my future self thank me for?',
  'Who leaves me feeling better after we talk?',
  'What am I waiting to feel ready for?',
  'What story about myself am I ready to stop telling?',
  'What does my life look like in five years if nothing changes?',
  'What would make me proud of this month?',
  'What is one thing I keep starting over? What would make it stick?',
  'Where did I feel most like myself this week?',
  'What do I want more of before the year ends?',
  'What am I done with?',
];
