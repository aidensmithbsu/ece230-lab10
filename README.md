# Sequential Circuits: Latches

In this lab, you’ve learned about edge sensitive circuits and explored some of the power therein.

## Rubric

|Item|Description|Value|
|-|-|-|
|Summary Answers|Your writings about what you learned in this lab.|25%|
|Question 1|Your answers to the question|25%|
|Question 2|Your answers to the question|25%|
|Question 3|Your answers to the question|25%|

## Names
Aiden Smith, Max Martinez

## Summary
In this lab, we created D, T, and JK flip-flops. Unlike latches, which are level sensitive, flip-flops are edge sensitive. Building on our previous experience with behavioral Verilog, we learned to implement positive (low to high) edge detection to our modules using the `posedge` keyword. We also learned to declare the initial state of a Verilog module. In our case, this meant declaring the initial state of the stored flip-flop value Q to 0.

## Lab Questions

### What is difference between edge and level sensitive circuits?
Level sensitive circuits' output can change at *any time* as long as an "Enable" signal is set to a certain level. Edge sensitive circuits, on the other hand, only update on the *transition* between "Enable" signal levels (typically a clock signal). A transition from low to high is called a positive edge or rising edge, and a transition from high to low is called a negative edge or falling edge.

### Why is it important to declare initial state?
When creating memory circuits such as flip-flops, the FPGA has no way of knowing the initial state of the memory. The initial state must be declared with an `initial begin` block.

### What do edge sensitive circuits let us build?
Edge sensitive circuits allow us to build *clocked circuits*, which computer memory systems are based on. Clocked memory circuits take a clock signal, and only update on the edges of the clock. The clock is a reliable signal that synchronizes the circuits in the system, allowing for complex behavior.