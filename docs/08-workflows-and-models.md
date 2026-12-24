# Workflows, models and fallbacks

What runs today, as of December 2026. Models change every few months, so copy the **pattern**: an ordered list behind every job, and a clear answer to "what if all of them fail?".

There are two systems. **Jarvis** is the older one and drives the Instagram app on a spare iPhone. **Socials** is the newer one and works mainly through Instagram's API, with a browser and the phone where the API has a gap. Socials learns from Jarvis's history and is taking over its work.

## Socials: language models

Read each row from left to right. The next model takes over when the one before it fails, has reached its limit, or gives an answer that can't be used.

| Workflow | First | Second | Third | If all fail |
|---|---|---|---|---|
| **Plan** the day and choose ideas | GPT-6.2 Sol | GPT-6.1 Terra, then Claude Sonnet 5.6 | Qwen 4 35B, local | Finished posts from the shelf go out |
| **Produce**: scenes, scripts, picture descriptions | GPT-6.2 Sol | Claude Sonnet 5.6 | Qwen 4 35B, local | The slot is tried again later |
| **Caption** and hashtags | GPT-6 Luna | Claude Haiku 5.5 | Qwen 4 35B, local | The finished video is kept, and only the caption is written again |
| **Research** and weekly strategy | GPT-6.3 Astra, high effort | Claude Sonnet 5.6, high effort | none | It waits. Old decisions stay |
| **Review** of finished posts | GPT-6.2 Sol, high effort | Claude Sonnet 5.6 | Qwen 4 35B, local, in an emergency only and with extra checks | Nothing is published |
| **Replies** to comments on own posts | GPT-6 Luna | Claude Haiku 5.5 | none | Comments wait |

Three details that make this work:

- **The order can swap.** When the first subscription is using up its week too fast, the one with more left is asked first.
- **Little left means less work.** Then only posts are made. Research, strategy and music wait until the limit is back.
- **The local reviewer is stricter.** It looks at the whole picture twice, then at single things such as text over a figure or the number of arms.

## Socials: pictures, video and sound

| Workflow | First choice | Fallbacks, in order |
|---|---|---|
| **Still picture** | Qwen-Image 2.1, three quick versions with 8 steps, and the best one wins | The scene told in other words, once. Then one slow picture from each model on the account's list: Qwen-Image with 25 or 35 steps, Ideogram 4.6, a cloud image model |
| **Clip from a still** | A cloud video model (Kling 3.0 or Seedance 2.0), if the account has a budget for it | LTX-2.3 on the Mac, up to three drafts. Then a camera move through the still with Depth Anything V2. Then a plain slow zoom |
| **Two figures meet** | Kling 3.0 | Two 3D figures filmed in Blender. Then the still with moving light |
| **3D figures** | Qwen-Image draws one, BiRefNet cuts it out, TRELLIS.2 turns it into a 3D model, Blender films it | If Blender fails, the next try is a normal pair |
| **Short story in 12 shots** | A cloud image model draws all scenes on one sheet, and LTX-2.3 films each one | If the budget allows, a cloud video model films the whole sheet instead |
| **Question and answer with one face** | Qwen-Image and LTX-2.3 | The face stays still |
| **Quiz with four pictures** | Qwen-Image. Code sets the text | Only the text is made again, smaller |
| **Daily news in a small block town** | Free news feeds, a script from the *Produce* models, 3D scenes in Blender | None yet. The slot takes the next finished post. The same scene can also be drawn as manga, a cartoon or a still comic |
| **Verse on a calm picture** | A fixed table of texts with sources, one picture | No model ever writes the verse |
| **Reel from own photos** | ffmpeg templates that fill the whole screen | A single photo |
| **Music** | A song from Instagram's library through the API | The phone adds it. Then the Reel's own sound: ACE-Step 1.5 or public domain music |
| **Publishing** | Instagram's API | Tried again before the final step. After an unclear answer it looks at the profile first |
| **Statistics** | Instagram's API | The next reading |
| **Reading comments** | The phone | They wait for the next free turn |
| **Repairing its own code** | A strong model writes the change, tests decide | Everything is undone |

## Jarvis: one agent run per job

Every job is one run of Claude Code with its own prompt, a list of allowed commands and a time limit.

| Job | How often | Model | If the limit is reached |
|---|---|---|---|
| **Make the day's Reels** | every morning | Claude Opus 5.5 | Waits |
| **Publish a finished Reel** | at each slot | Claude Opus 5.5 | Qwen 4 35B, local |
| **Reply** to comments on own posts | a few times a day | Claude Haiku 5.5 | Qwen 4 35B, local |
| **Caption** for posts I publish by hand | when there is one | Claude Sonnet 5.5 | Waits |
| **Study similar accounts**, reading only | every 2 days | Claude Sonnet 5.5 | Waits |
| **Growth review** | every 3 days | Claude Opus 5.5 | Waits |
| **One bigger Reel** | every 3 days | Claude Opus 5.5 with cloud image and video models | LTX-2.3 on the Mac |
| **Improve** its own prompts, rules and code | every day | Claude Opus 5.5, high effort | Waits |
| **Repair** after a crash | at once, at most 3 a day | Claude Opus 5.5 | Waits |
| **Read statistics** | every 4 hours | none, a script | The next reading |

## What I would copy

1. **Match the model to the job.** Haiku handled short replies well for a few cents a run. Sonnet did scripted phone work at about a quarter of what Opus cost.
2. **Turn long phone work into one command.** Sonnet failed when it had to tap step by step, and passed once a script did the tapping.
3. **Decide what may run on the local model.** Publishing something that already passed its review: yes. The weekly strategy: no.
4. **Use a different model for the review** than for the writing when you can. It is less in love with the text.
