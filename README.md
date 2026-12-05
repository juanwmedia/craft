# Craft

A minimalistic (and opinionated) approach to building with AI agents, without losing control.

The plugin lives in [`plugin/`](plugin/), and [its README](plugin/README.md) says what it does and how to install it. That folder is all an install copies.

The rest of this repository is how craft is built and checked: [`evals/`](evals/) holds the eval suite, [`docs/craft/`](docs/craft/) the works craft was built with, and [`CHANGELOG.md`](CHANGELOG.md) what each version changed.

## Craft bar and auto-update

The craft bar, a line above the prompt with the work's slug, its phase, its slices while implementing and the craft agent running now, is a plugin of its own, [craft-bar](https://github.com/juanwmedia/craft-bar), installed from the same marketplace as craft. It is a mod, which the Claude plugin directory does not take from an unverified publisher, so craft itself ships no code that runs.

```bash
/plugin install craft-bar@craft
```

Marketplaces outside Anthropic's do not update on their own. To have Craft update in the background, add this to `~/.claude/settings.json` ([how plugin auto-update works](https://wmedia.es/en/tips/claude-code-plugin-update-automatically)):

```json
{
  "extraKnownMarketplaces": {
    "craft": {
      "source": { "source": "github", "repo": "juanwmedia/craft" },
      "autoUpdate": true
    }
  }
}
```
