# Troubleshooting

## npm rejects the runtime

Run `node --version` and `npm --version` in the same terminal that runs the build. Compare them with the [requirements](getting-started.md). After you switch versions, run `npm ci` from the directory that contains [package-lock.json](../package-lock.json). This replaces the local dependency directory.

## A card opens a missing page

Compare the entry's `repo` in [tools.ts](../src/tools.ts) with the file name under [src/pages](../src/pages). For example, `matis` requires `matis.astro`. Check the spelling and case. Run `npm run build` and confirm that `dist/matis/index.html` exists.

## A documentation link opens a GitHub error

Check the repository name, the branch, and the exact file name. For example, the topic `getting-started` resolves to `docs/getting-started.md` on `main`. Do not include `docs/` or `.md` in the topic value.

If the file exists only in a pull request, publish the topic before the website. If the link works only when you sign in, check repository visibility. Do not make a private repository public to fix a link.

## The preview shows old content

The preview and DevPod serve the last build. Stop your preview, run `npm run build`, and restart it. For live edits, use `npm run dev` instead. Check the URL Astro prints; it can choose a different port if the requested one is busy.

## The browser suite does not run

Use `matato-testing describe --id website-ui --scenarios` to check discovery. Select `website-ui` explicitly. The runner skips interactive browser suites with `execute --all`.

If discovery works but replay fails before the first page, check the browser environment and origin. For DevPod, confirm that `dist/index.html` existed before transfer. Do not terminate an unknown process to free a port.

If a link assertion fails, compare its accessible name with the visible label. Change the expectation only if the new label is intentional. Then [run the suite again](development.md).

[Documentation index](index.md)
