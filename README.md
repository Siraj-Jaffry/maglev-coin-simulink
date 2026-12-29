# Eddy-Current Coin Levitation (Simulation)

A Simulink model of an aluminium coin levitated above an AC coil,
with a PID controller that sets its height by adjusting current amplitude.

## How it works
- A 20 kHz coil current induces eddy currents that repel the coin
- Lift is computed from coil-to-coin mutual inductance, averaged over one AC cycle
- Open loop, the coin is very lightly damped and oscillates
- PID control damps the motion and tracks a height command

## Results
Step from 6 mm to 8 mm: no overshoot, about 1.1 s settling time.

![Open-loop block diagram](images/open_model.png)
![PID block diagram](images/pid_model.png)
![Open-loop response](images/open_loop.png)
![PID step response](images/pid_response.png)

## How to run
1. Run `params_coin.m` in MATLAB
2. Open `pid_controller.slx` and click Run
3. Open the Scope to compare target and actual height

To see the open-loop behaviour, run `open_loop.slx`.

## Assumptions and limitations
- Vertical motion only (no sideways stability)
- Coil and coin each approximated as a single loop
- Electrical parameters and damping are estimates, not measured
- Simulation only, not validated with FEMM or hardware