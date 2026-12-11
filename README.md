# Planar Mechanism Dynamics

A Delphi desktop application for the synthesis, kinematic analysis and kinetostatic analysis of planar mechanisms.

The program models a mechanism as a crank, links, kinematic pairs and Assur groups. It evaluates a full revolution at one-degree resolution and visualizes motion, forces, reactions and drive torque.

![Planar mechanism calculation scheme](docs/images/mechanism-schematic.jpg)

## What it computes

- geometric synthesis from mechanism dimensions and constraints;
- joint and centre-of-mass positions over 360 crank-angle samples;
- linear and angular velocities and accelerations;
- inertia forces and moments from mass and moment-of-inertia data;
- reactions in kinematic pairs;
- balancing force and drive torque;
- animated mechanism schemes and engineering graphs.

## Where the engineering logic lives

| File | Responsibility |
| --- | --- |
| `ObjectEdit.pas` | mechanism parameters, synthesis inputs and force setup |
| `Crank.pas` | crank motion, angular speed, acceleration and drive torque |
| `Asur1.pas`, `Asur1_2.pas`, `Asur2.pas`, `Asur3.pas` | Assur-group kinematics and kinetostatics |
| `Link.pas`, `kinematicPair.pas` | link and joint state across the motion cycle |
| `KinematicObjects.pas`, `Mehanism.pas` | shared geometry and mechanism abstractions |
| `Main.pas` | desktop UI, animation and graph orchestration |

## Technology

- Object Pascal / Delphi VCL
- Win32 desktop application
- GDI+ and OpenGL-based visualization
- fixed-size numerical state for a 360-degree motion cycle

## Building

Open `SynthesisApp.dproj` in Embarcadero Delphi/RAD Studio and build the Win32 target. This is preserved engineering-project source from its original Windows toolchain; a current Delphi release may require minor project or component adjustments.

The repository intentionally excludes executables, compiler output, IDE history and local settings.

## Project status

This is a historical portfolio project, published to demonstrate the geometry, mechanics and numerical implementation. It is not presented as a maintained production package and currently has no automated regression suite.

The application code and engineering model were written by Vitalii Vlakh. Several compatibility and graphics units are third-party code; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). No project-wide open-source licence is granted.
