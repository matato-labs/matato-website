# Matato Labs website

The website introduces Matato Labs tools and links to their [documentation](docs/index.md).

## Development

You do not need to install the tools in the catalog to run the website.

### Before you start

Install Git, Node.js, and npm. The locked version of Astro requires Node.js 22.23.4 or later and npm 9.6.5 or later. Use a current Node.js LTS release.

### Start the site

If you already have a checkout, open its root directory and skip the first two commands.

```sh
git clone https://github.com/matato-labs/matato-website.git
cd matato-website
npm ci
npm run dev -- --host 127.0.0.1
```

Open the local URL that Astro prints. Keep the terminal open while you work.

Press Ctrl+C to stop a foreground server. If Astro started in the background, run `npm run dev -- stop` from this checkout.

Run commands from the website repository root.

### Find the source

| Change | Source |
| --- | --- |
| Home page and catalog markup | [index.astro](src/pages/index.astro) |
| Tool order, names, icons, descriptions, and documentation URLs | [tools.ts](src/tools.ts) |
| Header, metadata, footer, and global styles | [Site.astro](src/layouts/Site.astro) and [styles.css](src/styles.css) |
| Guide sections, documentation links, and navigation | [Guide.astro](src/layouts/Guide.astro) and [guide.css](src/guide.css) |
| First-run examples | [Matato Pi](src/pages/matato-pi.astro), [Matis](src/pages/matis.astro), [Matato Testing](src/pages/matato-testing.astro) |

Astro generates static HTML from these files. The site links to GitHub; it does not fetch project documentation during a build. Editing `docs/` changes what GitHub shows, not the HTML in a guide.

### Check a production build

```sh
npm run build
npm run preview -- --host 127.0.0.1
```

Open the printed address. Expect the home page and one route per catalog entry. Follow **Next up** until you return to the first guide. Use the keyboard to reach **Documentation** and check the links at a narrow window width. Press Ctrl+C to stop a foreground preview. For a background preview, run `npm run preview -- stop`.

### Run the browser suite

This optional check requires Matato Testing and its [Linux browser environment](https://github.com/matato-labs/matato-testing/blob/main/docs/browser-replay.md). Inspect [the suite](.matato-testing/suites/website-ui/suite.json) before replay. The first command lists scenarios without opening a browser.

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

For a prepared Linux DevPod, build first. [local.files](.matato-testing/local.files) selects `dist` for transfer. [local.sh](.matato-testing/local.sh) serves that directory with Python on port 18765 inside the container. Use the actual container ID in place of `CONTAINER_ID`:

```sh
matato-testing execute --id website-ui --local CONTAINER_ID
```

### Before you submit

Review `git status --short` and `git diff --check`. Do not commit build output, browser results, or local logs. Report which checks ran and any missing prerequisites. A successful build alone does not confirm the links work.

## Update the catalog and guides

### Change an existing tool

Edit the name, description, or icon path in [the catalog](src/tools.ts). Keep the description short. State what the tool does and what the reader can do with the result.

Edit the example in the matching file under [src/pages](src/pages). For example, [the Matis guide](src/pages/matis.astro) follows a dependency from a payment screen to cart storage. Keep that example consistent across the problem, explanation, and first run.

### Add a guide

1. Confirm that the tool and its documentation are public. Check that the topic files exist on the project's `main` branch.
2. Put the icon in [public](public). Use a root-relative path such as `/matis.webp` in the catalog.
3. Add a catalog entry with `name`, `repo`, `icon`, and `description`. Use the GitHub repository name for `repo`. The array order also determines the **Next up** links.
4. Create `src/pages/<repo>.astro` using an existing guide as a model. Pass the same `repo` to [Guide](src/layouts/Guide.astro). Set `intro` and `problem`. Fill the `why`, `how`, and `start` slots.
5. Update the home page description and [browser suite](.matato-testing/suites/website-ui/suite.json). Check the new card and both adjacent **Next up** links. The last guide links to the first.

Adding a catalog entry alone does not create a route.

### Link a topic

Each entry in the guide's `docs` list pairs a visible label with the file path under `docs/`, without the `.md` extension. For example:

```astro
docs={[
  ['Schedule tasks and receive webhooks', 'automations'],
]}
```

For Matato Pi, this entry links to `matato-pi/blob/main/docs/automations.md` on GitHub. The layout adds the documentation index and troubleshooting links. Do not repeat them in the list.

Use the same [documentation helper](src/tools.ts) for links inside a paragraph. Keep downloads and other non-documentation links separate. For a project without a guide, see the Matato Skills link on the [home page](src/pages/index.astro).

Merge the topic before publishing its website link. Test the link without repository privileges. For a rename, keep the old path available until the website points to the new one.

## Write project documentation

Use this structure for Matato Labs projects. Readers should be able to open one file from a search result and complete a task without reading the whole repository.

### Choose a file

| File | Reader's question |
| --- | --- |
| `docs/index.md` | What does this project do? Where do I start? |
| `docs/getting-started.md` | How do I get one working result? |
| `docs/<topic>.md` | How do I perform this task, or how does this part work? |
| `README.md` | Where do I change the implementation and how do I test it? |
| `docs/troubleshooting.md` | What failed, what can I check, and how do I recover? |

Start the index with “Project name documentation” as the heading and a one-sentence purpose. Link each topic by task. Define project-specific terms near the index or at first use. Use lowercase file names with hyphens. Keep links relative inside a repository.

### Use consistent terms

- **Get started** introduces the shortest supported path to a first result. Put alternative setups in separate topics.
- **Install** puts a tool on a machine. **Configure** sets its options. **Run** starts a process or performs a task. **Check** compares the result with an expectation.
- A **repository** holds versioned files. A **checkout** is a local copy. State which checkout a command uses, especially when one tool analyzes or tests another project.
- A **coding agent** can take actions on a user's behalf. Use the product's exact term for its own objects, such as a Matato Pi **bot** or a Matato Testing **scenario**.

### Write a procedure

Name the outcome. State prerequisites, the working directory, and any required permissions. Put warnings before commands that send data, overwrite files, or change a running service. Use synthetic examples. Never include a real credential.

Show one action at a time. Use exact UI labels, flags, and file names. Keep shell prompts and expected output outside command blocks. Explain any placeholder before the reader copies it.

For example, replace “Make sure the site works” with:

> From the website repository root, run `npm run build`. Check that `dist/matis/index.html` exists. If it does not, check for `src/pages/matis.astro`.

State when to stop, how to clean up, and what to do if the result differs. Link to the authoritative configuration, schema, or test instead of copying a second reference that can drift.

### Review a change

Follow the steps from a clean checkout when possible. Check links with the intended access level. Distinguish steps you ran from steps you only reviewed. Update the project index and any [website links](#update-the-catalog-and-guides) that use the changed path.

Keep contributor setup, implementation details and test commands in the repository README. Use `docs/` for customer tasks, installation, reference material and troubleshooting.

## Troubleshoot local development

### npm rejects the runtime

Run `node --version` and `npm --version` in the same terminal that runs the build. Compare them with the [requirements](#before-you-start). After you switch versions, run `npm ci` from the directory that contains [package-lock.json](package-lock.json). This replaces the local dependency directory.

### A card opens a missing page

Compare the entry's `repo` in [tools.ts](src/tools.ts) with the file name under [src/pages](src/pages). For example, `matis` requires `matis.astro`. Check the spelling and case. Run `npm run build` and confirm that `dist/matis/index.html` exists.

### A documentation link opens a GitHub error

Check the repository name, the branch, and the exact file name. For example, the topic `getting-started` resolves to `docs/getting-started.md` on `main`. Do not include `docs/` or `.md` in the topic value.

If the file exists only in a pull request, publish the topic before the website. If the link works only when you sign in, check repository visibility. Do not make a private repository public to fix a link.

### The preview shows old content

The preview and DevPod serve the last build. Stop your preview, run `npm run build`, and restart it. For live edits, use `npm run dev` instead. Check the URL Astro prints; it can choose a different port if the requested one is busy.

### The browser suite does not run

Use `matato-testing describe --id website-ui --scenarios` to check discovery. Select `website-ui` explicitly. The runner skips interactive browser suites with `execute --all`.

If discovery works but replay fails before the first page, check the browser environment and origin. For DevPod, confirm that `dist/index.html` existed before transfer. Do not terminate an unknown process to free a port.

If a link assertion fails, compare its accessible name with the visible label. Change the expectation only if the new label is intentional. Then [run the suite again](#run-the-browser-suite).
