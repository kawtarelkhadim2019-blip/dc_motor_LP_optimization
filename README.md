#  DC Motor Copper Loss Minimization using Linear Programming

## 📌 Overview

This project presents an optimization-based approach to minimize **copper losses** in a dual-winding DC motor while satisfying a required torque demand.

The key challenge is that electrical losses follow a **nonlinear quadratic relationship** (( I^2R )), which cannot be directly solved using linear programming methods such as the Simplex algorithm.

To overcome this, the project applies **piecewise linear approximation**, transforming the nonlinear problem into a **Linear Programming (LP)** model that can be efficiently solved in MATLAB.

---

## 🎯 Objectives

* Minimize total copper loss in a DC motor
* Satisfy required torque output
* Respect current and power supply constraints
* Convert a nonlinear problem into a linear one for efficient optimization

---

## ⚙️ System Model

### 🔹 Torque Model (Linear)

[
T = k_1 I_1 + k_2 I_2
]

### 🔹 Power Loss Model (Nonlinear)

[
P_{loss} = R_1 I_1^2 + R_2 I_2^2
]

---

## 🚧 Key Challenge

The quadratic term ( I^2 ) makes the problem **nonlinear**, preventing direct use of the Simplex method.

---

## 💡 Solution Approach

### ✅ Piecewise Linearization

The nonlinear function ( I^2 ) is approximated using two linear segments:

* Segment 1: ( 0 \leq I \leq 5 ) → slope = 5
* Segment 2: ( 5 < I \leq 15 ) → slope = 20

This transforms the objective into a linear form:

[
Z = R_1(5x_1 + 20x_2) + R_2(5x_3 + 20x_4)
]

---

## 📊 Optimization Problem

### Decision Variables

* ( x_1, x_2 ): current segments for winding 1
* ( x_3, x_4 ): current segments for winding 2

### Objective

Minimize linearized copper loss

### Constraints

* Torque requirement
* Total current limit
* Segment bounds

---

## 🧠 Key Insight

Instead of solving the nonlinear problem directly, we:

1. Approximate the nonlinear cost function
2. Solve a linear optimization problem
3. Validate results using the true nonlinear equation

This preserves the **convex nature** of the problem while enabling efficient computation.

---

## 🖥️ Implementation

* Language: MATLAB
* Solver: `linprog` (Dual Simplex)

---

## 📈 Results

The model outputs:

* Optimal current distribution ( I_1, I_2 )
* Minimum (approximated) copper loss
* True nonlinear loss (for validation)
* Approximation error

---

## 📊 Visualization

The project includes:

### 1. Piecewise vs True Loss Curve

* Shows how the linear approximation compares to ( I^2 )

### 2. Optimal Operating Points

* Displays where the solution lies on the loss curve

---

## 🔍 Example Output

* Optimal currents are distributed to favor **low-loss regions**
* High current segments are used only when required
* Approximation slightly **overestimates loss** (conservative design)

---

## ⚠️ Notes on Parameters

The parameter values are chosen to illustrate optimization behavior and may not correspond to a specific commercial motor. The model focuses on demonstrating:

* Optimization methodology
* Linearization techniques
* Engineering trade-offs

---

## 🚀 Key Takeaways

* Nonlinear engineering problems can often be solved using linear methods through approximation
* Piecewise linearization is a powerful and practical tool
* Optimization results align with physical intuition (avoid high current when possible)

---

## ⭐ If you found this useful

Feel free to star the repo or use it as a reference for optimization and control projects!