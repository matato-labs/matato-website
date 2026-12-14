# Get started

Run a local copy of the website. You do not need to install the tools in the catalog.

## Before you start

Install Git, Node.js, and npm. The locked version of Astro requires Node.js 22.23.4 or later and npm 9.6.5 or later. Use a current Node.js LTS release.

## Start the site

If you already have a checkout, open its root directory and skip the first two commands.

```sh
git clone https://github.com/matato-labs/matato-website.git
cd matato-website
npm ci
npm run dev -- --host 127.0.0.1
```

Open the local URL that Astro prints. Keep the terminal open while you work.

## Check a guide

1. Select **Explore tools**, then **Matis**. The address should end in `/matis/`.
2. Select **Get started**. The page should move to the installation steps.
3. Select **Documentation**, then **All Matis documentation**. GitHub should show the Matis documentation index, not the website source.

Press Ctrl+C to stop a foreground server. If Astro started in the background, run `npm run dev -- stop` from this checkout. To check a production build, follow [Development](development.md).

[Documentation index](index.md)
