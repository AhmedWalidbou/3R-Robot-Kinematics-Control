# 🦾 3R Robot Control

**Making a real three-joint robot arm follow lines, stars and circles, with MATLAB and Dynamixel AX-12 motors.**

![MATLAB](https://img.shields.io/badge/MATLAB-0076A8)
![Hardware](https://img.shields.io/badge/Dynamixel-AX--12-444444)

<p align="center">
  <img src="pic%20result/3.3.star.b.jpg" width="48%" alt="Model of the arm while it draws a star">
  <img src="pic%20result/3.3.star.c.jpg" width="48%" alt="Star drawn by the tip of the arm">
</p>

*Left: the model follows the real arm live. Right: the path of the arm's tip, rebuilt from the motor positions.*

Academic project, Bachelor's in Electronics and Automation (EEA), Sorbonne Université (2024-2025).

## How it works

```mermaid
flowchart LR
    T[Target shape] --> I[Interpolation<br/>x, y, angle]
    I --> IK[Inverse kinematics<br/>two solutions]
    IK --> B[Keep the solution<br/>closest to the last one]
    B --> C[Angles to motor steps<br/>and safety limits]
    C --> R[Real robot]
    R -- measured positions --> FK[Forward kinematics] --> P[Live plot]
```

- **Smooth movement.** Each target can be reached in two ways, elbow up or down. The code keeps the one closest to the previous position, so the arm never flips halfway.
- **Safe commands.** Motor positions are limited to 50-950 steps in the trajectories. The mechanical stops were measured at 17 and 1020.
- **Live check.** Motor positions are read during the movement and fed to the model, which draws the real path.

## Results

| Test | Outcome |
|---|---|
| Forward kinematics | For joints at 60°, 90° and -60°, the model gives x = -2.49 cm, y = 18.19 cm. The real arm lands very close |
| Straight line | Followed from (0, 20) to (-5, 10) cm |
| Five-pointed star | Five segments, 100 points each, closed shape |
| Circle | Drawn as an additional test |

The comparison is visual, on plots. The position error was not measured. All curves and the motor study are in the [report](Report.pdf) (in French).

## Run it

You need MATLAB. For the real robot, you also need Windows, three AX-12 motors and a USB2Dynamixel or U2D2 adapter.

```matlab
cd src
TP1                % kinematic model, no robot needed
```

With the robot connected, set `PORT` and `ID` at the top of each section, then run the sections one by one:

| Script | Content |
|---|---|
| `TP1.m` | Model of the arm, rotations, forward and inverse kinematics |
| `TP2.m` | Motor study: position, speed, limits |
| `projet_Robot_P2.m` | Moving the real arm, live plot |
| `projet_Robot_P3.m` | Line, star and circle |

Start at low speed and keep the area around the arm clear.

## What we wrote, what was provided

| Written for the project | Provided by the course |
|---|---|
| Forward kinematics (`mod_geo_dir_etu.m`) | `robot` class, with inverse kinematics (`robot.p`) |
| Path generation (`interpolate_pos.m`, `circle_pos.m`) | Protected reference functions (`*.p`) |
| Choice of solution (`best_solution.m`) | Dynamixel library |
| Conversions and safety limits (`step2angle.m`, `angle2step.m`, `limit.m`) | [Project brief](Projet.pdf) |

## Known limits

- The circle section uses only 10 points, and its first target mixes the coordinates of three points.
- The code repeats the same blocks for each test. A shared function for "send and follow" would shorten it.
- `projet_Robot_Bonus.m` is empty: the star and circle are in `projet_Robot_P3.m`.

## Authors

Ahmed Walid Bouanzoul, Taha El Amine Haddouche and Rami Nadjib Sahouane.
