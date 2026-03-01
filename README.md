# Video Research

A SKILL.md-compatible skill that fact-checks video content. Drop a YouTube link, get back a verified report with every claim checked against actual sources.

## The Problem

Someone sends you a health video. The host sounds confident. They cite "studies." They recommend supplements. You nod along.

But did that study actually say what they claimed? Was it a sample size of 12? Has it been replicated?

This skill does the tedious part — pulling the transcript, extracting every verifiable claim, running adversarial searches, and telling you what holds up. No vibes. Just sources.

## What It Does

1. **Extracts** the transcript via `summarize` CLI
2. **Parses** every factual claim into categories (scientific, causal, statistical, recommendations)
3. **Verifies** each claim with 2-4 searches, including mandatory adversarial search
4. **Rates** each claim: SUPPORTED, PARTIALLY TRUE, MISLEADING, UNSUPPORTED, CONTRADICTED, CONTESTED, or OPINION
5. **Saves** a structured markdown report with sources for everything

No fabricated citations. Every verdict traces to a fetched source. If it can't verify something, it says so.

## Install

```bash
# Clone it
git clone https://github.com/krispuckett/video-research.git

# Reference SKILL.md from your project or global config
# In your project's CLAUDE.md or ~/.claude/CLAUDE.md:
echo "Read ~/path/to/video-research/SKILL.md for video analysis tasks" >> CLAUDE.md
```

Works with Claude Code, Codex, or any agent that supports the SKILL.md format.

## Requirements

- [`summarize`](https://github.com/summarize) CLI for transcript extraction
- Web search capability (for claim verification)

```bash
brew install summarize
```

## Usage

Ask your agent:

> "Watch this video and fact-check it" + [URL]
>
> "What does this video claim and is it accurate?"
>
> "Verify this video, I mainly care about the nutrition claims"

The skill should run as a sub-agent or background task — transcripts plus multi-claim research eats context fast.

Reports save as local markdown files by default. Customize Phase 6 in SKILL.md to deliver wherever you want (Craft, Notion, Obsidian, whatever).

## What's Inside

```
SKILL.md                                # Main skill definition + workflow
references/claim-extraction.md          # How claims get parsed from transcripts
references/verification-methodology.md  # Search strategy + source evaluation
scripts/extract-claims.sh               # Transcript extraction helpers
```

## How Verification Works

Every high-priority claim gets adversarial search. Not just "does evidence support this?" but "has this been debunked, criticized, or failed replication?" That's the part most people skip.

Claims get prioritized: central thesis first, then health/safety stuff someone might act on, then specific statistics, then everything else. It doesn't waste time verifying "exercise is good for you."

Source hierarchy matters — a meta-analysis outranks a single study, which outranks a blog post citing another blog post.

## Limitations

Here's what this won't do:

- Replace your judgment. It verifies claims, not worldviews.
- Catch everything. Niche or very recent claims may come back UNKNOWN. That's honest.
- Verify subjective experience or future predictions.
- Work without a transcript. If extraction fails entirely, it'll tell you.

## License

MIT
