# Encodings

## Directory preview
Supporting files, used by the approaches but not solving anything on their own:
- 📂 [`aux`](#aux): `aux.lp`, `directions.lp`, `grid-functions.lp`, `tracks.lp`
- 📂 [`translations`](#translations): `subnodes.lp`, `edge-functions.lp`, `hypergraph.lp`
- 📂 [`extensions`](#extensions)
    - 📂 `optimization`: `soc.lp`, `delay-optimization.lp`
    - 📂 `heuristics`: `path.lp`, `mapf.lp`
- 📂 [`output`](#output): `drive-to-actions.lp`
- 📝 [`constant.lp`, `defaults.lp`](#constants)

The approaches, which do the actual solving:
- 📂 `approaches`
    - 📂 `timesteps`: our approach, built from one file per step
        - 📂 [`path`](#path): `common.lp`, `subnodes.lp`, `edge-functions.lp`, `hypergraph.lp`
        - 📂 [`drive`](#drive): `map.lp`, `delay-budget.lp`, 📂 `collisions` (`full.lp`, `compact.lp`, `more-compact.lp`)
        - 📂 [`schedule`](#schedule): `resolve.lp`, `difcons.lp`, `acyclic.lp`, `horizon.lp`
    - 📂 [`timestep-free`](#timestep-free): `routing.lp`, `resolve.lp`, `difcons.lp`, `acyclic.lp`, `boolean.lp`
    - 📂 [`baselines`](#baselines): `baseline.lp`, 📂 `mapf` (`mapf.lp`, `mapf-dl.lp`, `mapf-subnodes.lp`)

- 📁 [`archive`](#archive)

## Conventions
- **One task per file.** A run is put together from one approach plus any supporting files it needs. For `timesteps`, that means one file per step: path, then drive + collisions, or schedule.
- **No `#show` in encodings.** The experiment or `setting` file decides what to display.
- **Constants live in their own files.** `constant.lp` holds the horizon `h` for the `setting` files, and `defaults.lp` holds the default switches. Override either with `-c name=value`.

A typical run, as in `benchmarking/experiments/exp-dc.lp`:

```
#include "encodings/approaches/timesteps/path/subnodes.lp".     % path for each train (includes aux + translation)
#include "encodings/approaches/timesteps/schedule/resolve.lp".  % order trains on shared cells
#include "encodings/approaches/timesteps/schedule/difcons.lp".  % timing via difference constraints
#include "encodings/approaches/timesteps/schedule/horizon.lp".  % every train arrives by h

#show path/3.
```

## Information

<a name="aux"></a>
### ⭐ `aux`
The `aux` files should remain unchanged.
These include the necessary components for constructing the topology of the environments:
- `directions.lp` defines the cardinal directions, as well as the relative rotations and offsets
- `grid-functions.lp` defines adjacency, connectedness, and valid transitions
- `tracks.lp` defines the physical connections between different track types

`aux.lp` can be invoked as an `#include` statement in an encoding as shorthand for referencing all three files:

```
#include "./aux/aux.lp".
```

---

<a name="translations"></a>
### ⭐ `translations`
The `translation` files should remain unchanged.
The encodings here convert a Flatland environment,
represented according to our established fact format,
from a grid into the corresponding graph representation.

---

<a name="path"></a>
### `approaches/timesteps/path`
Finds a path `path(Z,C,T)` for each train, where `T` is the step along the path (at most `h` steps).
There is one file per graph representation. Each includes `aux`, its translation and `common.lp`.

---

<a name="drive"></a>
### `approaches/timesteps/drive`
Turns a path into a drive `drive(Z,C,T)` with explicit times, by adding a start delay and waits:
- `map.lp` maps each time point to a step along the path
- `delay-budget.lp` gives each train a delay budget of `h - path length - start time`

Both only allow times up to `h`, so this layer enforces the horizon by itself.
`collisions/` holds three ways to rule out vertex and swap collisions between drives.
See `README.md` in that folder for how the number of drives per path is counted.

---

<a name="schedule"></a>
### `approaches/timesteps/schedule`
Builds on the time-step paths, but leaves out explicit drive times.
Instead, it orders the trains on each shared cell and checks whether those orderings can be timed consistently:
- `resolve.lp` chooses which train uses a shared cell first
- `difcons.lp` checks the ordering with difference constraints (clingo-dl)
- `acyclic.lp` checks the ordering with the acyclicity propagator (`#edge`)
- `horizon.lp` requires every train to arrive by `h`. This needs difference logic; `#edge` cannot express it.

---

<a name="timestep-free"></a>
### `approaches/timestep-free`
The encodings from the Routing and Scheduling paper, which use no time steps at all.
Combine `routing.lp` + `resolve.lp` with one of `difcons.lp`, `acyclic.lp` or `boolean.lp`.

---

<a name="baselines"></a>
### `approaches/baselines`
Migrated over from the first round of benchmarking.
`baseline.lp` is adopted from the Routing and Scheduling paper and modified to handle the directionality of the trains.
`mapf/` holds MAPF encodings with wrappers that translate the Flatland environment into a MAPF environment.

---

<a name="extensions"></a>
### `extensions`
Optional modules that can be added to an encoding:
- `optimization/` for sum of costs and delay minimization
- `heuristics/` for domain heuristics for the path and MAPF encodings

---

<a name="output"></a>
### `output`
Translates solutions into other formats, e.g. `drive/3` into Flatland `action/3` facts.

---

<a name="archive"></a>
### `archive`
Earlier approaches (`move2drive`, `move2path`, early pathfinding, work in progress) and files that have been replaced.
They are kept for reference and no longer maintained; only their `#include` paths were updated.
`hh/` contains the variants with a separate horizon `hh` used by the unpublished `exp-dl2/4/75` and `exp-dlhh*` experiments.

---

<a name="constants"></a>
### `constant.lp` and `defaults.lp`
- `constant.lp` sets the horizon `h` for the `setting-*.lp` files. Benchmark instances set `h` themselves.
- `defaults.lp` sets the default value of each switch (`allow_repetitions`, `original_end`, `edge`) and is included by the encodings that use them.
