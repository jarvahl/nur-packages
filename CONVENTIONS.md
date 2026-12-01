# Repository conventions

## Commits

Commit messages use the following format:

```text
<scope>: <imperative description>
```

Rules:

- Write commit messages in English.
- Use a package name or repository area as the scope.
- Use an imperative description.
- Do not end the description with a period.
- Keep one logical change per commit.

Examples:

```text
repo: initialize NUR repository
lightpanda: add package
lightpanda: update to 1.0.7
lightpanda: build from source
ci: build packages on supported systems
flake: expose packages for all systems
readme: document available packages
```
