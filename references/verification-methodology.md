# Verification Methodology

Adapted from the research-agent skill. Tailored for video claim verification where
you're checking many claims efficiently rather than doing one deep research question.

## Core Principle

**Verify, don't validate.** The goal is to find the truth about each claim, not to
confirm or deny the video's thesis. Approach each claim as genuinely uncertain.

## Search Strategy Per Claim

### Tier 1: High-Priority Claims (3-4 searches each)

```
Search 1: "[topic] evidence research" — find supporting literature
Search 2: "[topic] meta-analysis OR systematic review" — find pre-synthesized evidence
Search 3: "[topic] debunked OR myth OR criticism" — adversarial
Search 4: "[specific study/author cited]" — verify citations (if applicable)
```

### Tier 2: Medium-Priority Claims (2 searches each)

```
Search 1: "[topic] evidence" — general evidence check
Search 2: "[topic] criticism OR debunked" — adversarial
```

### Tier 3: Low-Priority Claims (1 search)

```
Search 1: "[topic] fact check" or "[topic] evidence" — quick check
```

## Source Evaluation Checklist

For each source found, quickly assess:

| Factor | Check |
|--------|-------|
| **Recency** | Is this current enough for the claim type? |
| **Authority** | Who published this? What are their credentials? |
| **Independence** | Is this source independent from the video creator? |
| **Primary vs. Secondary** | Is this the original research or reporting on it? |
| **Conflicts** | Does the source have financial/ideological conflicts? |
| **Methodology** | For studies: sample size, design, controls adequate? |

## Handling Common Video Claim Patterns

### "Studies show..." (No specific study cited)
1. Search for the actual research on the topic
2. If you find studies, check if they actually say what's claimed
3. If you can't find studies, verdict is UNSUPPORTED
4. Note: "Speaker did not cite specific research"

### Specific study cited by name
1. Search for the exact study
2. If found: Does it actually conclude what the speaker claims?
3. Check: sample size, replication status, whether it was retracted
4. Check: Has the field moved on? Later research may supersede it

### Dosage/amount claims ("Take 5000 IU of vitamin D")
1. Check against clinical guidelines (NIH, WHO, professional bodies)
2. Check the evidence for that specific dose
3. Note therapeutic range vs. general recommendation
4. Flag if the recommendation exceeds established upper limits

### Mechanism claims ("X works because Y")
1. Check if the mechanism is established in biochemistry/physiology
2. Common issue: real mechanism, but the claimed practical effect is overstated
3. "Technically true at cellular level but clinically irrelevant" is a common pattern

### "Everyone should..." (Universal recommendations)
1. Check if the evidence supports universal vs. targeted application
2. Look for contraindications and exceptions
3. Note if the recommendation ignores individual variation

### Comparative claims ("X is better than Y")
1. Search for direct comparison studies
2. Check if the comparison is fair (same conditions, populations, etc.)
3. Note if "better" is defined narrowly (one metric) while ignoring others

## Adversarial Search Patterns

These search modifiers help find counter-evidence:

```
"[claim] debunked"
"[claim] myth"
"[claim] criticism"
"[claim] wrong"
"[claim] overhyped"
"[claim] side effects" (for health claims)
"[claim] doesn't work"
"[claim] controversy"
"[product/person] conflict of interest"
"[study] failed replication"
"[study] retracted"
```

**Always run at least one adversarial search per high-priority claim.** This is the
single most important step for preventing one-sided analysis.

## Synthesizing Across Claims

After verifying individual claims, look for patterns:

### Video-Level Assessment

1. **Accuracy rate** — What percentage of verifiable claims are supported?
2. **Error pattern** — Are errors random or systematic (always in one direction)?
3. **Honesty signals** — Does the speaker hedge appropriately? Cite sources? Acknowledge uncertainty?
4. **Bias pattern** — Do errors consistently favor a product, ideology, or narrative?

### Credibility Tiers

Based on the pattern of claims:

- **High credibility:** >80% of claims supported, errors are minor, good hedging
- **Mixed credibility:** 50-80% supported, some significant errors but also good info
- **Low credibility:** <50% supported, systematic errors, poor sourcing
- **Promotional:** Claims consistently favor a product/service, likely motivated

## Efficiency Tips

- **Batch similar claims.** If 3 claims are about the same mechanism, one good search may cover all of them.
- **Use web_fetch strategically.** Only fetch full pages for critical sources. Search snippets are often enough for quick verification.
- **Don't over-verify obvious truths.** "Exercise is good for health" doesn't need 4 searches.
- **Spend time where uncertainty is highest.** Surprising or counterintuitive claims deserve more effort.
- **Stop when you hit diminishing returns.** If 3 sources agree and adversarial search found nothing, move on.

## When You Can't Verify

Some claims genuinely can't be verified in a web search session:

- **Proprietary data** — "Our internal testing showed..."
- **Future predictions** — "This will revolutionize..."
- **Subjective experience** — "This tastes amazing"
- **Very recent claims** — research too new to have independent commentary
- **Hyper-specific niche claims** — too specialized for general sources

For these, mark as UNKNOWN or UNVERIFIABLE and explain why. This is honest, not a failure.

## Red Flags in Sources

Be extra skeptical of:

- Sources that are selling something related to the claim
- "Studies" that are actually press releases
- Blog posts citing other blog posts (circular sourcing)
- Sources with obvious ideological framing
- Anything from a known misinformation source
- "Experts" without verifiable credentials
- Studies with tiny sample sizes (<30) presented as definitive
