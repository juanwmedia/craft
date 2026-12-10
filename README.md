# Craft

A minimalistic (and opinionated) approach to building with AI agents, without losing control.

The plugin lives in [`plugin/`](plugin/), and [its README](plugin/README.md) says what it does. How to install it is below. That folder is all an install copies.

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

## Install

```bash
/plugin marketplace add juanwmedia/craft
/plugin install crafting@craft
```

Until 4.11 the plugin was named `craft` and its commands started with `/craft:`. The installed `craft` no longer updates: remove it with `claude plugin uninstall craft@craft` and install `crafting@craft`. The marketplace, the repository and the `docs/craft/` folder keep their names.

To update by hand, run these and then `/reload-plugins` in the open session:

```bash
claude plugin marketplace update craft
claude plugin update crafting@craft
```

To stay on 3.7, pin the marketplace to its tag:

```bash
claude plugin marketplace remove craft
claude plugin marketplace add juanwmedia/craft@v3.7.0
claude plugin install craft@craft
```
