# NixxTech / Night Shift Tickets

This export comes from ChatGPT Sites release 7, deployment `appgdep_6b2c2f78f8f08191acb37da461c7cc9c`, and source commit `883bbc177402103dc78c02307f5f3178fe168b8b`.

| File | Contents |
| --- | --- |
| `dist/index.html` | The complete published app, including all 1,038 flashcards, 19 escalations, inline styles, and JavaScript |
| `dist/command-center.png` | The redesign's command-center artwork |
| `.openai/hosting.json` | Original hosting metadata for the recovered release |
| `Dockerfile` | Static web server configuration for Railway |
| `README.md` | Release and migration notes |

All three tracked files from the published commit are included verbatim.

## GitHub and Railway

Unzip the archive and copy its contents, including the top-level Dockerfile and dist directory, into a new migration branch of `DeinertDynasty/quickquiz`. Keep these two paths together. Connect a Railway service to that branch and set the source root to the directory containing the Dockerfile. The container serves dist and listens on Railway's assigned port. The original .openai manifest is included for provenance and the container serves only dist.

Use the Railway-generated URL to test the game and its background image before a domain cutover. The export itself does not perform a cutover.

[Railway Dockerfile reference](https://docs.railway.com/builds/dockerfiles)

## Saves and dependencies

The game uses the original `nst-progress` browser storage key and the existing NST1 transfer format. Existing browser saves can be read on the same HTTPS hostname and browser profile after a future host cutover. Use **Transfer progress** when moving a save between different hostnames, profiles, or devices.

The original HTML loads Space Grotesk and Inter from Google Fonts and includes optional Claude host integrations for explanations and account storage. Those integrations depend on the host exposing the corresponding APIs. The browser game, local saves, and transfer codes operate through the static files on Railway.
