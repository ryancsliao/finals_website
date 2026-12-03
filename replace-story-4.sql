-- Stories We Never Told: swap story 4 (the Excel story) for the hiking story.
-- Paste into Supabase > SQL Editor > New query, then click Run. The other seven stories and their responses are not touched.

delete from public.responses where story = 'story-04';

update public.stories set
  title = $q$I told my crush I "love hiking"$q$,
  body = $q$Sophomore year I had a huge crush on a guy from my Spanish class. When he mentioned he hiked every weekend, I heard myself say, "Oh my god, me too, I love hiking." My hiking experience at that point: walking uphill to the dining hall, complaining.

A week later he texted: "There's a 12-mile trail Saturday, 6 a.m. start. You in?" I did not own hiking boots. I owned one pair of white Converse and a lot of confidence I had not earned.$q$,
  question = $q$What would you do?$q$,
  options = $q$["Admit I'd never really been hiking", "Say yes and figure it out", "Fake a cold on Friday night"]$q$::jsonb,
  actual = 1,
  outcome = $q$I said yes. I bought "trail shoes" Friday night that turned out to be running shoes. By mile four I had two blisters and had eaten all my snacks. By mile seven I confessed, mostly because I was sitting on a rock and could not get up. He laughed so hard he had to sit down too, then admitted he had exaggerated how often he went. We finished the trail at about the speed of a turtle. We dated for a year and a half. I still hate hiking.$q$,
  now_note = null
where id = 'story-04';
