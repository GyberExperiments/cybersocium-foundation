# Diagrams

Each diagram comes as Mermaid source (`.mmd`), SVG and PNG. They illustrate the model described in the paper. Most of what they show is not built yet.

| Diagram | What it shows | Files |
|---|---|---|
| Governance flow | A proposal from submission to a vote and execution | [SVG](process/dao_governance_flow.svg) · [PNG](process/dao_governance_flow.png) · [source](process/dao_governance_flow.mmd) |
| Governance flow, short version | The same path in fewer steps | [SVG](process/dao_governance_flow_simple.svg) · [PNG](process/dao_governance_flow_simple.png) · [source](process/dao_governance_flow_simple.mmd) |
| Fork resolution | How a disagreement ends in a compromise or a split | [SVG](process/fork_resolution.svg) · [PNG](process/fork_resolution.png) · [source](process/fork_resolution.mmd) |
| Rewards | How the UnitManager contract would calculate a reward | [SVG](process/unitmanager_rewards.svg) · [PNG](process/unitmanager_rewards.png) · [source](process/unitmanager_rewards.mmd) |
| Evolution of organizations | Six historical phases as the paper describes them | [SVG](conceptual/evolution_timeline.svg) · [PNG](conceptual/evolution_timeline.png) · [source](conceptual/evolution_timeline.mmd) |
| Forms of organization | Corporation, DAO and CSC side by side | [SVG](conceptual/organizational_forms_comparison.svg) · [PNG](conceptual/organizational_forms_comparison.png) · [source](conceptual/organizational_forms_comparison.mmd) |
| System architecture | The layers of GyberExperiment | [SVG](architecture/system_architecture.svg) · [PNG](architecture/system_architecture.png) · [source](architecture/system_architecture.mmd) |
| Theory and implementation | Which part of the platform each idea of the theory leads to | [SVG](architecture/theory_implementation_map.svg) · [PNG](architecture/theory_implementation_map.png) · [source](architecture/theory_implementation_map.mmd) |
| AI integration | The applications, the AI services and the data they use | [SVG](architecture/aic_integration.svg) · [PNG](architecture/aic_integration.png) · [source](architecture/aic_integration.mmd) |
| AI infrastructure | The infrastructure under the AI services | [SVG](architecture/aic_infrastructure_layer.svg) · [PNG](architecture/aic_infrastructure_layer.png) · [source](architecture/aic_infrastructure_layer.mmd) |

To change a diagram, edit its `.mmd` file and export it again, for example with [Mermaid Live Editor](https://mermaid.live).

The PDF editions use the copies in `print/`, drawn from the same sources by `tools/render-diagrams.py` in a layout that fits a page. The PNG files are pictures of these copies. Run the script after changing a diagram and export the PNG again.
