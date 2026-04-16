# Logical Paradigm (Prolog)
Excercises and study material on declarative programing.

## Contents:
* `clase\`: Ejemplos practicos y notas de cursasda.
* `guia\`: Resolucion de la guia oficial


# (SWI‑Prolog) Quickstart (Manual)

This repository contains small SWI‑Prolog (`.pl`) scripts for studying Logic Programming.

## Prerequisites

- SWI‑Prolog installed:
  - Check:
    - `swipl --version`

## Repository layout (example)

- `clase/` – ejemplos y ejercicios vistos en clase
- `guia/` – mis soluciones a la guia de ejercicios
- `tps/` – trabajos practicos

## Running Prolog from the terminal

### 1. Interactive mode (REPL)

Open SWI‑Prolog:

- From the repo root:
  - `swipl`

Then load a file inside the REPL:

```prolog
?- [tps/tp0].      % loads tps/tp0.pl
```

Run a query:

```prolog
?- jugadores(A,B,C,D).
```

Useful REPL commands:

```prolog
?- make.           % reloads modified files
?- listing(jugadores/N). % show predicate source
?- halt.           % exit
```

### 2. Non-interactive (run a query and exit)

This is handy for quick checks or scripts.

Run a goal (`-g`) after loading a file (`-s`), then exit (`-t halt`):

```bash
swipl -q -s tps/tp0.pl -g "jugadores(A,B,C,D), writeln([A,B,C,D])" -t halt
```

Flags used:

- `-q` : quiet (less banner output)
- `-s file.pl` : load file
- `-g "Goal"` : run goal
- `-t halt` : run `halt/0` at the end (exit Prolog)

## How Prolog answers (backtracking)

If your query has multiple solutions, the REPL will show the first one and wait.

- Press `;` to ask for the next solution.
- Press `.` to stop.

Example:

```prolog
?- jugadores(A,B,C,D).
A = ...,
B = ...,
C = ...,
D = ... ;
false.
```

## Example: working with `tps/tp0.pl`

1) Start Prolog:

```bash
swipl
```

2) Load the file:

```prolog
?- [tps/tp0].
```

3) Ask the main query:

```prolog
?- jugadores(A,B,C,D).
```

4) Trace: `trace.`
   Stop trace: `nodebug.`

## Common troubleshooting

- **"Unknown procedure"**: the file was not loaded, or the predicate name/arity is wrong.
  - Re-load with `['path/to/file.pl'].` or `make.`

- **File not found**: ensure you run `swipl` from the repository root, or use an absolute path.

## Notes

- In SWI‑Prolog, file names are typically loaded without the `.pl` extension:
  - `[tps/tp0].` loads `tps/tp0.pl`.
