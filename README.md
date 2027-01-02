# CyberSocium Foundation

How can a community fund a project, decide who gets a vote and split when members disagree?
This paper by the [Gybernaty Research Collective](https://gyber.org/) proposes a model called the
**CyberSocial Corporation**. The authors published the paper independently. Its models still need testing against real data.

**Read version 2.2** · [English](paper/CyberSocium_Foundation_EN.md) · [Русский оригинал](paper/CyberSocium_Foundation_RU.md) · [Diagrams](assets/diagrams/README.md) · [Cite](#cite)

For offline reading, download the PDF in [English](paper/CyberSocium_Foundation_EN_v2.2.pdf) (246 pages) or
[Russian](paper/CyberSocium_Foundation_RU_v2.2.pdf) (258 pages). The
[2.0 PDFs](https://github.com/GyberExperiments/cybersocium-foundation/releases/tag/v2.0) remain in that release.

## Start with one question

Suppose a project costs 1,000 units. Ten people sharing equally pay 100 each. A hundred people pay 10 each.
What happens if a larger group also spends more time agreeing on a plan? Section 3.4 develops the model.
Section 10.3 explains which costs it leaves out.

The links below jump to the relevant lines in the Markdown source. If GitHub truncates the preview,
download the file and search for the section number.

| Question | English | Русский |
| --- | --- | --- |
| How does group size affect contributions? | [§3.4](paper/CyberSocium_Foundation_EN.md?plain=1#L1355) | [§3.4](paper/CyberSocium_Foundation_RU.md?plain=1#L1357) |
| What if members disagree? | [§3.4.5](paper/CyberSocium_Foundation_EN.md?plain=1#L1562) | [§3.4.5](paper/CyberSocium_Foundation_RU.md?plain=1#L1563) |
| How are votes weighted? | [§4.6](paper/CyberSocium_Foundation_EN.md?plain=1#L3754) | [§4.6](paper/CyberSocium_Foundation_RU.md?plain=1#L3756) |
| Which assumptions need testing? | [§10.3](paper/CyberSocium_Foundation_EN.md?plain=1#L8067) | [§10.3](paper/CyberSocium_Foundation_RU.md?plain=1#L8071) |

For a broader reading path, start with sections 1–3 for the theory, section 4 for the system design,
sections 5–6 for governance and section 8 for open questions.

## What the paper proposes

The model divides the cost of a project among its participants, then describes how a community selects projects,
runs votes and resolves disputes. Two diagrams show the proposed [voting process](assets/diagrams/process/dao_governance_flow_simple.png)
and [fork resolution process](assets/diagrams/process/fork_resolution.png).

The [community platform](https://decentralizedsocial.dev/) is live. On-chain governance, the UnitManager contract
and token rewards remain proposals. See the [ecosystem map](https://gyber.org/ecosystem-status) for project status.

## Changes in 2.2, January 2027

- Section 4.6.8 describes Core as the community's governing body. Participants put candidates forward, and Core
  votes on each one: at least half of its members must take part, and the majority of votes cast decides.
- Section 4.6.8 describes 0x as the founders, who wrote the theory and started GyberExperiment.
- The glossary follows the new wording.
- The PDFs now match the Markdown. They include the diagrams, bookmarks and a linked table of contents.

## Changes in 2.1, November 2026

- Section 4.5.4 explains how member status and server contributions affect access to computing resources.
- Section 4.6.8 describes community factions, the promotion rule and the Spartan rule.
- Section 4.7.9 sets out when the community plans to register its nonprofit association.
- The glossary defines the new governance terms.

## Cite

Use [CITATION.cff](CITATION.cff) for version 2.2 or copy the BibTeX entry below.
The [text](LICENSE) is licensed under CC BY-NC 4.0 and the [code sections](LICENSE-CODE) under GPL v3.

```bibtex
@article{gybernaty2027cybersocium,
  title     = {CyberSocium: Theoretical Foundations of Cybersocial Economics
               and the Architecture of a Decentralised Socio-Economic Form},
  author    = {{Gybernaty Research Collective}},
  year      = {2027},
  version   = {2.2},
  url       = {https://github.com/GyberExperiments/cybersocium-foundation}
}
```

## Contribute

[Open an issue](https://github.com/GyberExperiments/cybersocium-foundation/issues) with the language, version and
section number. A counterexample, a missing source or a difference between the translations gives us something
specific to check. See the [contribution guide](CONTRIBUTING.md) for proposed edits.

To rebuild the PDFs after an edit, install pandoc 3, WeasyPrint and the Noto fonts, then run `tools/build-pdf.sh`.
