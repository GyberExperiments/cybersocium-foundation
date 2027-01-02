#!/usr/bin/env python3
"""Render the Mermaid diagrams used in the PDF as print SVGs with plain text labels.

The SVG files next to the Mermaid sources keep their labels in HTML. Browsers show them, WeasyPrint does not.
This script draws the same sources again with SVG text and, where the original is too wide for a page,
with a different flow direction. Run it only after changing a .mmd file; build-pdf.sh uses the committed output.

Usage: render-diagrams.py path/to/mermaid.min.js path/to/chrome
Made with mermaid 11.12.2 (npm) and headless Chromium. Needs the Noto Sans and Noto Sans Math fonts.
"""
import html
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

DIAGRAMS = Path(__file__).resolve().parent.parent / "assets" / "diagrams"
# For each diagram: flow direction on paper (None keeps the source), font size, and chains of nodes to stack
# vertically. The chains are invisible links; they change the layout and add nothing to the picture.
# The two dense diagrams also get an invisible first row in each outer group, which keeps its title visible.
LAYOUT = {
    "conceptual/organizational_forms_comparison": ("TB", 15, [
        "Dim1 Dim2 Dim3 Dim4 Dim5 Dim6 Dim7",
        "CorpGov CorpDec CorpTrust CorpTrans CorpValue CorpAdapt CorpScale",
        "DAOGov DAODec DAOTrust DAOTrans DAOValue DAOAdapt DAOScale",
        "CSCGov CSCDec CSCTrust CSCTrans CSCValue CSCAdapt CSCScale"]),
    "conceptual/evolution_timeline": ("TB", 14, []),
    "architecture/theory_implementation_map": (None, 14, []),
    "architecture/system_architecture": (None, 16, []),
    "architecture/aic_integration": ("TB", 14, [
        "IntOps IntGov IntSec", "ResML ResData ResExp", "ComAPI ComModel ComCons"], {
        "Apps": "GSP GC Market Gov", "AiC": "IntOps ResML ComAPI",
        "Foundation": "Blockchain Storage Compute Identity", "Data": "UserData NetworkData ExternalData"}, 20),
    "architecture/aic_infrastructure_layer": ("TB", 14, [
        "SocialAPI ComputeAPI", "GovAPI MarketAPI", "SDK CLI Docs",
        "TextGen Translation Sentiment", "ImgClass ImgGen ImgSeg", "Predict Anomaly Recommend",
        "Planning DecSupport KnowGraph", "Registry Training Deployment", "Ingest Quality Privacy",
        "GPUPool Scheduler Monitor", "AuthZ Audit Encrypt",
        "Docs padService", "Sentiment padCore", "Deployment padExternal"], {
        "AppInt": "SocialAPI GovAPI SDK", "Service": "TextGen ImgClass Predict Planning",
        "Core": "Registry Ingest GPUPool AuthZ", "External": "Blockchain IPFS Oracle"}),
    "process/dao_governance_flow": (None, 18, []),
    # Not in the PDF: the README and the diagram index link these.
    "process/dao_governance_flow_simple": (None, 16, []),
    "process/fork_resolution": (None, 16, []),
    "process/unitmanager_rewards": (None, 16, []),
}
CONFIG = {
    "startOnLoad": False,
    "securityLevel": "strict",
    "htmlLabels": False,
    "fontFamily": "Noto Sans, Noto Sans Math",
    "themeCSS": ".edgeLabel rect{fill:#fff;opacity:1} .edgeLabel text,.edgeLabel tspan{fill:#123}",
    "flowchart": {"htmlLabels": False, "nodeSpacing": 20, "rankSpacing": 34, "wrappingWidth": 420,
                  "subGraphTitleMargin": {"top": 6, "bottom": 26}, "useMaxWidth": False},
}


def prepare(source: str, direction: str | None, size: int, chains: list[str],
            rows: dict[str, str] | None = None, title_room: int = 8) -> str:
    source = re.sub(r"</?[bi]>", "", source)  # SVG text labels show these tags literally
    source = re.sub(r"'fontSize':'\d+px'", f"'fontSize':'{size}px','titleColor':'#fff'", source)
    if "'fontSize'" not in source:
        source = "%%{init: {'themeVariables': {'fontSize':'" + str(size) + "px'}}}%%\n" + source
    if rows:
        css = CONFIG["themeCSS"] + " .cluster-label text,.cluster-label tspan{font-size:12px}"
        source = f"%%{{init: {{'themeCSS':'{css}','flowchart':{{'subGraphTitleMargin':{{'top':2,'bottom':{title_room}}}," \
                 f"'nodeSpacing':8,'rankSpacing':16,'padding':8}}}}}}%%\n" + source
        for group, nodes in rows.items():
            source, n = re.subn(rf"(subgraph {group}\[.*\n)", rf'\1pad{group}[" "]:::pad\n', source)
            assert n == 1
            chains = chains + [f"pad{group} {node}" for node in nodes.split()]
        source += "\nclassDef pad fill:none,stroke:none\n"
    if direction:
        source, n = re.subn(r"^(graph|flowchart) \w+", rf"\1 {direction}", source, count=1, flags=re.M)
        assert n == 1
    return source + "\n" + "\n".join(" ~~~ ".join(chain.split()) for chain in chains) + "\n"


def main(mermaid_js: str, chrome: str) -> None:
    sources = {name: prepare((DIAGRAMS / f"{name}.mmd").read_text(), *d) for name, d in LAYOUT.items()}
    page = f"""<!doctype html><meta charset="utf-8"><body><script src="{Path(mermaid_js).resolve().as_uri()}"></script>
<script type="module">
const sources = {json.dumps(sources).replace("</", "<\\/")};
mermaid.initialize({json.dumps(CONFIG)});
await document.fonts.ready;
for (const [name, text] of Object.entries(sources)) {{
  const out = document.createElement('pre');
  out.id = name;
  try {{ out.textContent = (await mermaid.render('d' + name.replace(/\\W/g, '_'), text)).svg; }}
  catch (error) {{ out.textContent = 'ERROR ' + error; }}
  document.body.append(out);
}}
</script>"""
    with tempfile.TemporaryDirectory() as tmp:
        (Path(tmp) / "page.html").write_text(page)
        dom = subprocess.run(
            [chrome, "--headless", "--no-first-run", f"--user-data-dir={tmp}/profile", "--allow-file-access-from-files",
             "--virtual-time-budget=30000", "--dump-dom", f"file://{tmp}/page.html"],
            check=True, capture_output=True, text=True, timeout=90).stdout
    target = DIAGRAMS / "print"
    target.mkdir(exist_ok=True)
    for name in LAYOUT:
        found = re.search(rf'<pre id="{re.escape(name)}">(.*?)</pre>', dom, re.S)
        svg = html.unescape(found[1]) if found else "ERROR no output"
        if not svg.startswith("<svg"):
            raise SystemExit(f"{name}: {svg[:300]}")
        if "<foreignObject" in svg:
            raise SystemExit(f"{name}: HTML labels are still present")
        svg = svg.replace("&amp;amp;", "&amp;")  # mermaid escapes the ampersand twice in SVG text
        (target / f"{Path(name).name}.svg").write_text(svg + "\n")
        print(name, re.search(r'viewBox="([^"]+)"', svg)[1], len(svg))


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    main(*sys.argv[1:])
