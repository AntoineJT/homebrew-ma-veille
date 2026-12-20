# homebrew-ma-veille

Homebrew tap for [ma-veille](https://github.com/AntoineJT/ma-veille), a terminal dashboard
for RSS feeds and Homebrew updates (macOS).

```sh
brew tap antoinejt/ma-veille
brew install ma-veille
brew services start ma-veille
```

See ma-veille's [installation guide](https://github.com/AntoineJT/ma-veille/blob/main/docs/installation.md)
for configuration, logs and upgrades.

## Releasing a new version

1. Tag the release in ma-veille (`vX.Y.Z`, annotated) and push the tag.
2. Point the formula at the tag's source archive and record its checksum:

   ```sh
   url="https://github.com/AntoineJT/ma-veille/archive/refs/tags/vX.Y.Z.tar.gz"
   curl -sL "$url" | shasum -a 256
   ```

   In `Formula/ma-veille.rb`, set `url` to that URL and `sha256` to the checksum
   (add both above `license` on the first release).
3. Check the formula, then commit and push:

   ```sh
   brew audit --strict antoinejt/ma-veille/ma-veille
   brew install --build-from-source antoinejt/ma-veille/ma-veille
   brew test antoinejt/ma-veille/ma-veille
   ```
