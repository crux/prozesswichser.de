---
title: Pair Programming halbiert unseren Output.
slug: pairing
reply: Tippen war nie der Engpass. Zählt die Nacharbeit, nicht die Anschläge.
card: Tippen war nie der Engpass.
weight: 60
sources: [cockburn-williams-2000, beck-xp-explained]
---

Zwei Leute, eine Tastatur, also halber Output. Die Rechnung wirkt einleuchtend. Sie ist falsch, denn Software wird nicht getippt, sondern gedacht. Und die meiste Zeit geht dafür drauf, zu finden und zu reparieren, was jemand falsch gedacht hat.

Die bekannteste Studie dazu stammt von Alistair Cockburn, einem der Autoren des Manifests, und Laurie Williams:

> After the initial adjustment period in the first program (the “jelling” assignment), together the pairs only spent about 15% more time on the program than the individuals [4].
> <cite>Cockburn und Williams, The Costs and Benefits of Pair Programming (2000)</cite>

> Significantly, the resulting code has about 15% fewer defects [4]. (These results are statistically significant.)
> <cite>Cockburn und Williams, The Costs and Benefits of Pair Programming</cite>

Nicht 100 % mehr Aufwand. Etwa 15 %. Dafür gibt es weniger Fehler und einiges, das in keinem Burndown-Chart auftaucht:

> They found that for a development-time cost of about 15%, pair programming improves design quality, reduces defects, reduces staffing risk, enhances technical skills, improves team communications and is considered more enjoyable at statistically significant levels.
> <cite>Cockburn und Williams, The Costs and Benefits of Pair Programming</cite>

Ehrlicherweise: Das ist ein einzelnes kontrolliertes Experiment, mit Studierenden, von 1999. Das letzte Wort ist es nicht. Aber es ist mehr Evidenz, als „offensichtlich die Hälfte“ je vorgelegt hat.

## Was XP stattdessen macht

In XP ist Pairing der Normalfall für Produktionscode. Die Pairs wechseln, also verteilt sich das Wissen, und niemand wird zur einzigen Person, die das Abrechnungsmodul versteht. Und ein Pair braucht kein separates Code-Review zwei Tage später. Das Review lief, während der Code entstand.
