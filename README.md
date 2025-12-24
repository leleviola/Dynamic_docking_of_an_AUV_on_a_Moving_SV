# Dynamic_docking_of_an_AUV_on_a_Moving_SV


Given the increasing importance of Autonomous Underwater Vehicles (AUVs) in oceanographic research and marine operations, there is a need to extend their operational autonomy. To achieve this, robots must be able to autonomously reach a recharging station and recharge their battery. The most common docking strategy involves fixed stations on the seabed, but this approach is often environmentally invasive. Consequently, docking into a moving Surface Vehicle (SV) has emerged as a better solution.
This thesis presents a comprehensive guidance and control framework for the underwater docking of an AUV into a moving SV equipped with an active Docking Station (DS). The proposed solution addresses the entire docking process, analyzing both long-range acoustic homing and the terminal phase.

A key element of the implemented strategy is the use of cooperation during tracking: by exploiting the capability of the two vehicles to acoustically perceive each other and regulate their speeds, this approach significantly reduces the docking time. When the vehicles are in close proximity, the system switches to optical communication and positioning: a fully actuated DS is deployed from the surface vehicle to actively align with and capture the AUV, which matches the vessel's motion. The AUV is then retrieved inside the surface vehicle for recharging, completing the procedure entirely without the use of cameras.
The system relies on a sensor fusion algorithm, employing a Kalman Filter to integrate data from USBL, DVL, and optical modems. This allows for precise relative positioning and target velocity estimation.

The proposed algorithms were validated through a custom-developed Simulink simulation environment. Monte Carlo performance tests demonstrate a 100 $\%$ success rate across 50 runs under varying initial conditions and environmental disturbances, confirming the robustness of the docking algorithm and the stability of the estimation filters.
![DSC_0249_p](https://github.com/user-attachments/assets/6cb89652-7390-46eb-9c7e-0da54603f43e)

