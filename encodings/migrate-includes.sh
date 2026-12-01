#!/bin/sh
# Rewrite #include paths in your own .lp files after the encodings restructure.
#
# Usage:  sh encodings/migrate-includes.sh my-exp.lp [more.lp ...]
#
# Each file is edited in place and a backup is kept as FILE.bak.
# Only paths containing "encodings/" are rewritten. Includes that are
# relative from inside encodings/ (e.g. "../pathfinding/...") need to be updated by hand.
# Afterwards, the script warns about anything it could not handle automatically.

[ $# -eq 0 ] && { sed -n '2,10p' "$0"; exit 1; }

sed -i.bak -E \
  -e 's#encodings/actions/drive-to-actions\.lp"#encodings/output/drive-to-actions.lp"#' \
  -e 's#encodings/base/baseline\.lp"#encodings/approaches/baselines/baseline.lp"#' \
  -e 's#encodings/base/pathfinding\.lp"#encodings/archive/base/pathfinding.lp"#' \
  -e 's#encodings/extensions/actions\.lp"#encodings/archive/extensions/actions.lp"#' \
  -e 's#encodings/extensions/collisions\.lp"#encodings/archive/extensions/collisions.lp"#' \
  -e 's#encodings/extensions/soc\.lp"#encodings/extensions/optimization/soc.lp"#' \
  -e 's#encodings/extensions/trace-mapping\.lp"#encodings/archive/extensions/trace-mapping.lp"#' \
  -e 's#encodings/mapf/heuristic\.lp"#encodings/extensions/heuristics/mapf.lp"#' \
  -e 's#encodings/mapf/mapf-dl\.lp"#encodings/approaches/baselines/mapf/mapf-dl.lp"#' \
  -e 's#encodings/mapf/mapf\.lp"#encodings/approaches/baselines/mapf/mapf.lp"#' \
  -e 's#encodings/mapf/mapf-subnodes\.lp"#encodings/approaches/baselines/mapf/mapf-subnodes.lp"#' \
  -e 's#encodings/optimization/delay-optimization\.lp"#encodings/extensions/optimization/delay-optimization.lp"#' \
  -e 's#encodings/optimization/sum-of-costs\.lp"#encodings/archive/extensions/sum-of-costs.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-collisions\.lp"#encodings/archive/move2drive/move-collisions.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-collisions-one\.lp"#encodings/archive/move2drive/move-collisions-one.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-collisions-subnodes\.lp"#encodings/archive/move2drive/move-collisions-subnodes.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-collisions-subnodes-one\.lp"#encodings/archive/move2drive/move-collisions-subnodes-one.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-edge-functions-one\.lp"#encodings/archive/move2drive/move-edge-functions-one.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-edge-functions-two\.lp"#encodings/archive/move2drive/move-edge-functions-two.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-hyper-edges\.lp"#encodings/archive/move2drive/move-hyper-edges.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-subnodes-one\.lp"#encodings/archive/move2drive/move-subnodes-one.lp"#' \
  -e 's#encodings/pathfinding/move2drive/move-subnodes-two\.lp"#encodings/archive/move2drive/move-subnodes-two.lp"#' \
  -e 's#encodings/pathfinding/move2path/move-edge-functions\.lp"#encodings/archive/move2path/move-edge-functions.lp"#' \
  -e 's#encodings/pathfinding/move2path/move-edge-functions-rec\.lp"#encodings/archive/move2path/move-edge-functions-rec.lp"#' \
  -e 's#encodings/pathfinding/move2path/move-hyper-edges\.lp"#encodings/archive/move2path/move-hyper-edges.lp"#' \
  -e 's#encodings/pathfinding/move2path/move-hyper-edges-rec\.lp"#encodings/archive/move2path/move-hyper-edges-rec.lp"#' \
  -e 's#encodings/pathfinding/move2path/move-subnodes\.lp"#encodings/archive/move2path/move-subnodes.lp"#' \
  -e 's#encodings/pathfinding/move2path/move-subnodes-rec\.lp"#encodings/archive/move2path/move-subnodes-rec.lp"#' \
  -e 's#encodings/pathfinding/path2drive/dl-constraint-hh\.lp"#encodings/archive/hh/dl-constraint-hh.lp"#' \
  -e 's#encodings/pathfinding/path2drive/dl-constraint\.lp"#encodings/archive/path2drive-dl/dl-constraint.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-collisions-compact-hh\.lp"#encodings/archive/hh/drive-collisions-compact-hh.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-collisions-compact\.lp"#encodings/approaches/timesteps/drive/collisions/compact.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-collisions-hh\.lp"#encodings/archive/hh/drive-collisions-hh.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-collisions\.lp"#encodings/approaches/timesteps/drive/collisions/full.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-collisions-more-compact-hh\.lp"#encodings/archive/hh/drive-collisions-more-compact-hh.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-collisions-more-compact\.lp"#encodings/approaches/timesteps/drive/collisions/more-compact.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive\.lp"#encodings/approaches/timesteps/drive/delay-budget.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-map-hh\.lp"#encodings/archive/hh/drive-map-hh.lp"#' \
  -e 's#encodings/pathfinding/path2drive/drive-map\.lp"#encodings/approaches/timesteps/drive/map.lp"#' \
  -e 's#encodings/pathfinding/path2drive/heuristic\.lp"#encodings/extensions/heuristics/path.lp"#' \
  -e 's#encodings/pathfinding/path2drive/pathfinding-common\.lp"#encodings/approaches/timesteps/path/common.lp"#' \
  -e 's#encodings/pathfinding/path2drive/pathfinding-dl\.lp"#encodings/archive/path2drive-dl/pathfinding-dl.lp"#' \
  -e 's#encodings/pathfinding/path2drive/pathfinding-edge-functions\.lp"#encodings/approaches/timesteps/path/edge-functions.lp"#' \
  -e 's#encodings/pathfinding/path2drive/pathfinding-hypergraph\.lp"#encodings/approaches/timesteps/path/hypergraph.lp"#' \
  -e 's#encodings/pathfinding/path2drive/pathfinding-subnodes\.lp"#encodings/approaches/timesteps/path/subnodes.lp"#' \
  -e 's#encodings/pathfinding/path2drive/rs/acyclic\.lp"#encodings/approaches/timesteps/schedule/acyclic.lp"#' \
  -e 's#encodings/pathfinding/path2drive/rs/resolve\.lp"#encodings/approaches/timesteps/schedule/resolve.lp"#' \
  -e 's#encodings/pathfinding/pathfinding-functions\.lp"#encodings/archive/early-pathfinding/pathfinding-functions.lp"#' \
  -e 's#encodings/pathfinding/pathfinding-hyper-edges\.lp"#encodings/archive/early-pathfinding/pathfinding-hyper-edges.lp"#' \
  -e 's#encodings/pathfinding/pathfinding-subnodes\.lp"#encodings/archive/early-pathfinding/pathfinding-subnodes.lp"#' \
  -e 's#encodings/pathfinding/routing/acyclic\.lp"#encodings/approaches/timestep-free/acyclic.lp"#' \
  -e 's#encodings/pathfinding/routing/boolean\.lp"#encodings/approaches/timestep-free/boolean.lp"#' \
  -e 's#encodings/pathfinding/routing/difcons\.lp"#encodings/approaches/timestep-free/difcons.lp"#' \
  -e 's#encodings/pathfinding/routing/resolve\.lp"#encodings/approaches/timestep-free/resolve.lp"#' \
  -e 's#encodings/pathfinding/routing/routing\.lp"#encodings/approaches/timestep-free/routing.lp"#' \
  -e 's#encodings/pathfinding/show-path\.lp"#encodings/archive/show-path.lp"#' \
  -e 's#encodings/wip/analysis\.lp"#encodings/archive/wip/analysis.lp"#' \
  -e 's#encodings/wip/train-drive-functions-one\.lp"#encodings/archive/wip/train-drive-functions-one.lp"#' \
  -e 's#encodings/wip/train-drive-functions-two\.lp"#encodings/archive/wip/train-drive-functions-two.lp"#' \
  -e 's#encodings/wip/train-time\.lp"#encodings/archive/wip/train-time.lp"#' \
  "$@"

for f in "$@"; do
  # split file: no one-to-one replacement
  grep -n 'pathfinding/path2drive/rs/difcons\.lp"' "$f" | sed "s|^|$f:|; s|\$|  <- replace with approaches/timesteps/schedule/difcons.lp + horizon.lp (horizon.lp is the old line 6)|"
  # any old directory still referenced
  grep -nE '"[^"]*encodings/(pathfinding|base|mapf|wip|optimization|actions)/' "$f" | sed "s|^|$f:|; s|\$|  <- old path not rewritten, please check|"
  # files whose #show statements were removed
  grep -nE 'encodings/(approaches/baselines/(baseline|mapf/mapf|mapf/mapf-subnodes|mapf/mapf-dl)|approaches/timesteps/drive/delay-budget|output/drive-to-actions|extensions/optimization/soc)\.lp"' "$f" \
    | sed "s|^|$f:|; s|\$|  <- this encoding no longer has #show; add the #show you need to your file|"
done
