---
title: Pairing halves our output.
slug: pairing
reply: Typing was never the bottleneck. Count the rework, not the keystrokes.
card: Typing was never the bottleneck.
weight: 60
sources: [cockburn-williams-2000, beck-xp-explained]
---

Two people, one keyboard, so half the output. The arithmetic looks obvious. It is wrong, because software is not typed, it is thought. And most of the time goes into finding and fixing what somebody thought wrong.

The best-known study on this comes from Alistair Cockburn, one of the Manifesto authors, and Laurie Williams:

> After the initial adjustment period in the first program (the “jelling” assignment), together the pairs only spent about 15% more time on the program than the individuals [4].
> <cite>Cockburn and Williams, The Costs and Benefits of Pair Programming (2000)</cite>

> Significantly, the resulting code has about 15% fewer defects [4]. (These results are statistically significant.)
> <cite>Cockburn and Williams, The Costs and Benefits of Pair Programming</cite>

Not 100% more cost. About 15%. For that you get fewer defects, and more that never shows up in a burndown chart:

> They found that for a development-time cost of about 15%, pair programming improves design quality, reduces defects, reduces staffing risk, enhances technical skills, improves team communications and is considered more enjoyable at statistically significant levels.
> <cite>Cockburn and Williams, The Costs and Benefits of Pair Programming</cite>

An honest caveat: this is one controlled experiment, with university students, from 1999. It is not the last word. But it is more evidence than "obviously half" has ever produced.

## What XP does instead

In XP, pairing is the default for production code. Pairs rotate, so knowledge spreads and nobody becomes the only person who understands the billing module. And a pair needs no separate code review two days later. The review happened while the code was written.
