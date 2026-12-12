---
layout: project
title: "Ball interception with a 3-link arm"
---

<video src="demo.mp4" autoplay muted loop playsinline></video>
*Run with seed rng(1) | Ball in red; 'glove' in blue*

## Overview

The goal is for a 3-link manipulator to intercept a ball rolling on a flat track; interception means tracking both the ball's position and velocity. It becomes more difficult because the ball acceleration changes unpredictably up to ±2 m/s², and the controller only receives the ball's position one sample at a time with no preview.

This was a solo bonus project for ME 3460 Robot Dynamics and Control; I built the solution entirely myself, such as the model, controller, and gains.

## Results
RMS error over a 30 s run, first second excluded (start-up):

| Random Seed | Position RMS Error (cm) | Speed RMS Error (cm/s) |
|:---:|:---:|:---:|
| 1 | 0.5859 | 4.9944 |
| 2 | 0.6085 | 4.2426 |
| 3 | 0.5879 | 4.6232 |
| 4 | 0.5990 | 5.1884 |
| 5 | 0.6110 | 4.7291 |
| **Avg.** | **0.5985** | **4.7555** |

- **0.6 cm** position error, about 6% of the ball's 10 cm diameter
- **4.8 cm/s** speed error, about 10% of the ball's 50 cm/s top speed

## Approach
I modeled the 3-link arm, including its DC motors and 125:1 gearboxes, in Simscape, and generated the ball's random motion in MATLAB as a prescribed trajectory because it's easier to feed into my inverse kinematics function, and it's easier to control its random seed. At every timestep, inverse kinematics turns the ball's current position (with no preview) into reference joint angles that hold the glove pointing straight down. The IK has two solutions, so I fixed one branch; otherwise the reference could flip mid-run and command a sudden jump, and the other solution could put a link beneath the table. A PI controller on each joint turns the error between reference and actual angles into a motor voltage.

{% appendix Model & Code %}
#### Model
[Simulink model (.slx)](Ball_Interception_Model.slx)

![Block diagram](simulink-blocks-photo.png){: width="700"}

#### Code
Main:
```matlab
% AI Usage: only used to clarify concepts and understand the logic behind
% bugs and direct to resources to resolve bugs. All code and the model were
% made by myself.

rng(1); % control for randomness
dt = 0.001; % time resolution
sim_len = 30.0;
t = 0:dt:sim_len; % seconds

% Initialize Ball's constraints
r = 0.05; % radius, m
boundary_width = [0.5, 1.1]; boundary_center = (boundary_width(1) + boundary_width(2))/2;
random_forces = [-2, 0, 2];
a_ball_max = 2;
v_ball_max = 0.5;
random_force_time_interval = 1; % s
a_ball = zeros(size(t)); % m/s^2
v_ball = zeros(size(t)); v_ball(1) = v_ball_max; % m/s; matlab uses 1-indexing
x_ball = zeros(size(t)); x_ball(1) = boundary_center; % m


% Model constraints
a1 = 0.9; a2 = 0.45; a3 = 0.25; % m
K = 0.061; % Nm/A
R = 1.84; % Ohms
L = 0; % Inductance is negligible
b = 0.001; % Nms/rad
N = 125; % gear ratio
Vmax = 12; % V
% references
q1 = zeros(size(t));
q2 = zeros(size(t));
q3 = zeros(size(t));
approach_angle = pi/2;

%% Ball
for i = 2:1:length(t)
    if abs(v_ball(i-1)) >= v_ball_max
        % ensure acceleration magnitude doesn't go beyond v_ball_max
        % use bang-bang acceleration
        a_ball(i) = a_ball_max * randi([0,1],1) * -sign(v_ball(i-1));
    else
        if mod(i, random_force_time_interval / dt) == 0
            a_ball(i) = random_forces(randi([1,3],1));
        else
            a_ball(i) = a_ball(i-1);
        end
    end

    % Integrate for v and x
    v_ball(i) = v_ball(i-1) + a_ball(i)*dt;
    x_ball(i) = x_ball(i-1) + v_ball(i)*dt;

    % Contact with boundary
    if ((x_ball(i) < boundary_width(1) + r) || (x_ball(i) > boundary_width(2) - r)) && sign(v_ball(i) / (x_ball(i)-boundary_center)) == 1
        v_ball(i) = -0.75 * v_ball(i); % partially inelastic collision
    end
end
y_ball = r; % m off the floor

%% Robot arm
for i = 1:1:length(t)
    y2 = y_ball + r + a3;
    x2 = x_ball(i);

    [q1(i), q2(i), q3(i)] = invk(x2,y2,a1,a2,approach_angle);
end

x_ball_ts = timeseries(x_ball, t);
% reference for joint angles
q1_ts = timeseries(q1, t);
q2_ts = timeseries(q2, t);
q3_ts = timeseries(q3, t);

% starting angle for arm:
[q1_start, q2_start, q3_start] = invk(x_ball(1) - 0.3, y_ball + r + a3, a1, a2, pi/2); % start 0.3 m apart

Kp1 = 600; Ki1 = 50; Kd1 = 0;
Kp2 = 600; Ki2 = 50; Kd2 = 0;
Kp3 = 300; Ki3 = 0; Kd3 = 0;
```

Inverse Kinematics:
```matlab
function [q1_r, q2_r, q3_r] = invk(x2, y2, a1, a2, phi) % x2, y2 as measured in frame 0
    l = sqrt(x2^2 + y2^2);
    a = atan2(y2,x2);
    q2_r = -acos((l^2-a1^2-a2^2)/(2*a1*a2));
    B = acos((a1^2+l^2-a2^2)/(2*a1*l));
    q1_r = a + B;
    q3_r = -phi - q1_r - q2_r;
end
```

Evaluation:
```matlab
function rms = RMS(error_series)
    error_squared = error_series.^2;
    rms = sqrt(mean(error_squared));
end

% Exclude first second because it's volatile
valid_time = out.x_e.Time >= 1;

% x and v error
fprintf("x RMS Error: %.4f cm\n", 100*RMS(out.x_e.Data(valid_time)));
fprintf("v RMS Error: %.4f cm/s\n", 100*RMS(out.v_e.Data(valid_time)));

% joint errors
fprintf("Joint 1 RMS Error: %.4f rad\n", RMS(out.e_q1.Data(valid_time)));
fprintf("Joint 2 RMS Error: %.4f rad\n", RMS(out.e_q2.Data(valid_time)));
fprintf("Joint 3 RMS Error: %.4f rad\n", RMS(out.e_q3.Data(valid_time)));
```
{% endappendix %}
