# String Calculator TDD

Test-Driven Development (TDD) based implementation of the String Calculator kata.

## Overview

This project implements the String Calculator kata following strict TDD principles. Each feature was developed using the Red-Green-Refactor cycle:
1. **RED**: Write a failing test
2. **GREEN**: Write minimal code to make the test pass
3. **REFACTOR**: Improve the code while keeping tests green
4. **COMMIT**: Commit the changes to show the evolution

## Screenshots

This section contains screenshots documenting the complete TDD development process, showing RED-GREEN-REFACTOR cycles and test results.

### GitHub Repository View

#### README on GitHub
![GitHub README View](screenshots/github-readme-view.png)
*GitHub repository showing the README file with TDD documentation*

### Initial TDD Steps (RED-GREEN Cycles)

#### Step 1: Empty String Test - Passing
![Step 1: Empty String](screenshots/step1-empty-string-passing.png)
*Initial test for empty string - First test passing (GREEN state)*

#### Step 2: Single Number Input
![Step 2: Single Number](screenshots/step2-single-number.png)
*Test for single number input showing passing state*

#### Step 3: Two Numbers Test - Failing (RED)
![Step 3: Two Numbers - RED State](screenshots/step3-two-numbers-red.png)
*Test failure showing FormatException when trying to parse "1,2" - RED state*

#### Step 3: Two Numbers Test - Passing (GREEN)
![Step 3: Two Numbers - GREEN State](screenshots/step3-two-numbers-green.png)
*After implementation, test passes - GREEN state showing "All tests passed!"*

#### Step 4: Multiple Numbers Test
![Step 4: Multiple Numbers](screenshots/step4-multiple-numbers.png)
*Test for handling unknown amount of numbers - Already working from previous implementation*

### Advanced Features Implementation

#### Step 7: Negative Numbers Test - Failing (RED)
![Step 7: Negative Numbers - RED State](screenshots/step7-negative-numbers-red.png)
*Test failure for negative number exception handling - RED state showing test expects exception*

#### Step 7: Negative Numbers - Test Details
![Step 7: Negative Numbers Test Details](screenshots/step7-negative-numbers-test-details.png)
*Detailed view of negative number test showing expected exception message validation*

#### Step 7: Negative Numbers - Passing (GREEN)
![Step 7: Negative Numbers - GREEN State](screenshots/step7-negative-numbers-green.png)
*All tests passing after implementing negative number exception handling - GREEN state*

### IDE Views and Development Environment

#### Android Studio - Test File View
![Test File in IDE](screenshots/ide-test-file-view.png)
*Android Studio showing the complete test file with all test cases*

#### Android Studio - Initial Tests (First 3 Steps)
![Initial Tests in IDE](screenshots/ide-initial-tests.png)
*IDE view showing the first three test cases: empty string, single number, and two numbers*

#### Android Studio - Test File with Multiple Tests
![Test File Multiple Tests](screenshots/ide-test-file-multiple.png)
*Test file showing progression through multiple test cases including newlines, delimiters, and negative numbers*

#### Android Studio - Code Implementation View
![Code Implementation](screenshots/ide-code-implementation.png)
*StringCalculator implementation showing the add method handling various delimiter scenarios*

#### Android Studio - Project Structure
![Project Structure](screenshots/ide-project-structure.png)
*Android Studio project explorer showing lib and test directories with key files*

### Terminal Outputs - Test Results

#### Terminal - All Tests Passing (Early Stage)
![Terminal - Early Tests Passing](screenshots/terminal-early-tests-passing.png)
*Terminal output showing initial tests passing: "00:00 +3: All tests passed!"*

#### Terminal - Test Failure (RED State)
![Terminal - Test Failure RED](screenshots/terminal-test-failure-red.png)
*Terminal showing test failure with FormatException - RED state in TDD cycle*

#### Terminal - All Tests Passing (Final)
![Terminal - All Tests Passing Final](screenshots/terminal-all-tests-passing-final.png)
*Final terminal output showing all 12 tests passing - Complete GREEN state*

#### Terminal - Git Commit History
![Terminal - Git Commits](screenshots/terminal-git-commits.png)
*Terminal showing git commit history with TDD step-by-step commits*

### Complete Test Suite

#### Test File - Complete Implementation
![Complete Test Suite](screenshots/test-file-complete.png)
*Complete test file showing all 12 test cases covering all requirements of the String Calculator Kata*

## Features Implemented

1. ✅ Empty string returns 0
2. ✅ Single number returns that number
3. ✅ Two numbers separated by comma returns their sum
4. ✅ Handle unknown amount of numbers
5. ✅ Handle newlines between numbers (e.g., "1\n2,3" = 6)
6. ✅ Support different delimiters (e.g., "//;\n1;2" = 3)
7. ✅ Throw exception for negative numbers with all negatives in message
8. ✅ Ignore numbers bigger than 1000
9. ✅ Support delimiters of any length (e.g., "//[***]\n1***2***3" = 6)
10. ✅ Support multiple delimiters (e.g., "//[*][%]\n1*2%3" = 6)
11. ✅ Support multiple delimiters with length > 1 char (e.g., "//[**][%%]\n1**2%%3" = 6)

## Running Tests

```bash
flutter test
```

## TDD Process

This implementation follows strict TDD practices with commits for each step:
- Each failing test (RED) is committed separately
- Each implementation (GREEN) is committed separately
- Refactoring improvements are committed separately

Check the git history to see the evolution of the code through the TDD cycle.

## Implementation Details

The `StringCalculator` class provides a single method:
- `int add(String numbers)` - Parses and sums numbers from a string based on various delimiter rules

The implementation handles:
- Default delimiters: comma (`,`) and newline (`\n`)
- Custom single-character delimiters: `//;\n1;2`
- Custom multi-character delimiters: `//[***]\n1***2***3`
- Multiple custom delimiters: `//[*][%]\n1*2%3`
- Negative number validation with detailed error messages
- Numbers > 1000 are ignored in the sum
