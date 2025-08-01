@echo off
echo Running Polynomial Reconstructor with test case 1...
copy input_original.json input.json
mvn exec:java
pause 