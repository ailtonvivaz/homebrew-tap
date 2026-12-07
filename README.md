# homebrew-tap

Homebrew tap for apps and tools by Ailton Vivaz.

```sh
brew tap ailtonvivaz/tap
```

## Casks

| Cask | Install | About |
| --- | --- | --- |
| `trail` | `brew install --cask ailtonvivaz/tap/trail` | Run, inspect and automate iOS and Android devices |

Apps that update themselves (such as Trail, through Sparkle) are marked `auto_updates true`, so
`brew upgrade` leaves them alone; `brew upgrade --greedy` reinstalls them.

Casks here are written by each project's release workflow; changes go to the project, not to this repository.
