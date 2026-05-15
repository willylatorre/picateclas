# Level Progression

This document turns the early game into a concrete progression ladder.

The goal is to make the first hours feel like a real coding journey:

- Level 1 starts with a tiny snippet
- each level increases snippet size, structure, or pressure
- later levels add automation, interruptions, and cross-file work
- Level 99 becomes absurd by design

## Progression Rules

Each level should introduce at least one new pressure or concept:

- more characters
- more lines
- more syntax variety
- more interruption risk
- more automation
- more simultaneous tasks

The important thing is not just length. It is cognitive load.

## Code Restraint Rules

Typing should not be freeform. The game needs constraints so the player is solving a typing problem, not just entering text.

Suggested restraint model:

- snippets are shown as greyed-out target code
- only the next pending character can be typed
- accepted characters turn white immediately
- some upgrades can allow short burst typing or multi-character fills
- mistakes create bug pressure
- missed time windows can cause part of the snippet to decay or destabilize

Optional extra restraint layers:

- cadence delay between accepted letters
- locked punctuation until the surrounding syntax is ready
- urgent characters that must be typed before a timeout
- low-value characters that can be delegated to automation

## Visual Model

The code area should make progress visible in a way that feels physical.

- pending code: grey
- completed code: white
- urgent code: color accent
- bugged code: red or orange warning state
- auto-filled code: subtle glow or ghost-typed animation

The player should always be able to see what they have done and what remains.

## Level 1 to 10

These are intentionally small and readable.

### Level 1

Target:

- `console.log('hello world')`

Purpose:

- introduce the first snippet
- teach the grey-to-white reveal
- prove the cadence limit

### Level 2

Target:

- `const name = 'world'`
- `console.log(name)`

Purpose:

- introduce variable assignment
- require two lines

### Level 3

Target:

- `function greet() {`
- `  return 'hello world'`
- `}`

Purpose:

- introduce a function block
- teach indentation and line structure

### Level 4

Target:

- `import { useState } from 'react'`

Purpose:

- introduce imports
- make the code feel more real

### Level 5

Target:

- `const items = ['a', 'b', 'c']`
- `items.map(...)`

Purpose:

- introduce a small data structure
- require more careful sequencing

### Level 6

Target:

- a short `if` statement
- a simple return path

Purpose:

- introduce branching
- begin rewarding accurate flow

### Level 7

Target:

- a tiny helper function
- one nested call

Purpose:

- increase line count
- introduce multi-step completion

### Level 8

Target:

- a small component or module
- a few related declarations

Purpose:

- introduce structure beyond single snippets

### Level 9

Target:

- a function plus one dependent helper
- a slightly noisy file

Purpose:

- teach the player to manage multiple code fragments in one level

### Level 10

Target:

- a compact but believable utility file

Purpose:

- serve as the first "real code" milestone
- prepare the player for automation and interruptions

## Midgame Shape

After the first 10 levels, the structure should broaden:

- more lines per task
- more syntax types per file
- more bugs and interruptions
- more opportunities for automation to assist

Possible midgame examples:

- form validation logic
- state management
- data transformation
- async fetch flow
- small component trees

## Late Game Shape

Late levels should feel like real engineering work.

Examples:

- a large feature file
- multiple related modules
- tests alongside implementation
- bugfixes across files
- system-wide refactors

## Endgame Shape

Level 99 should feel excessive on purpose.

Good endgame forms include:

- a thousand-line file
- a multi-file feature branch
- a real open-source-shaped task
- a large refactor with multiple dependencies

The point is not literal realism. The point is that the player feels like they are surviving an absurd engineering session.

## Pair Programmer Behavior

Pair Programmer should feel useful but imperfect.

Baseline behavior:

- observes the current snippet
- types low-value pending letters first
- prefers repetitive or obvious code
- avoids risky syntax unless upgraded

Risk profile:

- may type the wrong pending character
- may cause a small bug
- may over-focus on easy code and ignore urgent code

Strategic value:

- fills dead time during cadence windows
- makes the code area feel alive
- reduces manual work without removing player agency

Visual behavior:

- ghost typing effect
- subtle cursor assistance
- small burst completions on simple snippets

Upgraded Pair Programmer variants could later specialize into:

- safe but slow
- fast but buggy
- syntax-aware
- multi-file helper
- emergency bug-fixer

## Design Summary

The progression should answer three questions at all times:

- what am I typing right now
- what can automation do for me
- what new complexity did this level introduce

If those three answers stay clear, the game will feel like a progression system instead of a sequence of arbitrary typing prompts.
