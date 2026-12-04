# Spark

Random ideas, one tap at a time:

- **Hooks**: open-loop lines that start a story, post or talk and hold attention until you pay them off.
- **Grow**: small self-improvement actions across the six areas of life.
- **Create**: projects, writing prompts, conversation starters and things to try.

Ideas never repeat until you've seen the whole set. Star ideas to save them. Everything stays on the device: no account, no tracking.

## Off-Market tab

A 12-week program for building a sober, social life worth joining: daily foundations, weekly regulars, an honest profile and low-pressure invitations. It has checklists, a weekly scorecard, matched videos, and Spark buttons that pull ideas fitting each section. The Course tab has 8 modules (Relationships, Reading people, From texting to real life, Conversation, Friendship and belonging, Confidence and mindset, Boundaries and conflict, Discipline and direction), each with lessons and a quiz. Edit `lib/program_content.dart`, `lib/course_content.dart` and `lib/quiz_content.dart` to change it. Add new lessons at the end of the list so saved progress stays correct.

## Other apps

About > "Try our other apps" links to Shell and BodiZen, with a web app and Android APK link for each.

## Builds

Every push to `main` runs GitHub Actions, which:
- builds an arm64 Android APK and attaches it to a new GitHub Release
- builds the web app and publishes it to GitHub Pages

Edit `lib/ideas.dart` to add or change ideas.
