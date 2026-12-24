# From idea to post

## 1. Plan the day

The planner gets the brief, the playbook, the last posts with their numbers, and the idea bank. It returns a fixed form: slot, idea, format, why.

**The idea bank** holds each idea with a state: `trying`, `winner` or `dropped`.

- About two of three slots go to winners. Better ones come up more often.
- One of three goes to an idea that is still being tried. Without this the account gets stuck.
- A winner is a direction, not a stencil. Keep the reason why it worked and change the picture, the setting and the music.

## 2. Make drafts cheaply, finish only the best

1. Write the scene.
2. Make about three quick, low-quality versions.
3. Let a model that can see name the worst fault of each one, then pick the best.
4. Finish only that one.
5. For video, start from a still that already passed. A film can't be better than its first picture.

Put text on pictures with code, never with an image model. Models misspell words, and you can't move their text afterwards.

## 3. Check it like a stranger

The reviewer is a separate model call that has never seen the plan's good intentions. Three rules made it useful:

- **It must look for faults.** Ask "what is wrong here?" and not "is this good?". Models like to be kind.
- **It sees what the viewer sees.** For video that means about 20 frames from the finished film on one sheet.
- **It gives a score, and code compares it.** Below the limit (mine is 8 of 10) nothing goes out. A missing or broken answer counts as a no.

When it says no, change only the part it complained about: the words, one shot, the caption. After two tries take another idea.

Common faults to name in the prompt: extra limbs, figures that merge, text over the subject, text cut off, frozen or jumping video, a caption that promises something the picture doesn't show, a claim nobody checked.

## 4. Keep finished posts in reserve

Make posts ahead of time and keep a few on the shelf. When today's post fails its check at the last minute, the next finished one goes out. This one change solved most of my empty slots.

Mark posts that depend on a date, such as a holiday or news, so they never go out late.

## 5. Publish once

```mermaid
flowchart TB
    A[Passed review, slot is due] --> B{Within all limits?}
    B -- no --> Z[Wait]
    B -- yes --> C[Write down: sending]
    C --> D[Send]
    D --> E{Clear answer?}
    E -- yes --> F[Write down: published]
    E -- no --> G[Look at the profile]
    G -- it is there --> F
    G -- not there after a long wait --> A
```

Write "sending" in the database **before** you send. If the program dies in between, the next run knows it has to look first.
