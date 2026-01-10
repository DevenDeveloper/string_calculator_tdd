# String Calculator TDD

Test-Driven Development (TDD) based implementation of the String Calculator kata.

## Overview

This project implements the String Calculator kata following strict TDD principles. Each feature was developed using the Red-Green-Refactor cycle:
1. **RED**: Write a failing test
2. **GREEN**: Write minimal code to make the test pass
3. **REFACTOR**: Improve the code while keeping tests green
4. **COMMIT**: Commit the changes to show the evolution

## Screenshots

> **Note:** Place your screenshot images in the `screenshots/` directory with the filenames referenced below. The screenshots should capture the TDD process showing RED-GREEN-REFACTOR cycles and test results.

### TDD Development Process

#### Step 1: Initial Setup - Empty String Returns 0
![Step 1: Empty String Test](screenshots/step1-empty-string.png)
*Initial test for empty string returning 0 - First failing test (RED) then implementation (GREEN)*

#### Step 2: Single Number Input
![Step 2: Single Number Test](screenshots/step2-single-number.png)
*Test for single number input - Shows the RED-GREEN cycle*

#### Step 3: Two Numbers Separated by Comma
![Step 3: Two Numbers Test](screenshots/step3-two-numbers.png)
*Test failure showing FormatException, then successful implementation*

#### Step 4: Unknown Amount of Numbers
![Step 4: Multiple Numbers Test](screenshots/step4-multiple-numbers.png)
*Test for handling unknown amount of numbers - Already working from previous implementation*

#### Step 5: Newlines Between Numbers
![Step 5: Newlines Handling](screenshots/step5-newlines.png)
*Implementation of newline delimiter support*

#### Step 6: Custom Delimiters
![Step 6: Custom Delimiters](screenshots/step6-custom-delimiters.png)
*Support for custom delimiters like `//;\n1;2`*

#### Step 7: Negative Number Exception Handling
![Step 7: Negative Numbers](screenshots/step7-negative-numbers.png)
*Test showing exception handling for negative numbers with detailed error messages*

#### Step 8: Ignore Numbers > 1000
![Step 8: Numbers > 1000](screenshots/step8-ignore-large-numbers.png)
*Implementation to ignore numbers bigger than 1000*

#### Step 9: Delimiters of Any Length
![Step 9: Long Delimiters](screenshots/step9-long-delimiters.png)
*Support for delimiters of any length like `//[***]\n1***2***3`*

#### Step 10: Multiple Delimiters
![Step 10: Multiple Delimiters](screenshots/step10-multiple-delimiters.png)
*Support for multiple delimiters like `//[*][%]\n1*2%3`*

#### Step 11: Multiple Long Delimiters
![Step 11: Multiple Long Delimiters](screenshots/step11-multiple-long-delimiters.png)
*Final implementation supporting multiple delimiters with length > 1 char*

### Test Results

#### All Tests Passing
![All Tests Passing](screenshots/all-tests-passing.png)
*Final test run showing all 12 tests passing*

#### Git Commit History
![Git History](screenshots/git-commit-history.png)
*Git commit history showing the TDD evolution with RED-GREEN-REFACTOR cycles*

### IDE Views

#### Project Structure
![Project Structure](screenshots/project-structure.png)
*Android Studio project structure showing test and implementation files*

#### Code Implementation
![String Calculator Implementation](screenshots/string-calculator-implementation.png)
*Final implementation of the StringCalculator class*

#### Test File
![Test File](screenshots/test-file.png)
*Complete test suite showing all test cases*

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
