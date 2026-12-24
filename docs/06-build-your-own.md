# Build your own

Each step is useful by itself. Don't start the next one before the current one has run quietly for a few days.

## What you need

- A computer that is always on. For local image and video models, one with a lot of graphics or unified memory. For cloud models, almost anything works.
- Python (or your favourite language), SQLite and ffmpeg.
- Access to one language model, and later a second one.
- An Instagram **professional** account (business or creator).

## Step 1: Publish one post with code

Start here, because everything else depends on it.

1. Create an app at Meta for developers and add the [Instagram API with Instagram Login](https://developers.facebook.com/docs/instagram-platform/instagram-api-with-instagram-login/). It doesn't need a Facebook Page.
2. For your own accounts, [Standard Access is enough](https://developers.facebook.com/docs/instagram-platform/overview/), so there is no app review.
3. Permissions: `instagram_business_basic`, `instagram_business_content_publish`, and `instagram_business_manage_insights` for the numbers.
4. [Publishing a Reel](https://developers.facebook.com/docs/instagram-platform/content-publishing/) takes three calls:
   - `POST /<IG_ID>/media` with `media_type=REELS`, `video_url`, `caption`, `is_ai_generated`
   - `GET /<CONTAINER_ID>?fields=status_code` until it says `FINISHED`
   - `POST /<IG_ID>/media_publish` with `creation_id`

Good to know:

- Instagram fetches the file itself, so the video needs a **public web address** for a short time. A storage bucket works well.
- The long-lived key lasts 60 days. Renew it with code before it ends.
- There is a daily limit for posts. Meta's page names both 100 and 50, so ask `GET /<IG_ID>/content_publishing_limit` for yours. A good account needs only a few a day anyway.

## Step 2: Let an agent write, and you decide

- Fill in the [account brief](../templates/account-brief.md).
- Build the planner and the writer. Save everything as drafts.
- Read each draft and note why you say no. These notes become the reviewer's rules.

## Step 3: Make pictures and check them

- One image model, one format. Resist the urge to build five.
- Add the [reviewer](../templates/prompts/reviewer.md) and compare its verdicts with yours for a week or two.
- When you agree nearly every time, let it decide.

## Step 4: A schedule and a shelf

- A scheduler that runs every few minutes, limits in code, a pause button.
- Finished posts for a few days ahead.
- "Look first, never send twice."

## Step 5: Learn

- Read the numbers every few hours into the database.
- Add the idea bank and the daily look at recent posts.
- After about 30 posts, add the [weekly review](../templates/prompts/weekly-review.md).

## Step 6: More of everything

Only now: video, more formats, a second account, other platforms, replies to comments, self-repair.

## The main loop, in short

```python
# Runs every few minutes, then ends. Pseudocode.
def tick():
    if paused() or not lock("tick"):
        return
    settle_uncertain_posts()          # look at the profile before anything else
    for account in accounts():
        read_numbers_if_due(account)
        if slot := due_slot(account):
            post = ready_post(account, slot) or next_from_shelf(account)
            if post and within_limits(account, post):
                note(post, "sending")
                answer = send(post)
                note(post, "published" if answer.clear else "uncertain")
        if shelf_is_low(account) and gpu_is_free():
            idea = plan(account)      # model, answer in a fixed form
            draft = make(idea)
            verdict = review(draft)   # another model call, looks for faults
            if verdict.passed and verdict.score >= limits(account).lowest_score:
                put_on_shelf(draft)
            else:
                remember_why(idea, verdict)
        learn_if_due(account)         # daily and weekly
```

## Mistakes you can skip

- Building many formats before one works.
- Letting a model decide something a line of code could decide.
- Changing five things after one good post.
- Running one huge agent with a huge prompt. Small tasks with the right facts are cheaper, and you can fix them.
- Looking at the numbers every hour.
