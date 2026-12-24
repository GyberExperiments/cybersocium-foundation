# CyberSocium Foundation

[![Version 2.1](https://img.shields.io/badge/version-2.1-green.svg)](paper/)
[![License: CC BY-NC 4.0](https://img.shields.io/badge/text-CC%20BY--NC%204.0-lightgrey.svg)](LICENSE)
[![License: GPL v3](https://img.shields.io/badge/code-GPL%20v3-blue.svg)](LICENSE-CODE)

The founding paper of the [Gybernaty](https://gyber.org) community. It asks how a large group of people can fund, build and govern projects together without a central owner, and proposes a form of organization for this: the CyberSocial Corporation (CSC).

The community published the paper itself, and its models have not been tested on real data yet. Section 10.3 lists what remains unproven. GyberExperiment is the project in which the community wants to test them.

## Read the paper

| | Markdown, version 2.1 | PDF, version 2.0 |
|---|---|---|
| English | [CyberSocium_Foundation_EN.md](paper/CyberSocium_Foundation_EN.md) | [PDF](paper/CyberSocium_Foundation_EN_v2.0.pdf) |
| Russian (original) | [CyberSocium_Foundation_RU.md](paper/CyberSocium_Foundation_RU.md) | [PDF](paper/CyberSocium_Foundation_RU_v2.0.pdf) |

It is book length, about 85,000 words in English. Where to start depends on what you came for:

| If you are interested in | Read |
|---|---|
| The theory | Sections 1 to 3, then 7 and 8 |
| Economics | Sections 2 and 3, then 4.2 and 4.3 on the token |
| Engineering | Section 4, then Appendices D and F |
| Law | Section 4.7 on the DUNA, then Appendix E |
| Running a DAO | Sections 5 and 6, then 9 |
| What could be wrong | Section 10.3 |

## What the paper proposes

- Eight axioms (A1 to A8) that a cybersocial system has to satisfy.
- The Principle of Minimum Individual Participation (PMIP). The more people fund a project, the less each of them pays. The proof leaves out transaction and coordination costs, as section 10.3 notes.
- Socio-Economic Selection (SES). Projects compete for the interest of society, not for investor capital.
- A project lifecycle from idea to operation (IPI) and a protocol for communities that disagree and split (FRP).
- Four classes of DAO: social, code, commerce and economic.
- A voting formula that combines staked tokens, activity and status: `VP = sqrt(GBR_staked) × ActivityMultiplier × StatusBonus`.
- A legal form for the community, the Wyoming Decentralized Unincorporated Nonprofit Association (DUNA). It has not been registered yet.

## What exists today

The [Decentralized Social Platform](https://gyber.org/network) is running. On-chain governance, the UnitManager contract and the token rewards described in the paper are not live. The [ecosystem map](https://gyber.org/ecosystem-status) shows the status of each project.

## Repository

```
cybersocium-foundation/
├── paper/              # the paper in English and Russian
├── assets/diagrams/    # diagrams as Mermaid source, SVG and PNG
├── CITATION.cff
├── LICENSE             # CC BY-NC 4.0, the text
└── LICENSE-CODE        # GPL v3, the code sections
```

## Changes in 2.1, November 2026

- Section 4.5.4: access to computation by status, and servers transferred by members.
- Section 4.6.8: community factions, the promotion rule and the Spartan rule.
- Section 4.7.9: the DUNA will be registered when it has its first 100 members.
- New glossary entries.

## Cite

```bibtex
@article{gybernaty2026cybersocium,
  title     = {CyberSocium: Theoretical Foundations of Cybersocial Economics
               and the Architecture of a Decentralised Socio-Economic Form},
  author    = {{Gybernaty Research Collective}},
  year      = {2026},
  version   = {2.1},
  url       = {https://github.com/GyberExperiments/cybersocium-foundation}
}
```

## Contribute

Corrections, counterexamples and criticism of the models are welcome. [Open an issue](https://github.com/GyberExperiments/cybersocium-foundation/issues) or read [how to propose a change](CONTRIBUTING.md).
