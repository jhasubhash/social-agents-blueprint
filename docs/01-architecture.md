# Architecture

## The parts

```mermaid
flowchart TB
    T[Scheduler<br/>runs every few minutes] --> W[Jobs]
    W --> A[Agents<br/>research, plan, write, review]
    W --> G[Makers<br/>pictures, video, music]
    W --> X[Publisher]
    A <--> D[(Database<br/>one per system)]
    G --> F[Files<br/>finished posts]
    X --> D
    F --> X
    X --> I[Platform]
    I --> N[Numbers reader]
    N --> D
    O[Your app or dashboard] <--> D
```

- **Scheduler.** A small program that starts every few minutes, looks at what is due, does it and ends. On a Mac this is a LaunchAgent, on Linux cron or a systemd timer. Short runs recover from a crash much better than one program that runs forever.
- **Database.** One SQLite file is enough. Every idea, draft, post, number and decision goes in. If it isn't in the database, the agents don't know it.
- **Agents.** A model call with a clear task, only the facts it needs, and an answer in a fixed form (JSON). They don't chat with each other. They read from the database and write to it.
- **Makers.** Programs that turn a scene description into files.
- **Publisher.** Plain code. It sends only posts that passed the review, and keeps the limits.
- **Dashboard.** Shows what happened and why, and has a pause button. You will need both.

## One folder per account

Each account has its own brief, playbook, limits and history. The brief is yours and the agents never change it. The playbook is theirs and changes all the time. Start with the [templates](../templates/).

## Three ways to reach a platform

| Way | Good for | Weak spots |
|---|---|---|
| **Official API** | Publishing, statistics | Doesn't offer everything the app does |
| **Browser automation** (through an MCP server) | Websites without an API, research on public pages | Breaks when the page changes. Many sites forbid it, so read their terms |
| **A spare phone**, controlled over USB | What only the app can do | Slow, fragile, one task at a time. The same terms apply |

I started with the phone alone, then moved publishing and statistics to the API. That was the biggest gain in reliability. **Start with the API** and add another way only for something you really miss.

## Which model for which job

- **Strong and slow** for rare decisions with a big effect: research, the weekly strategy.
- **Fast and cheap** for everyday work: captions, scenes, sorting trends.
- **No model at all** for anything code can do: dates, limits, counting, publishing, text on pictures.
- **Keep a second provider.** Every subscription and API has limits. Put an ordered list behind each job, for example first choice, second choice, a local model. The local one keeps the lights on. See [the full list](08-workflows-and-models.md).

## Local or cloud for pictures and video

| | Local | Cloud |
|---|---|---|
| Cost per try | Only power and time | Credits for every try |
| Good at | Many quick versions, trying styles | Difficult movement, several figures in one scene |
| Needs | A machine with a lot of memory. Mine has 64 GB | A budget with a hard daily limit |

What works well: many cheap local drafts, and the cloud only for ideas that have already earned it.

Only one job at a time should use the graphics chip. Use one lock file that every program respects.
