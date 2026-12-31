# equibles-images

Container images for [Equibles](https://github.com/daniel3303/Equibles), which publishes only source code. This is an unofficial build and not connected to the project.

| Image | Content |
|---|---|
| `ghcr.io/jakob-holzinger/equibles-web` | web portal and database migrations (`--migrate`) |
| `ghcr.io/jakob-holzinger/equibles-mcp` | MCP server |
| `ghcr.io/jakob-holzinger/equibles-worker` | background import jobs |

The tag is the short Equibles commit. A tag can be built again, so pin the digest.

## Changes to Equibles

The source is the commit in `EQUIBLES_COMMIT` plus the files in `patches/`:

- `holdings-import-pr-5572.patch`: the fix from [PR #5572](https://github.com/daniel3303/Equibles/pull/5572). Without it, the 13F, 13D and 13G imports fail when `Worker__TickersToSync` is set.
- `web-build-memory.patch`: build settings that keep the web image at about 5 GB of memory.

## Building a new version

1. Put the full commit hash into `EQUIBLES_COMMIT`.
2. Delete `holdings-import-pr-5572.patch` once that commit contains the fix. The build stops if a patch no longer applies.
3. Push, then start **Actions > Build images > Run workflow**. The summary of the run shows each image with its digest.

To build one image locally: `./build.sh web`, `./build.sh mcp` or `./build.sh worker`.

After the very first build, set each package to public once: **Packages > (image) > Package settings > Change visibility**.

## Updating an installation

1. Stop web, mcp and worker.
2. Back up the database. Going back to an older version is only possible with this backup.
3. Run the new web image with `--migrate`.
4. Start web, mcp and worker with the new images.

## License

[AGPL-3.0](LICENSE), the same as Equibles.
