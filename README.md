# Social Agents Blueprint

How to build a group of AI agents that runs a social media account by itself: it researches, makes posts, checks them, publishes them, reads the numbers and changes its own plan.

This is the design behind two systems I built and run on a Mac Studio: **Jarvis**, which works through the Instagram app on a spare iPhone, and its successor **Socials**, which uses Instagram's API, a browser and the phone together. It has the ideas, the lessons and some templates, but not the code of those systems. Use it to build your own version, with the tools you like.

## The idea in one picture

```mermaid
flowchart LR
    R[Research] --> P[Plan]
    P --> C[Create]
    C --> Q{Check}
    Q -- fails --> C
    Q -- passes --> S[Finished posts]
    S --> U[Publish]
    U --> M[Measure]
    M --> L[Learn]
    L --> P
    L --> R
```

The loop matters more than any single model. A good picture is one post. A loop that notices what worked, and tries something new every day, is what makes an account grow.

## Who does what

| Agent | Job | Model |
|---|---|---|
| Researcher | Trends, similar accounts, the weekly look at the strategy | A strong one, such as Claude Opus or the largest GPT |
| Planner and writer | Picks today's ideas, writes scenes and captions | A faster, cheaper one, such as Claude Sonnet |
| Maker | Pictures, video, music | Local image and video models, sometimes cloud ones |
| Reviewer | Looks at the finished post and tries to find what is wrong | One that can see pictures, in a fresh session |
| Publisher | Sends the post and makes sure it arrived | No model. Plain code |
| Analyst | Reads the numbers, updates the rules | Plain code for the numbers, a model for the words |

The exact models of every job are in [Workflows, models and fallbacks](docs/08-workflows-and-models.md).

## Five things I would tell myself on day one

1. **Give the agents a goal and limits, not a style.** I chose the content for the first two weeks and it went nowhere. See the [case study](docs/07-case-study.md).
2. **Code decides, models suggest.** Limits, schedules and publishing are plain code. A model can never talk its way past them.
3. **The reviewer must be able to say no.** A slot that stays empty is better than a bad post.
4. **Look at shares and saves, not only views.** They tell you much earlier whether an idea works.
5. **Never send a post twice.** When you don't know whether it arrived, look first.

## Read in this order

1. [Architecture](docs/01-architecture.md): the parts and how they talk to each other
2. [From idea to post](docs/02-content-loop.md): planning, making and checking
3. [Learning](docs/03-learning.md): what to measure and how to decide
4. [Running day and night](docs/04-running-24x7.md): what breaks, and what to do about it
5. [Safety and platform rules](docs/05-safety-and-rules.md): read this before you automate anything
6. [Build your own](docs/06-build-your-own.md): a path in six steps
7. [Case study](docs/07-case-study.md): one account, 47 days, real numbers
8. [Workflows, models and fallbacks](docs/08-workflows-and-models.md): every job, who does it, and who steps in
9. [Local models](docs/09-local-models.md): what runs on the Mac, and what I learned from it

The [templates](templates/) folder has an account brief, a playbook, limits, a small database and four prompts to start from.

## What this is not

- Not a product, and not a promise of growth. Most posts stay small, and one account is not proof.
- Not a way around platform rules. The [safety page](docs/05-safety-and-rules.md) lists what to leave out.
- Not the only way. There are open source tools for making and scheduling posts. I built my own because I wanted to learn how it works.
