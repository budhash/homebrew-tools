# homebrew-tools

Homebrew tap for [budhash](https://github.com/budhash)'s command-line tools.

## Usage

```bash
brew tap budhash/tools
brew trust budhash/tools
brew install <formula>
```

Both steps before the install are required, for two separate reasons:

- **`brew tap`** — Homebrew no longer auto-taps third-party taps, so
  `brew install budhash/tools/<formula>` on an untapped machine fails with
  "This command requires the tap budhash/tools".
- **`brew trust`** — Homebrew 6.0 made non-official taps untrusted by default.
  Until a tap is trusted, Homebrew ignores it entirely and refuses to load its
  formulae: *"Refusing to load formula budhash/tools/&lt;formula&gt; from untrusted
  tap"*. A fully qualified name does not get around this; nothing that has to read
  the formula will work without it.

To trust one tool rather than the whole tap, use
`brew trust --formula budhash/tools/<formula>` in place of the second line.

## Formulae

| Tool | Install | What it does |
|------|---------|--------------|
| [confix](https://github.com/budhash/confix) | `brew install confix` *(after tap + trust)* | Edit configuration files in place with a tiny command grammar |
| [gomanize](https://github.com/budhash/gomanize) | `brew install gomanize` *(after tap + trust)* | Romanize Devanagari (Hindi) into readable Latin script |
| [zap-sh](https://github.com/budhash/zap-sh) | `brew install zap-sh` *(after tap + trust)* | Lightning-fast bash script generator |
| [herald](https://github.com/budhash/herald) | `brew install herald` *(after tap + trust)* | Bounded messaging between agent sessions running under herdr |

## How it works

Each tool's own release pipeline publishes its formula here automatically on a
version tag — the `Formula/*.rb` files are generated, not hand-edited. Upgrade
any tool with `brew upgrade <formula>`.

## License

MIT — see [LICENSE](LICENSE). Individual tools carry their own licenses in their
respective repositories.
