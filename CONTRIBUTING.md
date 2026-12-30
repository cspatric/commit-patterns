# How to contribute? 🤝

This is a completely free project that accepts contributions through pull requests on GitHub. This document aligns contributions with the project's standards. If you have any questions, [open an issue](https://github.com/cspatric/commit-patterns/issues/new).

## What you can contribute 💡

- Fix typos or improve the text of the [README](README.md).
- Suggest new commit types or emojis (for a new type, open an issue first so we can discuss it).
- Improve the scripts: [commit-msg.sh](commit-msg.sh), [push.sh](push.sh), [install.sh](install.sh) and [prepare-commit-msg.sh](prepare-commit-msg.sh).
- Report problems and ask questions.

## Steps 🚀

1. Fork this repository.
2. Create a branch from `main`:

   ```bash
   git switch -c my-contribution
   ```

3. Make your changes.
4. Write your commits in English, following the [project's pattern](#commit-pattern-).
5. Open a pull request with a short summary of what was added or changed. If it resolves an issue, mention its number, as in `Closes #123`.

## Commit pattern 📜

Use the same format this project teaches:

```text
:emoji: type(optional scope): description
```

Example: `:sparkles: feat: add login page`. The types and emojis are in the [README](README.md).

To validate your messages automatically, install the `commit-msg` hook in your fork:

```bash
./install.sh
```

## Adding a new commit type 🧩

A new type has to be updated in all of these places. If one is missing, the hook rejects the commit or the scripts no longer match the README:

- [README.md](README.md): the list of types, the emoji table and the examples table.
- [commit-msg.sh](commit-msg.sh): the `TYPES` variable and the help message.
- [push.sh](push.sh): the menu and the `case`.

## Before opening the pull request ✅

- Links are in their most authentic form, with no shorteners and no affiliate links.
- The scripts you changed have been tested. To check the syntax: `bash -n script-name.sh`.
- Your commits follow the pattern above.

## License 📄

By contributing, you agree that your contribution will be made available under the [project's license](LICENSE).
