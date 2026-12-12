# Scripts

The scripts need `sd-cli` installed on the `PATH`, and Python 3. Run them from anywhere.

| Script | What it does and when to use it |
|---|---|
| `Run.py` | Generates the JavaScript of the windows with `sd-cli generate`, and runs the debug build, which has no bundle. Use it to try the application. |
| `Gen.py` | Runs `sd-cli generate` once, which generates the JavaScript of the windows from their Swift declarations. Use it after changing them, when `HotGen.py` isn't running. |
| `HotGen.py` | Runs `sd-cli generate` with its watch option, which generates the JavaScript again whenever the windows' Swift declarations change. Leave it running while you edit them. |
| `Distribute.py [profile]` | Runs `sd-cli bundle` on this project, into `Distributables`. Without a profile, it asks which one to use, among those of `Distribute.yaml` that this machine can build, because Swift doesn't cross-compile. |
