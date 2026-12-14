# Development

Run commands from the website repository root after [setup](getting-started.md).

## Find the source

| Change | Source |
| --- | --- |
| Home page and catalog markup | [index.astro](../src/pages/index.astro) |
| Tool order, names, icons, descriptions, and documentation URLs | [tools.ts](../src/tools.ts) |
| Header, metadata, footer, and global styles | [Site.astro](../src/layouts/Site.astro) and [styles.css](../src/styles.css) |
| Guide sections, documentation links, and navigation | [Guide.astro](../src/layouts/Guide.astro) and [guide.css](../src/guide.css) |
| First-run examples | [Matato Pi](../src/pages/matato-pi.astro), [Matis](../src/pages/matis.astro), [Matato Testing](../src/pages/matato-testing.astro) |

Astro generates static HTML from these files. The site links to GitHub; it does not fetch project documentation during a build. Editing `docs/` changes what GitHub shows, not the HTML in a guide.

## Check a production build

```sh
npm run build
npm run preview -- --host 127.0.0.1
```

Open the printed address. Expect the home page and one route per catalog entry. Follow **Next up** until you return to the first guide. Use the keyboard to reach **Documentation** and check the links at a narrow window width. Press Ctrl+C to stop the preview.

## Run the browser suite

This optional check requires Matato Testing and its [Linux browser environment](https://github.com/matato-labs/matato-testing/blob/main/docs/browser-replay.md). Inspect [the suite](../.matato-testing/suites/website-ui/suite.json) before replay. The first command lists scenarios without opening a browser.

```sh
matato-testing describe --id website-ui --scenarios
```

To test the built site, start the preview on an unused loopback port:

```sh
npm run preview -- --host 127.0.0.1 --port 4321
```

In a second terminal, use the actual origin Astro printed. Do not target an unrelated server.

```sh
matato-testing execute --id website-ui --origin http://127.0.0.1:4321
```

Expect the catalog, three guide scenarios, and the guide cycle to pass. Stop the preview when you finish. The suite checks visible link names, not remote files. Verify GitHub destinations separately.

For a prepared Linux DevPod, build first. [local.files](../.matato-testing/local.files) selects `dist` for transfer. [local.sh](../.matato-testing/local.sh) serves that directory with Python on port 18765 inside the container. Use the actual container ID in place of `CONTAINER_ID`:

```sh
matato-testing execute --id website-ui --local CONTAINER_ID
```

## Before you submit

Review `git status --short` and `git diff --check`. Do not commit build output, browser results, or local logs. Report which checks ran and any missing prerequisites. A successful build alone does not confirm the links work.

[Troubleshooting](troubleshooting.md) · [Documentation index](index.md)
