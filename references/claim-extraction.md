# Claim Extraction Methodology

How to systematically parse a video transcript into verifiable claims.

## Step 1: First Pass — Segment the Transcript

Break the transcript into logical segments:

1. **Introduction/Hook** — What's the video promising?
2. **Background/Context** — Setting up the topic
3. **Core Content** — The main arguments and claims (largest section)
4. **Recommendations/Takeaways** — What the viewer should do
5. **Conclusion/CTA** — Wrap-up (usually low-value for verification)

This prevents getting lost in a wall of text and helps prioritize.

## Step 2: Identify Claim Signals

Look for linguistic markers that signal verifiable claims:

### Strong Signals (Almost always a claim)
- "Studies show..." / "Research has found..."
- "X percent of..." / "X times more likely..."
- Specific numbers, dosages, timeframes
- "The science is clear..." / "It's been proven..."
- Named researchers, institutions, or journals
- "A [year] study in [journal]..."

### Medium Signals (Often a claim, check context)
- "X causes/prevents/reduces Y"
- "The best way to..." / "You should..."
- "Most people don't know..."
- "Contrary to popular belief..."
- Comparisons: "X is better than Y"
- "The problem with X is..."

### Weak Signals (May be opinion, verify framing)
- "I think..." / "In my experience..."
- "It seems like..." / "There's some evidence..."
- Hedged language with qualifiers
- Personal anecdotes presented as general truth

### Not Claims (Skip)
- "Welcome back to the channel"
- "Hit subscribe"
- "Let me know in the comments"
- Pure transitions ("Now let's talk about...")
- Jokes/entertainment segments (unless they contain factual assertions)

## Step 3: Extract and Categorize

For each identified claim, create an entry:

```
Claim: [Exact quote or close paraphrase]
Timestamp: [If available]
Category: [Scientific/Causal/Statistical/Recommendation/Historical/Mechanistic/Authority/Comparative]
Specificity: [Specific (verifiable) / Vague (harder to verify) / Unfalsifiable (can't verify)]
Speaker Confidence: [Stated as fact / Hedged / Cited source / Personal opinion]
Priority: [High / Medium / Low]
Context: [What point was the speaker making?]
```

## Step 4: Merge and Deduplicate

Speakers often repeat claims in different words. Merge duplicates but note if a claim
was made more emphatically or with different specificity in different places.

Example:
- "Cold exposure activates brown fat" (minute 3)
- "When you take a cold shower, your brown fat fires up and burns calories" (minute 12)

→ Merge into one claim with the more specific version, note both timestamps.

## Step 5: Build the Verification Queue

Order claims for verification:

1. **Central thesis** — the main argument of the video
2. **Health/safety actionable** — things a viewer might do based on this
3. **Specific statistics** — exact numbers are verifiable
4. **Named studies** — can be looked up directly
5. **Causal claims** — "X causes Y" has strong implications
6. **Background assertions** — supporting claims that build the argument
7. **Opinion/preference** — lowest priority, note as opinion

## Common Patterns by Video Type

### Health/Fitness Videos
- Heavy on mechanistic claims ("X works because of pathway Y")
- Often cite studies without full details (just "a study" or "researchers found")
- Dosage recommendations that may not match clinical evidence
- Before/after claims (usually anecdotal)
- Supplement recommendations (check for sponsorship)

### Tech Videos
- "This is the best tool for X" (comparative, often opinion)
- Performance claims ("10x faster")
- Compatibility claims ("works with everything")
- Security claims ("completely secure/private")

### Business/Finance Videos
- Income/revenue claims (often cherry-picked timeframes)
- "Passive income" framing (verify what "passive" means)
- Tax/legal claims (jurisdiction-dependent)
- Success attributions (survivorship bias)

### Science/Education Videos
- Simplifications that cross into inaccuracy
- Outdated findings presented as current
- Conflating correlation with causation
- Missing effect sizes (saying something "works" without magnitude)

## Handling Sponsored Content

If the video contains sponsorships or affiliate relationships:

1. Note which segments are sponsored
2. Flag any claims about the sponsored product with extra scrutiny
3. Check if the sponsored product's claims are independently verified
4. Note this in the final report — it doesn't invalidate everything, but it's context

## Output Format

After extraction, provide a summary:

```
Total claims identified: [N]
By category: [breakdown]
By priority: [High: N, Medium: N, Low: N]
Sponsored claims: [N]
Verification queue: [ordered list of claim summaries]
```
