"""
Tests for the calculator module.

NOTE FOR THE DEMO:
test_divide_by_zero is written to FAIL on purpose, so you can show
Claude watching a failing test suite and then watch it pass after a fix.
To make all tests pass, fix the assertion in test_divide_by_zero
(it currently expects the wrong behaviour).

Run with:  python -m pytest tests/ -v
"""
import sys
import os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "src"))

import calculator


def test_add():
    assert calculator.add(2, 3) == 5


def test_subtract():
    assert calculator.subtract(10, 4) == 6


def test_multiply():
    assert calculator.multiply(3, 4) == 12


def test_divide():
    assert calculator.divide(10, 2) == 5


def test_divide_by_zero():
    # DELIBERATELY WRONG for the demo:
    # This expects divide(5, 0) to return 0, but the code raises ValueError.
    # Fix: change this to assert that ValueError is raised.
    assert calculator.divide(5, 0) == 0
