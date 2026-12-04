# CyberSocium: Theoretical Foundations of Cybersocial Economics

[![License: CC BY-NC 4.0](https://img.shields.io/badge/License-CC%20BY--NC%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc/4.0/)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Version](https://img.shields.io/badge/version-2.1-green.svg)](paper/)
[![DOI](https://img.shields.io/badge/DOI-pending-yellow.svg)](#citation)

## Overview

This repository contains the foundational paper establishing **CyberSocium** as a new interdisciplinary field of **cybersocial economics** — a synthesis of institutional economics, mechanism design, cybernetics, and cryptoeconomics applied to the design of decentralised socio-economic formations.

The paper introduces the concept of a **CyberSocial Corporation (CSC)** — a formally defined six-tuple ⟨N, R, P, G, M, E⟩ that provides a rigorous framework for designing self-governing digital economic communities that operate without centralised control while maintaining institutional coherence.

## Key Contributions

- **8 Axioms (A1-A8)** defining the normative foundations of cybersocial systems, including A8: Cognitive Augmentation (AI integration)
- **PMIP** — Principle of Minimum Individual Participation: formal proof that individual participation cost approaches zero as SIC size grows
- **SES** — Socio-Economic Selection: evolutionary game-theoretic mechanism for DAO lifecycle governance
- **IPI** — Idea-Project-Implementation lifecycle with formal state machine
- **FRP** — Fork Resolution Protocol for handling governance conflicts
- **Four-class DAO taxonomy**: Social, Code, Commerce, Economic — with formal interaction model
- **Hybrid Voting Power**: VP = sqrt(GBR_staked) x ActivityMultiplier x StatusBonus
- **DUNA legal wrapper**: Wyoming Decentralized Unincorporated Nonprofit Association integration
- **GyberExperiment**: First empirical realisation as a controlled socio-economic experiment

## Repository Structure

```
cybersocium-foundation/
├── paper/
│   ├── CyberSocium_Foundation_RU.md      # Full paper (Russian, 75,000+ words)
│   ├── CyberSocium_Foundation_EN.md      # Full paper (English, 84,000+ words)
│   ├── CyberSocium_Foundation_RU_v2.0.pdf  # PDF (Russian)
│   └── CyberSocium_Foundation_EN_v2.0.pdf  # PDF (English)
├── assets/
│   └── diagrams/                          # Mermaid architecture diagrams
├── supplementary/
│   └── (technical appendices, data models)
├── data/
│   └── (simulation data, empirical results — future)
├── CITATION.cff                           # Citation metadata
├── LICENSE                                # CC BY-NC 4.0
└── LICENSE-CODE                           # GPL v3 (code sections)
```

## Paper Abstract

This document lays the theoretical foundation of a new interdisciplinary field — **Cybersocial Economics** — and presents the technical specification of **GyberExperiment** as its first empirical realisation. The central concept — the **CyberSocial Corporation (CSC)** — is proposed as a new form of socio-economic organisation that combines the scalability of digital platforms, the democratic governance of cooperatives, the cryptographic security of blockchain systems, and the adaptive intelligence of AI.

The paper demonstrates that existing organisational forms (traditional corporations, cooperatives, DAOs) fail to simultaneously solve the problems of scalability, democratic governance, and economic sustainability. CSC addresses this through a system of eight axioms, four formal mechanisms (PMIP, SES, IPI, FRP), and a multi-level architecture including tokenomics, reputation, hybrid voting, and AI integration.

## How to Read

| Audience | Recommended Path |
|----------|-----------------|
| **Researchers** | Sections 1-3 (theory), then 7-8 (comparative analysis, discussion) |
| **Engineers** | Section 4 (architecture), Appendices D-F (specs) |
| **Economists** | Sections 2-3 (foundations), 4.2-4.3 (tokenomics) |
| **Legal professionals** | Section 4.7 (DUNA), Appendix E (legal framework) |
| **DAO practitioners** | Sections 5-6 (taxonomy, ecosystem), 9 (roadmap) |

## Languages

- **Russian** (original): `paper/CyberSocium_Foundation_RU.md`
- **English** (translation): `paper/CyberSocium_Foundation_EN.md`

## Citation

If you use this work in your research, please cite:

```bibtex
@article{gybernaty2026cybersocium,
  title     = {CyberSocium: Theoretical Foundations of Cybersocial Economics
               and the Architecture of a Decentralised Socio-Economic Form},
  author    = {{Gybernaty Research Collective}},
  year      = {2026},
  version   = {2.1},
  url       = {https://github.com/GyberExperiments/cybersocium-foundation},
  note      = {Foundational article and technical specification of GyberExperiment}
}
```

## Related Projects

| Project | Description | Repository |
|---------|-------------|------------|
| **GyberExperiment** | First CSC implementation | [GyberExperiments](https://github.com/GyberExperiments) |
| **GBR Token** | BEP-20 governance token on BSC | [Contract](https://bscscan.com/token/0xa970cae9fa1d7cca913b7c19df45bf33d55384a9) |
| **DSP** | Decentralised Social Platform | Private (Phase I) |
| **UnitManager** | Core smart contract (Solidity) | Private (Phase I) |

## Contributing

This is a living document. Contributions are welcome through:

1. **Issues**: Report errors, suggest improvements, ask questions
2. **Pull Requests**: Propose corrections or additions
3. **Discussions**: Engage with theoretical or practical aspects

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

- **Paper text**: [Creative Commons Attribution-NonCommercial 4.0 International](LICENSE)
- **Code sections**: [GNU General Public License v3.0](LICENSE-CODE)

## Contact

- **Organization**: [GyberExperiments](https://github.com/GyberExperiments)
- **Website**: [gyber.org](https://gyber.org)

---

**Changes in 2.1 (November 2026):** §4.5.4 access to computation by status and transferred servers; §4.6.8 community factions, the promotion rule and the Spartan rule; §4.7.9 the DUNA registration condition (the first 100 members); new glossary entries. The Markdown files are version 2.1; the PDF files are still version 2.0.

*Version 2.1 — November 2026*
*Gybernaty Research Collective*
