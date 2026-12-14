# Write project documentation

Use this structure for Matato Labs projects. Readers should be able to open one file from a search result and complete a task without reading the whole repository.

## Choose a file

| File | Reader's question |
| --- | --- |
| `docs/index.md` | What does this project do? Where do I start? |
| `docs/getting-started.md` | How do I get one working result? |
| `docs/<topic>.md` | How do I perform this task, or how does this part work? |
| `docs/development.md` | Where do I change the implementation and how do I test it? |
| `docs/troubleshooting.md` | What failed, what can I check, and how do I recover? |

Start the index with “Project name documentation” as the heading and a one-sentence purpose. Link each topic by task. Define project-specific terms near the index or at first use. Use lowercase file names with hyphens. Keep links relative inside a repository.

## Use consistent terms

- **Get started** introduces the shortest supported path to a first result. Put alternative setups in separate topics.
- **Install** puts a tool on a machine. **Configure** sets its options. **Run** starts a process or performs a task. **Check** compares the result with an expectation.
- A **repository** holds versioned files. A **checkout** is a local copy. State which checkout a command uses, especially when one tool analyzes or tests another project.
- A **coding agent** can take actions on a user's behalf. Use the product's exact term for its own objects, such as a Matato Pi **bot** or a Matato Testing **scenario**.

## Write a procedure

Name the outcome. State prerequisites, the working directory, and any required permissions. Put warnings before commands that send data, overwrite files, or change a running service. Use synthetic examples. Never include a real credential.

Show one action at a time. Use exact UI labels, flags, and file names. Keep shell prompts and expected output outside command blocks. Explain any placeholder before the reader copies it.

For example, replace “Make sure the site works” with:

> From the website repository root, run `npm run build`. Check that `dist/matis/index.html` exists. If it does not, check for `src/pages/matis.astro`.

State when to stop, how to clean up, and what to do if the result differs. Link to the authoritative configuration, schema, or test instead of copying a second reference that can drift.

## Review a change

Follow the steps from a clean checkout when possible. Check links with the intended access level. Distinguish steps you ran from steps you only reviewed. Update the project index and any [website links](guides.md) that use the changed path.

[Documentation index](index.md)
