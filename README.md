# String Calculator TDD

Test-Driven Development (TDD) based implementation of the String Calculator kata.

## Overview

This project implements the String Calculator kata following strict TDD principles. Each feature was developed using the Red-Green-Refactor cycle:
1. **RED**: Write a failing test
2. **GREEN**: Write minimal code to make the test pass
3. **REFACTOR**: Improve the code while keeping tests green
4. **COMMIT**: Commit the changes to show the evolution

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
