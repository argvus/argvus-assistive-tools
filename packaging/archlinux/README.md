# Arch packaging

Both PKGBUILDs build the `argvus-assistive-tools` package. The local recipe uses the working-tree archive and the remote recipe uses the release tag archive. Both verify the pinned Whisper model and license with SHA-256.

The package installs the shortcut catalog and Base Q5_1 model under `/usr/share/argvus/assistive-tools`. Pacman installs its runtime dependencies, including eSpeak NG for local screen reader voices. Publish it alongside a compatible update to the ARGVUS desktop packages.

Run `make validate` and `make build` to verify the metadata and build the package.
