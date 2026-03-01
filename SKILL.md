---
name: video-research
description: >
  Analyze and fact-check video content. Extracts transcript, identifies claims,
  cross-references against published research, and delivers a verified analysis.
  Triggers on: "watch this video and fact-check it", "what does this video say
  and is it accurate", "research what this video claims", "verify this video",
  "analyze this YouTube video", or any YouTube/video URL with a request to
  analyze, verify, or cross-reference.
---

# Video Research

Extract, analyze, verify, and synthesize video content into a research-grade report.

## CRITICAL: Sub-Agent Only

**This skill MUST run as a sub-agent via `sessions_spawn`.** Video transcripts + multi-claim
research will consume enormous context. Never run this in main session.

If triggered in main session, immediately spawn a sub-agent with the video URL and any
user focus areas, then return control.

## Overview

1. **Extract** — Pull transcript via `summarize` CLI
2. **Analyze** — Parse transcript into verifiable claims, recommendations, and references
3. **Verify** — Cross-reference each claim against published research
4. **Synthesize** — Produce structured report with confidence levels
5. **Deliver** — Save to Craft as a collection item

## Phase 1: Extract Transcript

```bash
# Primary: extract raw transcript
summarize "<URL>" --youtube auto --extract

# If that fails, try with yt-dlp backend
summarize "<URL>" --youtube yt-dlp --extract

# If transcript extraction fails entirely, get a detailed summary instead
summarize "<URL>" --youtube auto --length xxl
```

**Important:** The flag is `--extract` (NOT `--extract-only`). This prints extracted
content and exits without LLM summarization.

For non-YouTube videos, `summarize` handles generic URLs too — same flags apply.

If all extraction fails, inform the user and offer to analyze from a manual transcript
or summary they provide.

## Phase 2: Claim Extraction

Read `references/claim-extraction.md` for the full methodology.

Parse the transcript systematically to identify:

### Claim Categories

| Category | Description | Example |
|----------|-------------|---------|
| **Scientific** | Empirical claims about how the world works | "Vitamin D reduces inflammation by 40%" |
| **Causal** | X causes/prevents Y | "Cold exposure increases brown fat activation" |
| **Statistical** | Specific numbers, percentages, studies | "A 2023 Stanford study showed..." |
| **Recommendation** | Do/use/buy X | "Everyone should take magnesium glycinate" |
| **Historical** | Claims about past events or people | "Einstein failed math as a child" |
| **Mechanistic** | How something works biologically/technically | "Creatine works by saturating phosphocreatine stores" |
| **Authority** | Appeals to experts or institutions | "According to Dr. Huberman..." |
| **Comparative** | X is better/worse than Y | "Whey isolate is superior to concentrate" |

### Extraction Rules

1. **One claim per entry.** If a sentence contains two claims, split them.
2. **Preserve specificity.** "Reduces risk by 30%" is a different claim than "reduces risk."
3. **Note timestamps** when available (YouTube transcripts often include them).
4. **Flag compound claims** — claims that chain multiple assertions ("X causes Y which leads to Z").
5. **Capture context** — what was the speaker's point? A claim in passing differs from a thesis.
6. **Distinguish assertion from citation** — "studies show X" vs "I think X" are different confidence tiers.

### Prioritization

Not all claims need equal verification effort. Prioritize:

1. **Central thesis claims** — what the video is fundamentally arguing
2. **Health/safety claims** — anything someone might act on
3. **Specific statistics or study citations** — verifiable and impactful
4. **Surprising or counterintuitive claims** — higher prior of being wrong

De-prioritize:
- Obvious/uncontroversial statements
- Pure opinion clearly framed as opinion
- Entertainment/humor segments

If the user provided a **focus area** ("I mainly care about X"), weight extraction
and verification heavily toward that topic.

## Phase 3: Verification

Read `references/verification-methodology.md` for the full methodology.

For each prioritized claim, execute this verification loop:

### 3a. Search Strategy (per claim)

Run 2-4 searches per claim with varied framing:

```
1. Direct: "[claim topic] research evidence"
2. Academic: "[claim topic] systematic review OR meta-analysis"
3. Adversarial: "[claim topic] debunked OR criticism OR myth"
4. Specific: If a study was cited, search for it directly
```

**Adversarial search is MANDATORY.** Every claim must be tested against counter-evidence.

### 3b. Source Hierarchy

Evaluate sources in this order of reliability:

1. **Meta-analyses / systematic reviews** (strongest)
2. **Peer-reviewed replicated studies**
3. **Peer-reviewed single studies** (replication crisis caveat)
4. **Official guidelines** (WHO, NIH, professional bodies)
5. **Expert commentary in credible outlets**
6. **Quality journalism** (that cites primary sources)
7. **Popular science content** (weakest — often distorts findings)

### 3c. Verification Verdicts

For each claim, assign one verdict:

| Verdict | Criteria |
|---------|----------|
| **SUPPORTED** | Multiple independent quality sources confirm. Adversarial search found no serious challenges. |
| **PARTIALLY TRUE** | Core idea has support but details are wrong, exaggerated, or oversimplified. |
| **MISLEADING** | Technically contains truth but framed to imply something unsupported. |
| **UNSUPPORTED** | No quality evidence found. May be true but can't be verified. |
| **CONTRADICTED** | Quality evidence directly opposes the claim. |
| **CONTESTED** | Genuine expert disagreement exists. Present both sides. |
| **OPINION** | Stated as fact but is fundamentally a value judgment or preference. |

### 3d. Confidence Levels

Separate from verdict — how confident are we in our verification?

- **HIGH** — Multiple independent sources checked, clear picture
- **MEDIUM** — Some sources checked, reasonable but incomplete picture
- **LOW** — Limited sources available, extrapolating
- **UNKNOWN** — Couldn't find sufficient evidence either way

### 3e. Anti-Hallucination Rules

These are **non-negotiable**:

1. **Every verification must trace to a fetched source.** No "it's generally known that..."
2. **Never fabricate study details.** If you can't find the cited study, say so.
3. **Never invent statistics.** If a claim cites "30%" and you can't verify, don't substitute.
4. **Distinguish your inference from source claims.** "Source X states..." vs "This suggests..."
5. **When uncertain, say uncertain.** "UNKNOWN" is a valid and honest verdict.

## Phase 4: Health Profile Check

**If the video is health-related**, read `~/clawd/memory/health-profile.md` and flag any
recommendations that conflict with Kris's known constraints:

- Cow dairy intolerance
- No NSAIDs
- Iron protocol (low ferritin)
- SIBO treatment
- Chronic fatigue
- Any medications or supplements listed

Add a **"Personal Relevance"** section to the report noting conflicts and considerations.

## Phase 5: Synthesis

Produce the final report in this structure:

```markdown
# Video Analysis: [Video Title]

**Source:** [URL]
**Creator:** [Channel/Person]
**Date:** [Publication date if available]
**Duration:** [Length]
**Analysis Date:** [Today]
**Focus:** [User's focus area, or "General"]

## Executive Summary
[3-5 sentences: What the video argues, overall accuracy assessment, key takeaways]

## What the Video Got Right
[Claims that are well-supported, with sources]

## What the Video Got Wrong or Oversimplified
[Claims that are contradicted, misleading, or partially true — with corrections and sources]

## What the Video Missed
[Important context, caveats, or counter-evidence the video didn't mention]

## Claim-by-Claim Analysis

### Claim 1: "[Exact or paraphrased claim]"
- **Timestamp:** [if available]
- **Category:** [Scientific/Causal/Statistical/etc.]
- **Verdict:** [SUPPORTED/PARTIALLY TRUE/MISLEADING/etc.]
- **Confidence:** [HIGH/MEDIUM/LOW/UNKNOWN]
- **Evidence:** [What sources say, with citations]
- **Counter-evidence:** [What adversarial search found]
- **Assessment:** [Brief synthesis]

### Claim 2: ...
[Repeat for each verified claim]

## Personal Relevance
[Only if health-related — conflicts with health profile, considerations]

## Sources
[Numbered list of all sources consulted with URLs]

## Methodology Note
[Brief: how many claims extracted, how many verified, search strategy, limitations]
```

## Phase 6: Deliver to Craft

**MANDATORY.** Every video research report gets delivered to Craft automatically — never wait for the user to ask.

Add to the **Rivendell Research collection** (`1ccb3ba7-695e-9ecf-f838-fd87c3a5109a`) as a proper collection item.

```bash
# Step 1: Create collection item
mcporter call craft.collectionItems_add --args '{
  "collectionBlockId": "1ccb3ba7-695e-9ecf-f838-fd87c3a5109a",
  "items": [{
    "source": "[Video Title — Speaker (Org)]",
    "properties": {
      "type": "Video",
      "link": "[YouTube URL]",
      "key_insights": "[2-3 sentence summary of key findings]",
      "added": "[YYYY-MM-DD]"
    }
  }]
}' --timeout 15000

# Step 2: Add full report content to the collection item page
# Use the item ID returned from step 1
mcporter call craft.markdown_add --args '{
  "markdown": "[full report markdown]",
  "position": {"pageId": "[ITEM_ID_FROM_STEP_1]", "position": "end"}
}' --timeout 30000
```

**Include the Craft deep link in your output:** `craftdocs://open?blockId=[ITEM_ID]`

**If Craft delivery fails**, save locally and inform the user. But always attempt Craft first.

## Handling Different Video Types

### Health/Medical Videos
- Extra scrutiny on dosage claims, mechanism claims, "studies show" assertions
- Always run health profile check (Phase 4)
- Prioritize meta-analyses and clinical guidelines over individual studies
- Flag anything that could be dangerous if acted on incorrectly

### Tech/Programming Videos
- Verify against official documentation
- Check version-specific accuracy (tech moves fast)
- Note if advice is opinionated vs. best-practice

### Business/Productivity Videos
- Higher tolerance for opinion — much of business is subjective
- Verify any cited statistics or case studies
- Note survivorship bias in success stories

### History/Documentary
- Cross-reference dates, names, events against multiple sources
- Note when "history" is being editorialized
- Check for anachronisms or presentism

### General Knowledge / "Did You Know"
- These often have the highest error rate — verify everything
- Common pattern: real kernel of truth wildly distorted

## User Focus Areas

When the user says something like "watch this but I mainly care about the nutrition claims":

1. Still extract ALL claims (completeness)
2. Verify focused claims thoroughly (3-4 searches each)
3. Verify non-focused claims lightly (1-2 searches each)
4. Lead the report with focused findings
5. Relegate non-focused findings to a condensed section

## Error Handling

| Problem | Action |
|---------|--------|
| Transcript extraction fails | Try yt-dlp backend, then fall back to `--length xxl` summary |
| Video is very long (>2hr) | Focus on first pass with summary, then drill into specific segments |
| Too many claims (>20) | Group similar claims, prioritize central thesis + health/safety |
| Claim is too vague to verify | Note as "UNVERIFIABLE — claim too vague" and move on |
| Cited study doesn't exist | Explicitly note: "Referenced study could not be located" |
| Craft delivery fails | Save locally, inform user |

## Quality Checklist (Before Delivery)

- [ ] Every verdict has at least one fetched source backing it
- [ ] Adversarial search was run for all major claims
- [ ] No fabricated statistics or study details
- [ ] Health profile checked (if health video)
- [ ] Report follows the template structure
- [ ] Sources section has actual URLs
- [ ] Executive summary is honest about overall accuracy
