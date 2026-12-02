"""
Add the wagon agents to a Flatland environment (.pkl).

`flaspland build` only creates trains. To simulate and animate wagons with `flaspland solve`
(constant wagons_in_env=1 in encodings/extensions/wagons.lp), the wagons must be agents of the
environment, because Flatland only simulates and draws the agents in env.agents.

The wagon agents are added to the .pkl: agent i+N has the same start, heading and target as
agent i (N = number of trains in the input). Nothing else is created (no .lp, no .png) and
nothing is planned here: how the wagons move is decided by wagons.lp when the .pkl is solved.

Usage (run inside the conda environment "flaspland"):
    python envs/add_wagons.py IN.pkl OUT.pkl

Example:
    flaspland build 1 -a 6 -s 42
    python envs/add_wagons.py envs/pkl/env_001--6_2.pkl envs/test/wagon-6.pkl
    flaspland solve envs/test/wagon-6.pkl setting-wagon.lp --time-limit 500 -- -c h=72 -c wagons_in_env=1 -c finish_margin=6
"""
import copy
import pickle
import sys

# how many steps later than its main train a wagon may arrive; keep equal to wagon_dist_max in wagons.lp
# (the wagon follows its main train, so with the same deadline as the train it could never be on time)
WAGON_DELAY = 6
# extra steps added to the latest arrival of the last wagon to get the environment's step limit;
# the simulation must not run out of steps before the last wagon has arrived
STEP_LIMIT_MARGIN = 20

src, out = sys.argv[1], sys.argv[2]

# ---- load the environment with the main trains only ----------------------------------------
env = pickle.load(open(src, "rb"))
n = len(env.agents)  # number of main trains

# ---- add one wagon agent per main train ------------------------------------------------------
for i in range(n):
    # copy the main train: same start cell and heading (initial_configuration), same targets,
    # same speed and earliest departure
    w = copy.deepcopy(env.agents[i])
    # the wagon is agent i+n
    w.handle = i + n
    # the wagon arrives later than its main train (it follows it), so its deadline is relaxed
    w.latest_arrival += WAGON_DELAY
    # the same deadline is also stored per waypoint (None for the start waypoint, which has no deadline)
    w.waypoints_latest_arrival = [t if t is None else t + WAGON_DELAY for t in w.waypoints_latest_arrival]
    env.agents.append(w)

# ---- update the per-agent bookkeeping of the environment -----------------------------------------
# Flatland fills these when the environment is reset(); the new agents were added afterwards, so
# we have to extend them by hand. Without this, env.step() fails with `KeyError: <wagon id>`.
env.number_of_agents = 2 * n
# done flags: one per agent plus the special key "__all__"
env.dones = {h: False for h in range(2 * n)} | {"__all__": False}
# a wagon starts in the same state as its main train, so it gets a copy of the main train's entries
for i in range(n):
    env.temp_transition_data[i + n] = copy.deepcopy(env.temp_transition_data[i])
    env.obs_dict[i + n] = copy.deepcopy(env.obs_dict[i])
env.active_agents = list(range(2 * n))
# step limit of the simulation: it ends after the last deadline, with some margin
env._max_episode_steps = max(a.latest_arrival for a in env.agents) + STEP_LIMIT_MARGIN

# ---- write the environment ---------------------------------------------------------------------
# the .pkl is what `flaspland solve` loads for the simulation and the animation
pickle.dump(env, open(out, "wb"))
