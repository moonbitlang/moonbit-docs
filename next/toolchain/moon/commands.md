# Command-Line Help for `moon`

This document contains the help content for the `moon` command-line program.

For the separate `moonx` command, which runs scripts and published tools without
installing them first, see [Running Scripts and Tools with `moonx`](moonx.md).

```{hint}
For the up-to-date manual, please check out [moon's repository](https://github.com/moonbitlang/moon/blob/main/docs/manual/src/commands.md)
```

**Command Overview:**

* [`moon`↴](#moon)
* [`moon new`↴](#moon-new)
* [`moon build`↴](#moon-build)
* [`moon check`↴](#moon-check)
* [`moon fix`↴](#moon-fix)
* [`moon prove`↴](#moon-prove)
* [`moon run`↴](#moon-run)
* [`moon test`↴](#moon-test)
* [`moon testcli`↴](#moon-testcli)
* [`moon clean`↴](#moon-clean)
* [`moon fmt`↴](#moon-fmt)
* [`moon doc`↴](#moon-doc)
* [`moon explain`↴](#moon-explain)
* [`moon info`↴](#moon-info)
* [`moon bench`↴](#moon-bench)
* [`moon add`↴](#moon-add)
* [`moon remove`↴](#moon-remove)
* [`moon install`↴](#moon-install)
* [`moon tree`↴](#moon-tree)
* [`moon fetch`↴](#moon-fetch)
* [`moon run-postadd`↴](#moon-run-postadd)
* [`moon search`↴](#moon-search)
* [`moon view`↴](#moon-view)
* [`moon work`↴](#moon-work)
* [`moon work init`↴](#moon-work-init)
* [`moon work use`↴](#moon-work-use)
* [`moon work sync`↴](#moon-work-sync)
* [`moon login`↴](#moon-login)
* [`moon whoami`↴](#moon-whoami)
* [`moon register`↴](#moon-register)
* [`moon publish`↴](#moon-publish)
* [`moon package`↴](#moon-package)
* [`moon deprecate`↴](#moon-deprecate)
* [`moon update`↴](#moon-update)
* [`moon coverage`↴](#moon-coverage)
* [`moon coverage analyze`↴](#moon-coverage-analyze)
* [`moon coverage report`↴](#moon-coverage-report)
* [`moon coverage clean`↴](#moon-coverage-clean)
* [`moon generate-build-matrix`↴](#moon-generate-build-matrix)
* [`moon upgrade`↴](#moon-upgrade)
* [`moon shell-completion`↴](#moon-shell-completion)
* [`moon version`↴](#moon-version)

## `moon`

**Usage:** `moon [OPTIONS] <COMMAND>`

**Subcommands:**

* `new` — Create a new MoonBit module
* `build` — Build the current package
* `check` — Check the current package, but don't build object files
* `fix` — Apply source and package manifest fixes (experimental)
* `prove` — Prove the current package
* `run` — Run a main package
* `test` — Test the current package
* `testcli` — Run CLI tests with the current toolchain's mooncram
* `clean` — Remove local build outputs or configured global caches
* `fmt` — Format source code
* `doc` — Generate documentation or searching documentation for a symbol
* `explain` — Explain compiler diagnostics and language topics
* `info` — Generate public interface (`.mbti`) files for all packages in the module or workspace
* `bench` — Run benchmarks in the current package
* `add` — Add a dependency
* `remove` — Remove a dependency
* `install` — Install a binary package globally
* `tree` — Display the dependency tree
* `fetch` — Download a package to .repos directory (unstable)
* `run-postadd` — Explicitly run a legacy postadd script (temporary compatibility command)
* `search` — Search modules and package summaries in the registry
* `view` — View a registry module or a user's published modules
* `work` — Workspace maintenance commands
* `login` — Log in to your account
* `whoami` — Show login status and username
* `register` — Register an account at mooncakes.io
* `publish` — Publish the current module
* `package` — Package the current module
* `deprecate` — Deprecate or restore all existing versions of a published module
* `update` — Refresh registry metadata and report dependency updates
* `coverage` — Code coverage utilities
* `generate-build-matrix` — Generate build matrix for benchmarking (legacy feature)
* `upgrade` — Upgrade toolchains
* `shell-completion` — Generate shell completion for bash/elvish/fish/pwsh/zsh to stdout
* `version` — Print version information and exit



## `moon new`

Create a new MoonBit module

The SDK's project generator handles all arguments after `new`. Run `moon new --help` to see the options supported by your SDK.

**Usage:** `moon new [ARGS]...`

**Arguments:**

* `<ARGS>` — Arguments forwarded to the project generator



## `moon build`

Build the current package

A successful build also lists each executable and foreign library it built on stdout, with its package, target backend and absolute path. `--quiet` does not hide the list. With `--output-json`, each one is an `artifact` JSON message instead.

**Usage:** `moon build [OPTIONS] [PATH]...`

**Arguments:**

* `<PATH>` — Paths to the packages that should be built, or one standalone `.mbtx` file

**Options:**

* `-g`, `--debug` — Emit debug information
* `--release` — Compile in release mode
* `--strip` — Enable stripping debug information
* `--no-strip` — Disable stripping debug information
* `--target <TARGET>` — Select output target

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `--enable-coverage` — Enable coverage instrumentation
* `--sort-input` — Sort input files
* `--output-wat` — Output WAT instead of WASM
* `-d`, `--deny-warn` — Treat all warnings as errors
* `--no-render` — Don't render diagnostics (in raw human-readable format)
* `--output-json` — Output diagnostics in JSON format
* `--warn-list <WARN_LIST>` — Warn list config
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--render-no-loc <MIN_LEVEL>` — Render no-location diagnostics starting from a certain level

  Default value: `error`

  Possible values: `info`, `warn`, `error`

* `--diagnostic-limit <N>` — Limit the number of rendered diagnostics
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `-w`, `--watch` — Monitor the file system and automatically build artifacts



## `moon check`

Check the current package, but don't build object files

A successful check also updates `pkg.generated.mbti` of the checked local packages whose preferred backend is checked, as `moon info` does. Pass `--no-mbti` to skip this.

**Usage:** `moon check [OPTIONS] [PATH]...`

**Arguments:**

* `<PATH>` — Filesystem path to a package directory, `.mbt` / `.mbt.md` selector, or standalone `.mbtx` file

**Options:**

* `-g`, `--debug` — Emit debug information
* `--release` — Compile in release mode
* `--strip` — Enable stripping debug information
* `--no-strip` — Disable stripping debug information
* `--target <TARGET>` — Select output target

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `--enable-coverage` — Enable coverage instrumentation
* `--sort-input` — Sort input files
* `--output-wat` — Output WAT instead of WASM
* `-d`, `--deny-warn` — Treat all warnings as errors
* `--no-render` — Don't render diagnostics (in raw human-readable format)
* `--output-json` — Output diagnostics in JSON format
* `--warn-list <WARN_LIST>` — Warn list config
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--render-no-loc <MIN_LEVEL>` — Render no-location diagnostics starting from a certain level

  Default value: `error`

  Possible values: `info`, `warn`, `error`

* `--diagnostic-limit <N>` — Limit the number of rendered diagnostics
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `-w`, `--watch` — Monitor the file system and automatically check files
* `--patch-file <PATCH_FILE>` — The patch file to check. Only valid when the selector resolves to a single package
* `--explain` — Whether to explain the error code with details
* `--fmt` — Check whether the code is properly formatted
* `--json` — Output one complete JSON result to stdout
* `--no-mbti` — Do not update `pkg.generated.mbti` files of the checked packages



## `moon fix`

Apply source and package manifest fixes (experimental)

Runs the same check as `moon check` and applies the fixes attached to its diagnostics, but only those that still match the files and pass the fix checks; any other fix is skipped as a whole. A compiler fix is applied only if every target backend that compiles its file proposes it. Pass `--verbose` to see why a fix was skipped.

Selecting a package also allows fixes for deprecated `is-main` and boolean `link` in its `moon.pkg`. Use `--warn-list=-27` to suppress deprecated syntax fixes.

Files select only themselves; directories select their package. Declared prebuild outputs and file symlinks are excluded. Writes are atomic per file; a failed run may retain files changed earlier. Exit 0 means the fix workflow completed, even if compiler diagnostics remain. At most four rounds write files, followed by a check of the final contents.

**Usage:** `moon fix [OPTIONS] [PATH]...`

**Arguments:**

* `<PATH>` — Package directory or source file to fix (file paths restrict edits to that file)

**Options:**

* `--target <TARGET>` — Select the target backends to check

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `--warn-list <WARN_LIST>` — Warn list config (pending deprecation warnings are enabled by default)
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `--diff` — Preview only the first round as a unified diff; later rounds may propose further changes



## `moon prove`

Prove the current package

Set `MOON_PROVE_PRELUDE_OVERRIDE` to a directory containing `moonbit_builtin_prelude.mlw` to replace the toolchain's proof prelude.

**Usage:** `moon prove [OPTIONS] [PATH]`

**Arguments:**

* `<PATH>` — The file-system path to the package or file in package to prove

**Options:**

* `--why3-config <PATH>` — Use a user-supplied Why3 configuration file instead of the generated default
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `-d`, `--deny-warn` — Treat all warnings as errors
* `--no-render` — Don't render diagnostics (in raw human-readable format)
* `--output-json` — Output diagnostics in JSON format
* `--warn-list <WARN_LIST>` — Warn list config
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--render-no-loc <MIN_LEVEL>` — Render no-location diagnostics starting from a certain level

  Default value: `error`

  Possible values: `info`, `warn`, `error`

* `--diagnostic-limit <N>` — Limit the number of rendered diagnostics



## `moon run`

Run a main package

**Usage:** `moon run [OPTIONS] <PACKAGE_OR_MBT_FILE|-e <SCRIPT>> [ARGS]...`

**Arguments:**

* `<PACKAGE_OR_MBT_FILE>` — The package, .mbt/.mbtx file, or `-` to read `.mbtx` source from stdin
* `<ARGS>` — The arguments provided to the program to be run

**Options:**

* `-e <SCRIPT>` — Run `.mbtx` source passed in as a string
* `-g`, `--debug` — Emit debug information
* `--release` — Compile in release mode
* `--strip` — Enable stripping debug information
* `--no-strip` — Disable stripping debug information
* `--target <TARGET>` — Select output target

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `--enable-coverage` — Enable coverage instrumentation
* `--sort-input` — Sort input files
* `--output-wat` — Output WAT instead of WASM
* `-d`, `--deny-warn` — Treat all warnings as errors
* `--no-render` — Don't render diagnostics (in raw human-readable format)
* `--output-json` — Output diagnostics in JSON format
* `--warn-list <WARN_LIST>` — Warn list config
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--render-no-loc <MIN_LEVEL>` — Render no-location diagnostics starting from a certain level

  Default value: `error`

  Possible values: `info`, `warn`, `error`

* `--diagnostic-limit <N>` — Limit the number of rendered diagnostics
* `--wasm-policy <PATH>` — Pass a moonrun JSON policy file to Wasm backends; ignored by other backends
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `--build-only` — Only build, do not run the code
* `--profile` — Profile the native executable using Time Profiler on macOS or perf on Linux



## `moon test`

Test the current package

Test executables run in parallel using the available CPU count by default. Use `-j N` to set the maximum number of concurrent executables, or `--no-parallelize` to run them sequentially without limiting build parallelism.

**Usage:** `moon test [OPTIONS] [PATH]...`

**Arguments:**

* `<PATH>` — Run tests for package directories, files inside packages, or one standalone `.mbtx` script.

   An explicit `.mbtx` path tests only that script, even inside a project. The script must define `fn main`, but tests use a generated entrypoint and do not execute the script's main. Package-wide testing excludes `.mbtx` scripts. Outside a project, a single `.mbt` or `.mbt.md` file can also be tested.

**Options:**

* `-g`, `--debug` — Emit debug information
* `--release` — Compile in release mode
* `--strip` — Enable stripping debug information
* `--no-strip` — Disable stripping debug information
* `--target <TARGET>` — Select output target

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `--enable-coverage` — Enable coverage instrumentation
* `--sort-input` — Sort input files
* `--output-wat` — Output WAT instead of WASM
* `-d`, `--deny-warn` — Treat all warnings as errors
* `--no-render` — Don't render diagnostics (in raw human-readable format)
* `--output-json` — Output diagnostics in JSON format
* `--warn-list <WARN_LIST>` — Warn list config
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--render-no-loc <MIN_LEVEL>` — Render no-location diagnostics starting from a certain level

  Default value: `error`

  Possible values: `info`, `warn`, `error`

* `--diagnostic-limit <N>` — Limit the number of rendered diagnostics
* `--wasm-policy <PATH>` — Pass a moonrun JSON policy file to Wasm backends; ignored by other backends
* `-p`, `--package <PACKAGE>` — Run test in the specified package
* `-i`, `--index <INDEX>` — Run only the index-th test in the file. Accepts a single index or a left-inclusive right-exclusive range like `0-2`. Only valid when a single file is selected. Implies `--include-skipped`
* `--doc-index <DOC_INDEX>` — Run only the index-th doc test in the file. Only valid when a single file is selected. Implies `--include-skipped`
* `-u`, `--update` — Update the test snapshot
* `-l`, `--limit <LIMIT>` — Limit of expect test update passes to run, in order to avoid infinite loops

  Default value: `256`
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `--build-only` — Only build, do not run the tests
* `--profile` — Profile native test executables using Time Profiler on macOS or perf on Linux
* `--no-parallelize` — Run the tests in a target backend sequentially
* `--outline` — Print the outline of tests to be executed and exit
* `--test-failure-json` — Print failure message in JSON format
* `--patch-file <PATCH_FILE>` — Path to the patch file
* `--include-skipped` — Run tests marked `#skip`. By default, matching marked tests count as skipped. Automatically implied when `--index` or `--doc-index` is set
* `-f`, `--filter <FILTER>` — Run only tests whose name matches the given glob pattern. Supports `*` (matches any sequence) and `?` (matches any single character)



## `moon testcli`

Run CLI tests with the current toolchain's mooncram

Executes `moonrun <toolchain>/bin/mooncram.wasm -- [ARGS]...` without loading a MoonBit project. All arguments after `testcli`, including `--help`, `--version`, and `--`, are forwarded unchanged.

Uses the current toolchain, including MOON_TOOLCHAIN_ROOT and MOONRUN_OVERRIDE. Moon options such as `-C` must appear before `testcli`; `--trace` is not supported before this command.

**Usage:** `moon testcli [ARGS]...`

**Arguments:**

* `<ARGS>` — Arguments forwarded to mooncram



## `moon clean`

Remove local build outputs or configured global caches

**Usage:** `moon clean [OPTIONS]`

**Options:**

* `--dep-cache` — Remove the global dependency-source cache instead of `_build`
* `--build-cache` — Remove the global build-artifact cache instead of `_build`
* `--registry-cache` — Remove cached HTTP registry metadata instead of `_build`. Uses MOON_REGISTRY_CACHE when set; leaves the Git index, source archives, and credentials intact. This also works outside a project



## `moon fmt`

Format source code

**Usage:** `moon fmt [OPTIONS] [PATH]... [-- <ARGS>...]`

**Arguments:**

* `<PATH>` — Paths to packages, files selecting their containing package, or standalone `.mbtx` scripts

   An explicit `.mbtx` path formats only that script, with or without a surrounding project. Multiple scripts and package paths can be combined. Without paths, standalone scripts are excluded from package formatting. `--check` fails if a selected script needs formatting.
* `<ARGS>` — Extra arguments passed to the formatter (after --)

**Options:**

* `--check` — Check only and don't change the source code
* `--sort-input` — Sort input files
* `--warn` — Warn if code is not properly formatted



## `moon doc`

Generate documentation or searching documentation for a symbol

**Usage:** `moon doc [OPTIONS] [SYMBOL]`

**Arguments:**

* `<SYMBOL>` — [Deprecated] The symbol to query documentation for. Use `moon ide doc <SYMBOL>` instead.

**Options:**

* `--serve` — Start a web server to serve the documentation
* `-b`, `--bind <BIND>` — The address of the server

  Default value: `127.0.0.1`
* `-p`, `--port <PORT>` — The port of the server

  Default value: `3000`
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date



## `moon explain`

Explain compiler diagnostics and language topics

**Usage:** `moon explain <--diagnostic [<ID_OR_NAME>]|--attribute [<NAME>]>`

**Options:**

* `--diagnostic <ID_OR_NAME>` — Explain diagnostics. Without a query, list diagnostic codes and names
* `--attribute <NAME>` — Explain attributes. Without a query, list attribute names



## `moon info`

Generate public interface (`.mbti`) files for all packages in the module or workspace

By default, `moon info` writes `pkg.generated.mbti` using the preferred target of each selected module, falling back to `wasm`.

`--target` inspects backend-specific interfaces and reports differences, but does not change which backend is written to `pkg.generated.mbti`.

**Usage:** `moon info [OPTIONS] [PATH]...`

**Arguments:**

* `<PATH>` — The file-system path to the package or file in package to emit `mbti` files for

   Conflicts with `--package`.

**Options:**

* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `--target <TARGET>` — Inspect one or more target backends without changing the canonical `pkg.generated.mbti` output

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `-p`, `--package <PACKAGE>` — The full or subset of name of the package to emit `mbti` files for



## `moon bench`

Run benchmarks in the current package

**Usage:** `moon bench [OPTIONS] [PATH]...`

**Arguments:**

* `<PATH>` — Run benchmarks for a filesystem path. `PATH` may point to a package directory or a file inside a package

**Options:**

* `-g`, `--debug` — Emit debug information
* `--release` — Compile in release mode
* `--strip` — Enable stripping debug information
* `--no-strip` — Disable stripping debug information
* `--target <TARGET>` — Select output target

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`, `all`

* `--enable-coverage` — Enable coverage instrumentation
* `--sort-input` — Sort input files
* `--output-wat` — Output WAT instead of WASM
* `-d`, `--deny-warn` — Treat all warnings as errors
* `--no-render` — Don't render diagnostics (in raw human-readable format)
* `--output-json` — Output diagnostics in JSON format
* `--warn-list <WARN_LIST>` — Warn list config
* `-j`, `--jobs <JOBS>` — Set the max number of jobs to run in parallel
* `--render-no-loc <MIN_LEVEL>` — Render no-location diagnostics starting from a certain level

  Default value: `error`

  Possible values: `info`, `warn`, `error`

* `--diagnostic-limit <N>` — Limit the number of rendered diagnostics
* `-p`, `--package <PACKAGE>` — Run benchmarks in the specified package
* `-f`, `--file <FILE>` — Run benchmarks in the specified file. Only valid when `--package` is also specified
* `-i`, `--index <INDEX>` — Run only the index-th benchmark in the file. Accepts a single index or a left-inclusive right-exclusive range like `0-2`. Only valid when a single file is selected
* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `--build-only` — Only build, do not bench
* `--no-parallelize` — Run the benchmarks in a target backend sequentially



## `moon add`

Add a dependency

**Usage:** `moon add [OPTIONS] <MODULE>`

**Arguments:**

* `<MODULE>` — The registry module name to add

**Options:**

* `-u`, `--upgrade` — Allow changing the version of an existing dependency
* `--no-update` — Do not refresh registry metadata before adding the dependency



## `moon remove`

Remove a dependency

**Usage:** `moon remove [OPTIONS] <MODULE>`

**Arguments:**

* `<MODULE>` — The registry module name to remove



## `moon install`

Install a MoonBit executable. Dependency synchronization happens automatically
during commands such as `moon check`, `moon build`, and `moon test`; do not use
`moon install` for that purpose.

**Usage:** `moon install [OPTIONS] [SOURCE] [PATH_IN_REPO]`

Examples:

```shell
moon install user/module/pkg
moon install user/module/cmd/...
moon install ./cmd/tool
moon install ./cmd/...
moon install https://github.com/owner/repo/tree/0123456789abcdef0123456789abcdef01234567/cmd/tool
moon install https://github.com/owner/repo.git cmd/tool --branch main
moon install https://github.com/owner/repo.git cmd/... --tag v1.0.0
```

Paste a public GitHub directory permalink containing a full 40-character
commit SHA to install from its source archive. For branches or tags, use the
repository URL, PATH_IN_REPO, and --branch or --tag instead.

**Arguments:**

* `<SOURCE>` — Install source.

   Interpretation order:

     1. local path (`./`, `../`, `/`, Windows drive)
     2. git URL
     3. registry package path (`user/module/pkg[@version]`)

   Use `/...` suffix to install all matching main packages.
* `<PATH_IN_REPO>` — Filesystem path inside the repository source.
   Used only when SOURCE is a git URL.

   Use `/...` suffix to install all matching main packages under this path prefix.

**Options:**

* `--bin <DIR>` — Specify installation directory (default: ~/.moon/bin/)
* `--path <PATH>` — Install from local path instead of registry
* `--rev <REV>` — Git revision to checkout (commit hash, requires git URL)
* `--branch <BRANCH>` — Git branch to checkout (requires git URL)
* `--tag <TAG>` — Git tag to checkout (requires git URL)



## `moon tree`

Display the dependency tree

Text output expands each dependency once per root. When another path reaches a dependency whose children were already displayed, the dependency remains visible with `(*)`, but its children are omitted. Use `--no-dedupe` to repeat those subgraphs. Cycles remain marked as `(cycle)`. JSON output represents shared dependencies once and preserves their relationships as edges.

**Usage:** `moon tree [OPTIONS]`

**Options:**

* `--json` — Output one complete JSON result to stdout
* `--no-dedupe` — Repeat dependency subgraphs instead of marking them with `(*)`
* `--package` — Show the package-level dependency graph instead of the module-level tree

   Text output expands source imports from every package in the selected module. With `--json`, the result contains every non-standard-library package in the resolved project, all import target kinds, and the selected module's packages in `root`.
* `--target <TARGET>` — Select the backend for the package dependency graph

   Defaults to the selected module's preferred target, then wasm. JSON output records the selected backend in `target`; all edges belong to it.

  Possible values: `wasm`, `wasm-gc`, `js`, `native`, `llvm`




## `moon fetch`

Download a package to .repos directory (unstable)

Note: This is an unstable command and may change or be removed in future versions.

**Usage:** `moon fetch [OPTIONS] <MODULE[@VERSION]>`

**Arguments:**

* `<MODULE[@VERSION]>` — The registry module name to fetch in the form of `<author>/<module_name>[@<version>]`

**Options:**

* `--no-update` — Do not refresh registry metadata before fetching



## `moon run-postadd`

Explicitly run a legacy postadd script (temporary compatibility command)

Dependencies no longer run postadd automatically. This command runs only the selected module's script, every time it is invoked. It does not download or reinstall sources. Without MODULE, use the current module, including sources selected with `moon -C <directory> run-postadd`.

Postadd is being retired. If you still need it, please open an issue at https://github.com/moonbitlang/moon/issues describing your use case.

**Usage:** `moon run-postadd [MODULE]`

**Arguments:**

* `<MODULE>` — Installed dependency module name, without a version (defaults to the current module)



## `moon search`

Search modules and package summaries in the registry

Results follow the registry's ranking, as on mooncakes.io (most downloaded first). Each module includes its version, description, download count, repository link, and matching package excerpts when available. Summaries from older versions are labeled, and a count indicates when only some matching packages are shown.

With --json, the result also preserves the registry's summary fragments and match markers. Registries without package summaries remain supported.

**Usage:** `moon search [OPTIONS] <KEYWORD>`

**Arguments:**

* `<KEYWORD>` — The keyword to search for

**Options:**

* `-l`, `--limit <LIMIT>` — Limit the number of search results

  Default value: `20`
* `--json` — Print search results as JSON



## `moon view`

View a registry module or a user's published modules

`moon view <username/module[@version]>` shows live registry metadata for the latest release or an exact version. Add --versions to list every release, newest first, including deprecated versions and their reasons.

`moon view <username>` lists all modules on that user's public registry profile, sorted by name, with their latest versions and deprecation reasons. No login is required. Use `moon view --my` as a shortcut for your saved username after running `moon login`.

These commands work outside a project and respect the configured registry. With --json, a versioned report contains a result (module metadata, an array of releases for --versions, or a user profile), status, and messages.

**Usage:** `moon view [OPTIONS] [USER_OR_MODULE]`

**Arguments:**

* `<USER_OR_MODULE>` — Username to list, or username/module[@version] to inspect

**Options:**

* `--my` — List all modules published under your logged-in username
* `--versions` — List all published versions of the module
* `--json` — Print the result as JSON



## `moon work`

Workspace maintenance commands

**Usage:** `moon work <COMMAND>`

**Subcommands:**

* `init` — Create a workspace manifest
* `use` — Add modules to the workspace manifest
* `sync` — Sync workspace dependency versions into member manifests



## `moon work init`

Create a workspace manifest

**Usage:** `moon work init [PATHS]...`

**Arguments:**

* `<PATHS>` — Module directories to add to the workspace



## `moon work use`

Add modules to the workspace manifest

**Usage:** `moon work use <PATHS>...`

**Arguments:**

* `<PATHS>` — Module directories to add to the workspace



## `moon work sync`

Sync workspace dependency versions into member manifests

**Usage:** `moon work sync`



## `moon login`

Log in to your account

**Usage:** `moon login`



## `moon whoami`

Show login status and username

**Usage:** `moon whoami`



## `moon register`

Register an account at mooncakes.io

**Usage:** `moon register`



## `moon publish`

Publish the current module

Publication permissions and visibility are checked by the registry. With --dry-run, validate the publication without creating a release.

**Usage:** `moon publish [OPTIONS]`

**Options:**

* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date



## `moon package`

Package the current module

**Usage:** `moon package [OPTIONS]`

**Options:**

* `--frozen` — Do not sync dependencies, assuming local dependencies are up-to-date
* `--list`



## `moon deprecate`

Deprecate or restore all existing versions of a published module

Pass `--reason <REASON>` to deprecate or `--undo` to restore.

Specify the full module name without a version selector. This command works outside a project and uses the same saved credentials as `moon publish`. Versions published later start undeprecated. Restoring clears all reasons; it does not recover previous per-version states.

Deprecation does not affect version selection. Commands that resolve dependencies warn about every selected deprecated module, including transitive dependencies, using the local registry index without refreshing it. `--quiet` hides these warnings.

With `--dry-run`, fetch the module's currently published versions and print the intended change for each release without modifying the registry. The preview uses optional API-bound credentials for the read-only lookup.

**Usage:** `moon deprecate [OPTIONS] <MODULE>`

**Arguments:**

* `<MODULE>` — Full module name, without a version selector

**Options:**

* `--reason <REASON>` — Deprecation reason, replacing any previous reasons
* `--undo` — Clear deprecation and reasons on all existing versions



## `moon update`

Refresh registry metadata and report dependency updates

With MOON_REGISTRY_API=1, refresh the selected module or workspace's exact dependency versions and query each module's current latest version. Report available updates and deprecation status without changing declarations, downloading sources, or running build hooks. Partial refresh failures return a nonzero exit status; successful refreshes remain cached.

Otherwise, synchronize the Git registry index and symbols as before. This mode also works outside a project.

**Usage:** `moon update`



## `moon coverage`

Code coverage utilities

Runs the toolchain's `bin/moon_cove.wasm` through `moonrun`.

**Usage:** `moon coverage <COMMAND>`

**Subcommands:**

* `analyze` — Run test with instrumentation and report coverage
* `report` — Generate code coverage report
* `clean` — Clean up coverage artifacts



## `moon coverage analyze`

Run test with instrumentation and report coverage

**Usage:** `moon coverage analyze [OPTIONS] [-- <EXTRA_FLAGS>...]`

**Arguments:**

* `<EXTRA_FLAGS>` — Extra flags passed directly to `moon_cove`

**Options:**

* `-p`, `--package <PACKAGE>` — Analyze coverage for a specific package



## `moon coverage report`

Generate code coverage report

**Usage:** `moon coverage report [args]... [COMMAND]`

**Arguments:**

* `<args>` — Arguments to pass to the coverage utility

**Options:**

* `-h`, `--help` — Show help for the coverage utility



## `moon coverage clean`

Clean up coverage artifacts

**Usage:** `moon coverage clean`



## `moon generate-build-matrix`

Generate build matrix for benchmarking (legacy feature)

**Usage:** `moon generate-build-matrix [OPTIONS] --output-dir <OUT_DIR>`

**Options:**

* `-n <NUMBER>` — Set all of `drow`, `dcol`, `mrow`, `mcol` to the same value
* `--drow <DIR_ROWS>` — Number of directory rows
* `--dcol <DIR_COLS>` — Number of directory columns
* `--mrow <MOD_ROWS>` — Number of module rows
* `--mcol <MOD_COLS>` — Number of module columns
* `-o`, `--output-dir <OUT_DIR>` — The output directory



## `moon upgrade`

Upgrade toolchains

**Usage:** `moon upgrade [OPTIONS]`

**Options:**

* `-f`, `--force` — Force upgrade
* `--dev` — Install the latest development version



## `moon shell-completion`

Generate shell completion for bash/elvish/fish/pwsh/zsh to stdout

**Usage:** `moon shell-completion [OPTIONS]`


Discussion:
Enable tab completion for Bash, Elvish, Fish, Zsh, or PowerShell
The script is output on `stdout`, allowing one to re-direct the
output to the file of their choosing. Where you place the file
will depend on which shell, and which operating system you are
using. Your particular configuration may also determine where
these scripts need to be placed.

The completion scripts won't update itself, so you may need to
periodically run this command to get the latest completions.
Or you may put `eval "$(moon shell-completion --shell <SHELL>)"`
in your shell's rc file to always load newest completions on startup.
Although it's considered not as efficient as having the completions
script installed.

Here are some common set ups for the three supported shells under
Unix and similar operating systems (such as GNU/Linux).

Bash:

Completion files are commonly stored in `/etc/bash_completion.d/` for
system-wide commands, but can be stored in
`~/.local/share/bash-completion/completions` for user-specific commands.
Run the command:

    $ mkdir -p ~/.local/share/bash-completion/completions
    $ moon shell-completion --shell bash >> ~/.local/share/bash-completion/completions/moon

This installs the completion script. You may have to log out and
log back in to your shell session for the changes to take effect.

Bash (macOS/Homebrew):

Homebrew stores bash completion files within the Homebrew directory.
With the `bash-completion` brew formula installed, run the command:

    $ mkdir -p $(brew --prefix)/etc/bash_completion.d
    $ moon shell-completion --shell bash > $(brew --prefix)/etc/bash_completion.d/moon.bash-completion

Fish:

Fish completion files are commonly stored in
`$HOME/.config/fish/completions`. Run the command:

    $ mkdir -p ~/.config/fish/completions
    $ moon shell-completion --shell fish > ~/.config/fish/completions/moon.fish

This installs the completion script. You may have to log out and
log back in to your shell session for the changes to take effect.

Elvish:

Elvish completions are commonly stored in a single `completers` module.
A typical module search path is `~/.config/elvish/lib`, and
running the command:

    $ moon shell-completion --shell elvish >> ~/.config/elvish/lib/completers.elv

will install the completions script. Note that use `>>` (append)
instead of `>` (overwrite) to prevent overwriting the existing completions
for other commands. Then prepend your rc.elv with:

    `use completers`

to load the `completers` module and enable completions.

Zsh:

ZSH completions are commonly stored in any directory listed in
your `$fpath` variable. To use these completions, you must either
add the generated script to one of those directories, or add your
own to this list.

Adding a custom directory is often the safest bet if you are
unsure of which directory to use. First create the directory; for
this example we'll create a hidden directory inside our `$HOME`
directory:

    $ mkdir ~/.zfunc

Then add the following lines to your `.zshrc` just before
`compinit`:

    fpath+=~/.zfunc

Now you can install the completions script using the following
command:

    $ moon shell-completion --shell zsh > ~/.zfunc/_moon

You must then open a new zsh session, or simply run

    $ . ~/.zshrc

for the new completions to take effect.

Custom locations:

Alternatively, you could save these files to the place of your
choosing, such as a custom directory inside your $HOME. Doing so
will require you to add the proper directives, such as `source`ing
inside your login script. Consult your shells documentation for
how to add such directives.

PowerShell:

The powershell completion scripts require PowerShell v5.0+ (which
comes with Windows 10, but can be downloaded separately for windows 7
or 8.1).

First, check if a profile has already been set

    PS C:\> Test-Path $profile

If the above command returns `False` run the following

    PS C:\> New-Item -path $profile -type file -force

Now open the file provided by `$profile` (if you used the
`New-Item` command it will be
`${env:USERPROFILE}\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`

Next, we either save the completions file into our profile, or
into a separate file and source it inside our profile. To save the
completions into our profile simply use

    PS C:\> moon shell-completion --shell powershell >>
    ${env:USERPROFILE}\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1

This discussion is taken from `rustup completions` command with some changes.


**Options:**

* `--shell <SHELL>` — The shell to generate completion for

  Default value: `<your shell>`

  Possible values: `bash`, `elvish`, `fish`, `powershell`, `zsh`




## `moon version`

Print version information and exit

**Usage:** `moon version [OPTIONS]`

**Options:**

* `--all` — Print all version information
* `--json` — Print version information in JSON format
* `--no-path` — Do not print the path



<hr/>

<small><i>
    This document was generated automatically by
    <a href="https://crates.io/crates/clap-markdown"><code>clap-markdown</code></a>.
</i></small>
