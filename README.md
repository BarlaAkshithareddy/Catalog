# Polynomial Reconstructor

This Java program reads a JSON file containing polynomial roots, decodes values from different bases, and uses Lagrange interpolation to find the constant term of a polynomial.

## Problem Description

Given a JSON file with:
- `n`: total number of points
- `k`: number of points to use for interpolation
- Points specified as `(x, y)` where `y` is given in a specific base

The program:
1. Reads the JSON input
2. Decodes all `y` values from their respective bases to base 10
3. Uses the first `k` points for Lagrange interpolation
4. Computes `P(0)` (the constant term)

## Files

- `PolynomialReconstructor.java` - Main Java program
- `input.json` - First test case (simple example)
- `input2.json` - Second test case (complex example)
- `pom.xml` - Maven configuration

## How to Run

### Option 1: Using Maven (Recommended)

1. Make sure you have Java 11+ and Maven installed
2. Open terminal/command prompt in the project directory
3. Run: `mvn compile exec:java`

### Option 2: Using Batch Scripts (Windows)

- Run `run_test1.bat` for the first test case
- Run `run_test2.bat` for the second test case
- Run `run.bat` for the default test case

### Option 3: Using IDE (IntelliJ IDEA, Eclipse)

1. Import the project as a Maven project
2. Make sure the JSON dependency is resolved
3. Run the `PolynomialReconstructor` class

### Option 4: Manual Compilation

1. Download the JSON library JAR file
2. Compile: `javac -cp "json-20231013.jar" PolynomialReconstructor.java`
3. Run: `java -cp ".;json-20231013.jar" PolynomialReconstructor`

## Test Cases

### Test Case 1 (input.json)
```json
{
    "keys": {"n": 4, "k": 3},
    "1": {"base": "10", "value": "4"},
    "2": {"base": "2", "value": "111"},
    "3": {"base": "10", "value": "12"},
    "6": {"base": "4", "value": "213"}
}
```

### Test Case 2 (input2.json)
Complex case with 10 points, using first 7 for interpolation.

## Algorithm

The program uses Lagrange interpolation to reconstruct a polynomial of degree `k-1` from `k` points:

1. For each point `(x_i, y_i)`, compute the Lagrange basis polynomial
2. Sum all basis polynomials weighted by their corresponding `y_i` values
3. Evaluate the resulting polynomial at `x = 0` to get the constant term

## Output

The program outputs:
- The decoded `(x, y)` pairs
- The `k` points used for interpolation
- The final constant term `c = P(0)`

## Test Results

### Test Case 1
- Input: Simple case with 4 points, using first 3 for interpolation
- Points: (1,4), (2,7), (3,12)
- **Result: c = P(0) = 3**

### Test Case 2
- Input: Complex case with 10 points, using first 7 for interpolation
- Points: Various large numbers in different bases
- **Result: c = P(0) = 79836264049851** 