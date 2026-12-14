# Update the catalog and guides

## Change an existing tool

Edit the name, description, or icon path in [the catalog](../src/tools.ts). Keep the description short. State what the tool does and what the reader can do with the result.

Edit the example in the matching file under [src/pages](../src/pages). For example, [the Matis guide](../src/pages/matis.astro) follows a dependency from a payment screen to cart storage. Keep that example consistent across the problem, explanation, and first run.

## Add a guide

1. Confirm that the tool and its documentation are public. Check that the topic files exist on the project's `main` branch.
2. Put the icon in [public](../public). Use a root-relative path such as `/matis.webp` in the catalog.
3. Add a catalog entry with `name`, `repo`, `icon`, and `description`. Use the GitHub repository name for `repo`. The array order also determines the **Next up** links.
4. Create `src/pages/<repo>.astro` using an existing guide as a model. Pass the same `repo` to [Guide](../src/layouts/Guide.astro). Set `intro` and `problem`. Fill the `why`, `how`, and `start` slots.
5. Update the home page description and [browser suite](../.matato-testing/suites/website-ui/suite.json). Check the new card and both adjacent **Next up** links. The last guide links to the first.

Adding a catalog entry alone does not create a route.

## Link a topic

Each entry in the guide's `docs` list pairs a visible label with the file path under `docs/`, without the `.md` extension. For example:

```astro
docs={[
  ['Build and run from source', 'development'],
]}
```

For Matato Pi, this entry links to `matato-pi/blob/main/docs/development.md` on GitHub. The layout adds the documentation index and troubleshooting links. Do not repeat them in the list.

Use the same [documentation helper](../src/tools.ts) for links inside a paragraph. Keep downloads and other non-documentation links separate. For a project without a guide, see the Matato Skills link on the [home page](../src/pages/index.astro).

Merge the topic before publishing its website link. Test the link without repository privileges. For a rename, keep the old path available until the website points to the new one.

[Check your changes](development.md) · [Documentation index](index.md)
