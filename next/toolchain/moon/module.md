# Module Configuration

moon uses a module file to identify and describe a module. The legacy format is `moon.mod.json`, 
and the new format is `moon.mod`. For full JSON schema, please check [moon's repository](https://github.com/moonbitlang/moon/blob/main/crates/moonbuild/template/mod.schema.json).

`moon.mod.json` is no longer accepted by ordinary toolchain commands.
Run `moon fmt` to migrate existing JSON manifests to `moon.mod` and `moon.pkg`
before checking or building the project. The JSON examples below are migration
references, not configurations for new projects.


Full syntax of moon.mod is as follows:

```
moon_mod ::= statement*
statement ::= import | assign | apply

import ::= "import" "{" (import_item ",")* import_item? "}" import_kind?
import_item ::= STRING

assign ::= LIDENT "=" expr

apply ::= LIDENT "(" (argument ",")* argument? ")"
argument ::= LIDENT ":" expr | STRING ":" expr  

expr ::= array | object | apply | STRING | INT | "true" | "false"
array ::= "[" (expr ",")* expr? "]"
object ::= "{" (field ",")* field? "}"
```


## Name

The `name` field is used to specify the name of the module, and it is required.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
name = "user/example"
```
``````

``````{tab-item} moon.mod.json
```json
{
  "name": "user/example"
  // ...
}
```
``````
`````````

The module name can contain letters, numbers, `_`, `-`, and `/`.

For modules published to [mooncakes.io](https://mooncakes.io), the module name must begin with the username. 

A major-version module path can end in `/vN`, as in `owner/library/v2`.
The root package's default alias is still `@library`; use explicit aliases
when importing multiple major versions. Publishing version `1.0.0` or later
is not supported before MoonBit 1.0.

## Version

The `version` field is used to specify the version of the module.

This field is optional. For modules published to [mooncakes.io](https://mooncakes.io), the version number must follow the [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html) specification.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
version = "0.1.0"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "version": "0.1.0"
}
```
``````
`````````

## Dependency Management

A dependency's declared version must exist in the registry.

Module dependencies are declared with `import` in `moon.mod`. The legacy
`moon.mod.json` format represents the same information in its `deps` field.

It is automatically managed by commands like `moon add` and `moon remove`.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
name = "username/hello"
import {
  "moonbitlang/x@0.4.6"
}
```
``````
``````{tab-item} moon.mod.json
```json
{
  "name": "username/hello",
  "deps": {
    "moonbitlang/x": "0.4.6"
  }
}
```
``````
`````````

You may also use a local dependency for module.

`````````{tab-set}
``````{tab-item} moon.mod
For new `moon.mod` format, the local dependency configuration is deprecated. 
The recommended way to use a local dependency is to configure it in `moon.work`.

For example, if you use `moon.work` to manage `user/module1` and `user/module2`:

```moonbit
// in moon.work
members = [
  "source/to/module1",
  "source/to/module2",
]
```

And `user/module1` uses `user/module2` as a dependency:

```moonbit
// in source/to/module1/moon.mod
import {
  "user/module2@0.1.0"
}
```

The `@version` part is ignored, `user/module2` is resolved from the local source instead of mooncakes.io.

``````
``````{tab-item} moon.mod.json
```json
{
  "name": "username/hello",
  "deps": {
    "username/other": {
      "path": "../other"
    }
  }
}
```
``````
`````````

## Meta Information

### README

The `readme` field is used to specify the path to the module's README file.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
readme = "README.md"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "readme": "README.md"
}
```
``````
`````````


### Repository

The `repository` field is used to specify the URL of the module's repository.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
repository = "link/to/your/repo"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "repository": "link/to/your/repo"
}
```
``````
`````````


### License

The `license` field is used to specify the license of the module. The license type must comply with the [SPDX License List](https://spdx.org/licenses/).


`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
license = "MIT"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "license": "MIT"
}
```
``````
`````````

### Keywords

The `keywords` field is used to specify the keywords for the module.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
keywords = ["example", "test"]
```
``````
``````{tab-item} moon.mod.json
```json
{
  "keywords": ["example", "test"]
}
```
``````
`````````

### Description

The `description` field is used to specify the description of the module.


`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
description = "This is a description of the module."
```
``````
``````{tab-item} moon.mod.json
```json
{
  "description": "This is a description of the module."
}
```
``````
`````````

## Publishing Files with `.moonignore`

Use `.moonignore` files to exclude files and directories from archives created
by `moon package` and `moon publish`. Each file uses gitignore-style patterns:

```text
# Generated output
build/
*.log

# Keep this fixture even though other log files are excluded
!fixtures/expected.log

# Keep selected root dotfiles that are excluded by default
!/.gitignore
!/.moonignore

# Keep a hidden directory and everything below it
!/.well-known/
!/.well-known/**
```

Publishing honors `.gitignore` rules by default. If a directory contains a
`.moonignore`, its rules are used instead of that directory's `.gitignore` when
creating the archive; the two files in the same directory are not combined.
This filtering is based on the patterns, regardless of whether a file is
tracked by Git.

Git's repository-local `.git/info/exclude` and global ignore configuration are
not consulted. Only the ignore files that belong to the project affect the
archive, so publishing the same contents does not depend on a user's Git
configuration.

By default, files and directories whose names begin with `.` are excluded at
every depth. The root-anchored examples above keep the two ignore files and
`.well-known/` in the archive. Re-including a directory does not automatically
re-include its contents, so the second `.well-known` rule is also needed.

The package-root `_build/` directory is always excluded and cannot be
re-included by an ignore rule or the deprecated `include` field. This fixed
exclusion does not apply to nested directories with the same name. For example,
`!/_build/` and `!/_build/**` cannot restore the package-root directory, while
`examples/_build/data.bin` is not excluded merely because a nested directory is
named `_build`.

Rules apply to the directory containing the ignore file and all of its
descendants. Rules inherited from parent directories remain in effect, while
later matching rules in nested directories take precedence. This includes `!`
rules that restore a previously excluded path whose parent directory is still
visible. A leading `/` anchors a pattern to the directory containing the ignore
file, while a trailing `/` matches directories.

Use [`moon package --list`](commands.md#moon-package) to inspect the files that
will be packaged.

### Deprecated `include` and `exclude` fields

```{warning}
The `include` and `exclude` fields in `moon.mod` and `moon.mod.json` are
deprecated. Use `.moonignore` for new and migrated modules.
```

Existing manifests may still use either field. When `include` is present, it is
an exhaustive allowlist: `exclude`, `.gitignore`, `.moonignore`, and the default
dot-prefixed-path exclusion are not applied. Use `!` patterns within `include`
for exceptions to the allowlist. The fixed exclusion of the package-root
`_build/` directory still applies.

Avoid combining these legacy fields with ignore files; migrate the complete
publishing policy to `.moonignore` instead.

## Preferred Target

The `preferred_target` field allows `moon` and the language server to know which target
should be used as the default target, avoiding the necessity to write `--target`
when developing a project targeting other backends than Wasm GC.

Set `preferred_target` on each module. Workspace-level `preferred-target` is deprecated;
`moon run` uses the selected module's own preferred target.


`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
preferred_target = "js"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "preferred-target": "js"
}
```
``````
`````````



## Supported Targets

The `supported_targets` field declares which backends this module is intended to support.
Unlike `preferred_target`, it does not choose a default target for commands. Use it to record
the module's compatibility surface in metadata.

`supported_targets` uses a compact target-set syntax:

- `js` for a single backend
- `+js+wasm-gc` for an explicit set of backends
- `+all-js` for all backends except `js`

For example:

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
supported_targets = "+js+wasm-gc"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "supported-targets": "+js+wasm-gc"
}
```
``````
`````````

Legacy array syntax is still accepted for compatibility:

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
supported_targets = ["js", "wasm-gc"]
```
``````
``````{tab-item} moon.mod.json
```json
{
  "supported-targets": ["js", "wasm-gc"]
}
```
``````
`````````

`preferred_target` and `supported_targets` are often used together:

- `preferred_target` says which backend `moon` should use by default
- `supported_targets` says which backends the module claims to support

When a package also defines `supported_targets`, the effective backend set is the intersection
of the module-level and package-level declarations.

For per-file conditional compilation inside a package, use [`targets`](package.md#conditional-compilation)
in `moon.pkg` / `moon.pkg.json` instead.

## Source directory

The `source` field is used to specify the source directory of the module.

It must be a relative path to a subdirectory of the directory containing the
module file.

When creating a module using the `moon new` command, a `src` directory will be automatically generated, and the default value of the `source` field will be `src`.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
source = "src"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "source": "src"
}
```
``````
`````````

When the `source` field does not exist, or its value is an empty string `""`, it
is equivalent to setting `source = "."`. This means that the source directory is
the same as the directory containing the module file.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
source = ""
```
```moonbit
source = "."
```
``````
``````{tab-item} moon.mod.json
```json
{
  "source": ""
}
```
```json
{
  "source": "."
}
```

`null` is equivalent to the cases above:

```json
{
  "source": null
}
```
``````
`````````
## Warning List

This is used to disable specific preset compiler warning numbers.

For example, in the following configuration, `-2` disables the warning number 2 (Unused variable).

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
warnings = "-2"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "warn-list": "-2"
}
```
``````
`````````

If multiple warnings need to be disabled, they can be directly connected and combined.


`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
warnings = "-2-4"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "warn-list": "-2-4"
}
```
``````
`````````

If it is necessary to activate certain warnings that were originally prohibited, use the plus sign.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
warnings = "+31"
```
``````
``````{tab-item} moon.mod.json
```json
{
  "warn-list": "+31"
}
```
``````
`````````

You can use `moonc check -warn-help` to see the list of preset compiler warning numbers.
In the output below, `mnemonic` is the symbolic warning name used in warning lists,
while `id` is the numeric form of the same warning.

```
$ moonc check -warn-help
Available warnings:
mnemonic                   description                                                     id state
unused_value               Unused variable or function.                                     1 warn
unused_value               Unused variable.                                                 2 warn
unused_type_declaration    Unused type declaration.                                         3 warn
missing_priv               Unused abstract type.                                            4 warn
unused_type_variable       Unused type variable.                                            5 warn
unused_constructor         Unused constructor.                                              6 warn
unused_field               Unused field or constructor argument.                            7 warn
redundant_modifier         Redundant modifier.                                              8 warn
struct_never_constructed   Struct never constructed.                                        9 warn
unused_pattern             Unused pattern.                                                 10 warn
partial_match              Partial pattern matching.                                       11 error
unreachable_code           Unreachable code.                                               12 warn
unresolved_type_variable   Unresolved type variable.                                       13 warn
alert or alert_<category>  All alerts or alerts with specific category.                    14 warn
unused_mut                 Unused mutability.                                              15 error
parser_inconsistency       Parser inconsistency check.                                     16 warn
ambiguous_loop_argument    Ambiguous usage of loop argument.                               17 warn
useless_loop               Useless loop expression.                                        18 warn
deprecated                 Deprecated API usage.                                           20 warn
missing_pattern_arguments  Some arguments of constructor are omitted in pattern.           21 warn
ambiguous_block            Ambiguous block.                                                22 warn
unused_try                 Useless try expression.                                         23 warn
unused_error_type          Useless error type.                                             24 warn
test_unqualified_package   Using implicitly imported API in test.                          25 warn
unused_catch_all           Useless catch all.                                              26 warn
deprecated_syntax          Deprecated syntax.                                              27 warn
todo                       Todo                                                            28 warn
unused_package             Unused package.                                                 29 warn
missing_package_alias      Empty package alias.                                            30 warn
unused_optional_argument   Optional argument never supplied.                               31 off
unused_default_value       Default value of optional argument never used.                  32 off
text_segment_excceed       Text segment exceed the line or column limits.                  33 warn
implicit_use_builtin       Implicit use of definitions from `moonbitlang/core/builtin`.    34 warn
reserved_keyword           Reserved keyword.                                               35 warn
block_label_shadowing      Block label shadows another label.                              36 warn
unused_block_label         Unused block label.                                             37 warn
missing_invariant          For-loop is missing an invariant.                               38 off
missing_reasoning          For-loop is missing a proof_reasoning.                          39 off
multiline_string_escape    Deprecated escape sequence in multiline string.                 40 error
missing_rest_mark          Missing `..` in map pattern.                                    41 warn
invalid_attribute          Invalid attribute.                                              42 warn
unused_attribute           Unused attribute.                                               43 warn
invalid_inline_wasm        Invalid inline-wasm.                                            44 error
unused_rest_mark           Useless `..` in pattern                                         46 warn
missing_definition         Unused pub definition because it does not exist in mbti file.   49 warn
method_shadowing           Local method shadows upstream method                            50 warn
ambiguous_precedence       Ambiguous operator precedence                                   51 warn
unused_loop_variable       Loop variable not updated in loop                               52 warn
unused_trait_bound         Unused trait bound                                              53 warn
ambiguous_range_direction  Ambiguous looping direction for range e1..=e2                   54 off
unannotated_ffi            Unannotated FFI param type                                      55 error
missing_pattern_field      Missing field in struct pattern                                 56 warn
missing_pattern_payload    Constructor pattern expect payload                              57 warn
unaligned_byte_access      Unaligned byte access in bits pattern                           59 warn
unused_struct_update       Unused struct update                                            60 warn
duplicate_test             Duplicate test name                                             61 warn
invalid_cascade            Calling method with non-unit return type via `..`               62 warn
syntax_lint                Syntax lint warning                                             63 warn
unannotated_toplevel_array Unannotated toplevel array                                      64 warn
prefer_readonly_array      Suggest ReadOnlyArray for read-only array literal               65 off
prefer_fixed_array         Suggest FixedArray for mutated array literal                    66 off
unused_async               Useless `async` annotation                                      67 warn
declaration_unimplemented  Declaration is unimplemented                                    68 warn
declaration_implemented    Declaration is already implemented                              69 off
deprecated_for_in_method   using `iterator()` method for `for .. in` loop.                 70 off
core_package_not_imported  Packages in `moonbitlang/core` need to be explicitly imported.  71 warn
unqualified_local_using    unqualified local using                                         72 off
unnecessary_annotation     unnecessary type annotation                                     73 off
missing_doc                Missing documentation for public definition                     74 off
unnecessary_view_op        Unnecessary `[:]` view operator                                 75 off
result_error_return        Using `Result[T, E]` where `E` is an error type.                78 warn
implicit_impl_as_method    `impl` implicitly promoted as method                            79 warn
regex_match_missing_before Missing `before` binding in `regex match`.                      80 warn
regex_match_missing_after  Missing `after` binding in `regex match`.                       81 warn
ambiguous_braces           Ambiguous `{}` braces.                                          82 warn
type_param_method          Calling method of type parameter in a deprecated way.           83 warn
unqualified_record         Struct literal in a `let` binding without a type prefix.        84 off
unlabelled_break_in_labelled_loop Unlabelled `break` directly inside a labelled loop.             85 warn
unlabelled_continue_in_labelled_loop Unlabelled `continue` directly inside a labelled loop.          86 warn
guard_inexhaustive         `guard` condition is not exhaustive and may panic.              87 warn
guard_redundant_bang       Redundant `!` on an exhaustive `guard`.                         88 warn
guard_redundant_else       Redundant `else` on an exhaustive `guard`.                      89 warn
unused_lexcase             `lexmatch`/`lexscan` branch that can never be selected because other branches takes precedence or its pattern matches nothing.  90 warn
unused_errdefer            unused `errdefer` statement                                     91 warn
fragile_catch_all          fragile `catch` handler that can be converted to `defer` or `errdefer`  92 warn
unknown_constr_pat_on_exhaustive_type using `TypeName::..` pattern on a type not marked with `#non_exhaustive`  93 warn
unknown_intrinsic          `#intrinsic` attribute names an unknown intrinsic.              94 warn
nan_pattern                Pattern on a NaN constant, which never matches.                 95 warn
regex_runtime_fallback     Regex match over the compile limits, which runs on the runtime engine.  97 off
cancellable_defer          Fragile cancellable async code inside `defer`/`errdefer`        98 warn
pending_deprecated         Usage of an API marked `#pending_deprecated`, to migrate with `moon fix`.  99 off
mixed_multiline_string     Mixed `$|` and `#|` prefixes in a multiline string.            100 off
unsafe_operation           usage of an API marked `#unsafe`                               101 off
pub_struct_all_private     Public struct with only private fields.                        102 warn
based_int_float_literal    Based integer literal overloaded as Float, Double, or Json.    103 warn
all                        all warnings
state: warn = enabled, error = promoted to error, off = disabled
note: default alert exceptions: alert_unsafe=off
```

## Rule

The module-level `rule` entry declares a reusable pre-build command that is
visible to every `moon.pkg` in the module. A module-level rule does not run by
itself; to use it before building a package, add a package-level `dev_build`
entry in `moon.pkg`. See the "Rule and dev_build" section in
[Package Configuration](/toolchain/moon/package.md#rule-and-dev_build) for the package-level
configuration.

Use `rule(name: "...", command: "...")`, where `name` identifies the rule and
`command` is a shell command string. The command can refer to `$input` and
`$output`, which are supplied by the package-level `dev_build` entry that uses
the rule. A module can declare multiple module-level `rule` entries.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
rule(name: "tool", command: "tool $input -o $output")
```
``````
``````{tab-item} moon.mod.json
This feature is not supported in `moon.mod.json`.
``````
`````````

## Scripts

The `scripts` field is used to define custom scripts associated with the module.

### postadd script

The `postadd` script runs automatically after the module has been added.
When executed, the script's current working directory (cwd) is set to the
directory containing the module configuration file.

`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
options(
  scripts: {
    "postadd": "python3 build.py",
  },
)
```
``````
``````{tab-item} moon.mod.json
```json
{
  "scripts": {
    "postadd": "python3 build.py"
  }
}
```
``````
`````````


### \[Experimental\] Pre-build config script

```{warning}
This feature is extremely experimental, and its API may change at any time.
```

```{important}
Using this feature may execute arbitrary code in your computer.
Please use with caution and only with trusted dependencies.
```

The pre-build config script is added in order to aid native target programming.
To use such a script, add it to your module configuration:


`````````{tab-set}
``````{tab-item} moon.mod
```moonbit
options(
  "--moonbit-unstable-prebuild": "<path/to/build-script>",
)
```
``````
``````{tab-item} moon.mod.json
```json
{
  "--moonbit-unstable-prebuild": "<path/to/build-script>"
}
```
``````
`````````

The path is a relative path from the root of the project. The script may either
be a JavaScript script (with extension `.js`, `.cjs`, `.mjs`) executed with
`node`, a Python script (with extension `.py`) executed with `python3` or
`python`, or a MoonBit script (`.mbtx`) compiled to Wasm and executed with
`moonrun`. Its working directory is the module root.

#### Input

Read build information from environment variables, not standard input. The
legacy JSON input on stdin is retained only for compatibility with older scripts.

| Variable | Meaning |
| --- | --- |
| `MOON_MOD` | Path to the module's configuration file (`moon.mod` or `moon.mod.json`). |
| `MOON_BUILD_DIR` | Writable output directory for this module's build script. |
| `MOON_HOST_OS` | Host operating system, such as `linux`, `macos`, or `windows`. |
| `MOON_HOST_ARCH` | Host architecture, such as `x86_64` or `aarch64`. |
| `MOON_BACKEND` | Selected backend, such as `native`, `llvm`, `wasm`, `wasm-gc`, or `js`. |
| `MOON_PROFILE` | Build profile: `debug` or `release`. |
| `MOON_JOBS` | Number of parallel jobs available to the build, as a decimal string. |

`MOON_HOST_OS` and `MOON_HOST_ARCH` describe the machine running the script,
not a cross-compilation target. Write generated files under `MOON_BUILD_DIR`
instead of modifying dependency source directories. Use the supplied path
rather than relying on a particular build-directory layout.

For example, a Python build script can expose its output directory as a build
variable without reading stdin:

```python
import json
import os

print(json.dumps({"vars": {"OUT_DIR": os.environ["MOON_BUILD_DIR"]}}))
```

#### Output

The script is expected to print a JSON string in its standard output stream
(stdout) with the structure of `BuildScriptOutput`. Reserve stdout for this JSON
object and write diagnostic messages to stderr. Exit with a nonzero status if
the script fails.

```{note}
Unlike `dev_build`, pre-build configuration scripts can also run for dependencies.
Only build dependencies whose scripts you trust.
```

The output has the following fields:

```ts
interface BuildScriptOutput {
  /** Build variables */
  vars?: Record<string, string>
  /** Configurations to linking */
  link_configs?: LinkConfig[]
}

interface LinkConfig {
  /** The name of the package to configure */
  package: string

  /** Link flags that needs to be propagated to dependents
   *
   * Reference: `cargo::rustc-link-arg=FLAG` */
  link_flags?: string

  /** Libraries that need linking, propagated to dependents
   *
   * Reference: `cargo::rustc-link-lib=LIB` */
  link_libs?: string[]

  /** Paths that needs to be searched during linking, propagated to dependents
   *
   * Reference: `cargo::rustc-link-search=[KIND=]PATH` */
  link_search_paths?: string[]
}
```

#### Build variables

You may use the variables emitted in the `vars` fields in the native linking
arguments in `moon.pkg` as `${build.<var_name>}`.

For example, if your build script outputs:

```json
{ "vars": { "CC": "gcc" } }
```

and your `moon.pkg` is structured like:

```{literalinclude} /snippets/toolchain/moon/build-vars/moon.pkg
:language: text
:caption: moon.pkg
```

It will be transformed into

```json
{
  "link": {
    "native": {
      "cc": "gcc"
    }
  }
}
```
