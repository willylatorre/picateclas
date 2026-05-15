# Prototype Plan

The first prototype should prove the loop in about five minutes of play.

## Prototype Goal

The player should be able to:

- see code snippets appear in a fake IDE
- type matching letters into greyed out code
- feel a small cadence limit
- earn points for completed snippets
- lose value when mistakes or missed code happen
- see a focus meter move
- unlock one early automation helper
- encounter one interruption enemy
- buy one upgrade after the day ends

## Prototype Scope

Start with a UI-first version. Do not begin with final art.

Use a fake IDE layout with:

- a title bar or file tab
- a code area
- a focus meter
- a terminal or status line
- an upgrade summary area

## Milestone 1: Typing Loop

- spawn a small code snippet every few seconds
- let the player type matching letters into the pending code
- enforce a short cooldown between accepted letters
- reward completed snippets with code points
- penalize missed code with bugs
- raise focus on successful input
- decay focus slowly over time

## Milestone 2: First Automation

Add `Pair Programmer`.

Behavior:

- picks simple snippets or low-value pending letters
- types a letter or two automatically
- sometimes completes a full snippet
- sometimes introduces a small bug

This is the first point where the game becomes a hybrid instead of a typing toy.

## Milestone 3: First Enemy

Add `Meeting Popup`.

Behavior:

- a popup interrupts the player with an urgent-looking task
- dismissing it costs something small
- ignoring it costs focus or momentum
- later upgrades can reduce its impact

This proves that interruptions matter and that the player needs defensive tools.

## Milestone 4: End-of-Day Upgrade Screen

At the end of a short session:

- show a summary of code, bugs, and focus
- let the player buy one upgrade
- restart the day in a stronger state

The first upgrade choice should be obvious and satisfying.

Recommended first-choice candidates:

- Mechanical Keyboard
- Pair Programmer

## Success Criteria

The prototype is good if it feels like:

- a real game loop
- a visible progression system
- a system with tension, not just speed
- something worth extending into a larger vertical slice
