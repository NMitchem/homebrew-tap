# Noah's Homebrew tap

Small, clickable terminal tools for people who work with Claude Code. Each also has a key for [Rex](https://www.superlogical.com/rex).

| Install | What it tells you |
|---|---|
| `brew install nmitchem/tap/whydisk` | [What's filling your Mac's disk](https://github.com/NMitchem/whydisk), and what you could delete |
| `brew install nmitchem/tap/fanclub` | [Which Claude Code session](https://github.com/NMitchem/fanclub) is making your fans spin |
| `brew install nmitchem/tap/wiplash` | [What's unfinished](https://github.com/NMitchem/wiplash) in every project |
| `brew install nmitchem/tap/unyap` | [What that long Markdown file says](https://github.com/NMitchem/unyap), without reading it all |
| `brew install nmitchem/tap/crickets` | [Whether anyone noticed your launch](https://github.com/NMitchem/crickets) |
| `brew install nmitchem/tap/doodlebug` | Nothing: you [draw on a screenshot](https://github.com/NMitchem/doodlebug) and Claude sees what you mean |

They're for macOS, and need a terminal that can show pictures: Rex, Ghostty, kitty or WezTerm.

On an Intel Mac, `whydisk` and `fanclub` install as quickly as anywhere. The other four need Python, which Homebrew no longer has ready-made for Intel, so it spends a long time building it. Use the `uv` command in their READMEs instead.
