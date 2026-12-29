# CBR600RR — Drive-wheel traction analysis

## Run

Requires MATLAB, Simulink and Simscape. Extract the package and select its folder as the MATLAB Current Folder.

```matlab
test_cat06_static
run_cat06
```

`build_cat06` creates `Cat06_TractionBench.slx`. `run_cat06` runs the model and exports the calculated loads and constant-force response to `results/`.

For the algebraic calculations alone:

```matlab
cat06_report
```

## Parameters

Edit `cat06_parameters.m` and rerun the model.

| Parameter | Value |
|---|---:|
| Differential input torque | 840.005833 N m |
| Vehicle mass including driver | 273 kg |
| Rolling resistance coefficient | 0.016 |
| Target velocity | 27.777778 m/s |
| Acceleration interval | 3 s |
| Road inclination | 2 degrees |
| Tyre rolling radius | 0.1778 m |
| Resistance factor | 1.05 |
| Tyre-road friction coefficient | 1.3 |
| Rear normal load / vehicle weight | 1.0 |

## Equations

```text
W       = m g
RR      = W Crr
GR      = W sin(grade)
Fa      = m Vtarget / ta
TTE     = RR + GR + Fa
Treq    = TTE Rw RF / 2
Tavail  = Tdiff / 2
Tgrip   = mu f W Rw / 2
Tused   = min(Treq, Tavail, Tgrip)
Fnet    = 2 Tused / (Rw RF) - RR - GR
m dv/dt = Fnet
```

Here `f` is the rear-axle normal load divided by vehicle weight. Torques are per drive wheel unless identified as differential input torque.

## Results

| Quantity | Value |
|---|---:|
| Vehicle weight | 2678.130 N |
| Rolling resistance | 42.850 N |
| Grade resistance | 93.465 N |
| Acceleration force | 2527.778 N |
| Total tractive effort | 2664.093 N |
| Required wheel torque | 248.680 N m |
| Available wheel torque | 420.003 N m |
| Wheel grip limit | 309.511 N m |

Required torque is within both the available torque and the specified grip limit. Full available torque exceeds the grip limit.

## Model assumptions

- Equal torque distribution between the two rear wheels.
- The specified rear-load ratio of 1.0 assigns all vehicle weight to the driven axle. This is a load assumption, not a measured axle-weight distribution. Actual rear normal load must be established for vehicle-specific grip assessment.
- The grip limit is an ideal usable-torque cap. Wheel angular velocity and tyre slip are not modelled.
- RF is applied as an empirical torque-demand factor and inverted in the force calculation. It is not a calibrated transmission-loss model; torque reference locations must be defined before adding detailed driveline losses.
- The 0.25-second response verifies a constant-force physical network. It does not predict a complete acceleration run.
- The model calculates longitudinal traction loads. It does not resolve suspension-link forces, upright reactions or suspension kinematics.
- Aerodynamics, load transfer, gearbox shifts and engine-speed dependence are outside the model scope.

## Files

| File | Purpose |
|---|---|
| `cat06_parameters.m` | Vehicle inputs |
| `cat06_calculate.m` | Force and torque equations |
| `cat06_report.m` | Results table and torque plot |
| `build_cat06.m` | Simscape model builder |
| `run_cat06.m` | Simulation and results export |
| `test_cat06_static.m` | Numerical verification |
| `+cat06/` | Simscape physical components |
| `reference_values.csv` | Analytical reference values |

## Verification

Analytical values have been independently checked. The MATLAB and Simscape files have not been executed in the delivery environment. The builder compiles the model in the installed MATLAB release, and the run function checks the acceleration residual against a tolerance of 0.0001 m/s².
