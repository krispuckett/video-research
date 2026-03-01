# Video Research

An [OpenClaw](https://github.com/openclaw) agent skill that fact-checks video content. Drop a YouTube link, get back a research-grade report with every claim verified against actual sources.

## Why This Exists

Someone sends you a health video. The host sounds confident. They cite "studies." They recommend supplements. You nod along, maybe even buy something.

But did that study actually say what they claimed? Was it a sample size of 12? Has it been replicated?

This skill does the tedious part — pulling the transcript, extracting every verifiable claim, running adversarial searches against each one, and telling you what holds up and what doesn't. No vibes. Just sources.

## What It Does

1. **Extracts** the transcript (via `summarize` CLI — tries multiple backends)
2. **Parses** every factual claim into categories: scientific, causal, statistical, recommendations
3. **Verifies** each claim with 2-4 web searches, including mandatory adversarial search
4. **Rates** each claim: SUPPORTED, PARTIALLY TRUE, MISLEADING, UNSUPPORTED, CONTRADICTED, CONTESTED, or OPINION
5. **Synthesizes** a structured report with sources for everything

No fabricated citations. No "it's generally known that..." Every verdict traces to a fetched source. If it can't verify something, it says so.

## Usage

Through OpenClaw, just ask:

> "Watch this video and fact-check it" + [URL]
>
> "What does this video claim and is it accurate?"
>
> "Verify this video, I mainly care about the nutrition claims"

The skill spawns as a sub-agent (transcripts + multi-claim research eats context fast) and delivers the report when done.

## What's Inside

```
SKILL.md                              # Main skill definition + workflow
references/claim-extraction.md        # How claims get parsed from transcripts
references/verification-methodology.md # Search strategy + source evaluation
scripts/extract-claims.sh             # Transcript extraction (tries 3 strategies)
```

## Setup

**Requirements:**
- [OpenClaw](https://github.com/openclaw) — the agent runtime
- `summarize` CLI — handles transcript extraction

```bash
brew install summarize
```

**Install the skill:**

Drop the `video-research` folder into your OpenClaw skills directory. The agent picks it up automatically.

## How Verification Works

Every high-priority claim gets hit with adversarial search. Not just "does evidence support this?" but "has this been debunked, criticized, or failed replication?" That's the part most people skip.

Claims get prioritized: central thesis first, then anything health/safety related someone might act on, then specific statistics, then everything else. It doesn't waste time verifying "exercise is good for you."

Source hierarchy matters too — a meta-analysis outranks a single study, which outranks a blog post citing another blog post. The skill tracks this.

## Limitations

Here's what this won't do:

- Replace your judgment. It verifies claims, not worldviews.
- Catch everything. Very niche or very recent claims may come back UNKNOWN. That's honest, not a failure.
- Verify subjective experience or future predictions.
- Work without a transcript. If extraction fails entirely, it'll tell you.

## License

MIT
