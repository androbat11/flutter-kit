# Sharing analysis_options.yaml rules across packages

## The problem
`dart format` and `dart analyze` read the **nearest** `analysis_options.yaml` to each file.
If a nested package (e.g. `cli/command_runner/`) has its own file, it **replaces** the parent's
settings for every file inside that package. It does not merge with them.

Symptom: `formatter: page_width: 60` is set in `cli/analysis_options.yaml`, but files in
`cli/command_runner/` are still formatted at the default width of 80.

## The fix: `include`
Make the nested file inherit from the root one:

```yaml
# cli/command_runner/analysis_options.yaml
include: ../analysis_options.yaml
```

Then keep the shared rules in one place, the root file:

```yaml
# cli/analysis_options.yaml
include: package:lints/recommended.yaml

linter:
  rules:
    - camel_case_types

formatter:
  page_width: 60
```

The nested package now gets the lints, linter rules and formatter settings from the root.
Anything you add to the nested file overrides the inherited value.

## Rules of thumb
* Every new package under `cli/` needs its own `include: ../analysis_options.yaml`
  (adjust the `../` depth to match its location).
* Don't set `formatter:` in nested files unless that package should deliberately differ.
* `include` paths are relative to the file that contains them.
* `dart format` never rewraps comments, only code.

## Verifying
```sh
dart format --output=none .   # lists files that would change, writes nothing
dart analyze
```
Both are wrapped by the `justfile` (`just format`, `just lint`).
