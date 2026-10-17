### Objective
Design a traffic light controller for the intersection of street "A" and street "B".   
### Sensors 
Each street has traffic sensors ($S_a = 1$ for street "A" and $S_b = 1$ for street "B") to detect the presence of approaching or stopped vehicles.   
### Street "A" Operation (Main Street):
- Street "A" maintains a green light until a car approaches on street "B".   
- When street "A" is green, it must remain green for at least 60 seconds.   
- After 60 seconds, the lights change only when a car approaches on street "B".   
### Street "B" Operation & Timing:
- When a car approaches on street "B", the lights change so that street "B" gets a green light.   
- At the end of 50 seconds, the lights change back unless there is a car on street "B" and none on street "A".   
- If a car is present on street "B" and none on street "A", the street "B" cycle is extended for 10 additional seconds.   
- If cars continue to arrive on street "B" and no car appears on street "A", street "B" continues to have a green light
### Controller Outputs
The controller features 6 outputs—$(Ga, Ya, Ra)$ for the green, yellow, and red lights on street "A", and $(Gb, Yb, Rb)$ for the corresponding lights on street "B".  