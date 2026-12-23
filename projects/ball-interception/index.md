---
layout: project
title: "Ball interception with a 3-link arm"
image: /projects/ball-interception/thumbnail.png   # the picture when this page is shared
---

<video src="demo.mp4" autoplay muted loop playsinline></video>
*Run with seed rng(1) | Ball in red; 'glove' in blue*

## Overview

The goal is for a 3-link manipulator to intercept a ball rolling on a flat track; interception means tracking both the ball's position and velocity. It becomes more difficult because the ball acceleration changes unpredictably up to ±2 m/s², and the controller only receives the ball's position one sample at a time with no preview.

This was a solo bonus project for [ME 3460](/coursework.html#me3460). I built the Simscape model (including the DC motors, gearboxes, and PI controllers), tuned the three PI controllers, and wrote all the MATLAB code except the multi-seed evaluation script. I used AI to write that script, to locate and understand bugs, and to help better understand results.

## Results
RMS (root mean squared) error over a 30 s run (first second excluded):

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

#### Position Error over Time:

![Position error](Position_error.png){: width="700"}

The figure above shows the horizontal position error (end effector minus ball) over time across 5 random seeds. After an initial big gap - because the arm starts 0.3 m away from the ball - the error stays below 2 cm from t = 7.5 s onward, which is 20% of the ball's diameter.

#### Velocity Error over Time:

![Velocity error](Velocity_error.png){: width="700"}

The velocity error is generally low (RMS 4.8 cm/s), but it has occasional spikes. The largest ones coincide with wall collisions, where the ball's velocity reverses instantly; smaller ones occur when the random acceleration switches.

## Approach
I modeled the 3-link arm, including its DC motors and 125:1 gearboxes, in Simscape, and generated the ball's random motion in MATLAB. At every timestep, inverse kinematics turns the ball's current position (with no preview) into reference joint angles for the glove. However, the IK has two solutions, but I only chose one of them - the one where the links should always stay above the table. A PI controller is used at each joint to turn the error between reference and actual joint angles into a motor voltage.

{% appendix Model & Code %}
#### Model
[Simulink model (.slx)](Ball_Interception_Model.slx)

![Block diagram](simulink-blocks-photo.png){: width="700"}

#### Code
Main:
```matlab
% AI Usage: used AI for help debugging and understanding the logic behind bugs, as well as writing the multi-seed evaluation and plotting script,
% while the model, the ball dynamics, the rest of the matlab code, and the PI controller are mine.

if ~exist('seed', 'var'), seed = 1; end
rng(seed); % control for randomness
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
% initialize
nSeeds = 5;
t_list = cell(nSeeds, 1);
x_e_list = cell(nSeeds, 1);
v_e_list = cell(nSeeds, 1);
v_list = cell(nSeeds, 1);
a_list = cell(nSeeds, 1);
RMS_x_e = zeros(nSeeds, 1);
RMS_v_e = zeros(nSeeds, 1);

function rms = RMS(error_series)
    error_squared = error_series.^2;
    rms = sqrt(mean(error_squared));
end

for k = 1:nSeeds
    seed = k;
    run("Ball_Interception_Code.m");
    out = sim("Ball_Interception_Model.slx");
    t = out.x_e.Time;
    valid = t >= 1; % Exclude first second because it's volatile

    t_list{k} = t;
    x_e_list{k} = out.x_e.Data;
    v_e_list{k} = out.v_e.Data;
    v_list{k} = out.v_list_ts.Data;
    a_list{k} = out.a_list_ts.Data;

    RMS_x_e(k) = RMS(out.x_e.Data(valid));
    RMS_v_e(k) = RMS(out.v_e.Data(valid));
end

figure_names = ["Position error (m)", "Velocity error (m/s)", "Ball velocity (m/s)", "Ball acceleration (m/s^2)"]; % same as the y-axis names
data = {x_e_list, v_e_list, v_list, a_list};

for fn = 1:numel(figure_names)
    figure; hold on
    for k = 1:nSeeds
        plot(t_list{k}, data{fn}{k}, 'LineWidth', 1);
    end
    hold off
    xlabel('Time (s)', 'FontSize', 14)
    ylabel(figure_names(fn), 'FontSize', 14)
    legend("Seed " + (1:nSeeds), 'FontSize', 14)

    fname = strrep(strtrim(extractBefore(figure_names(fn), " (")), " ", "_");
    exportgraphics(gcf, fname + ".png", 'Resolution', 300);
end
```
{% endappendix %}
