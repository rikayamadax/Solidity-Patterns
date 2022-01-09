# Solidity Patterns Notebook

Personal playground for collecting and revisiting small Solidity patterns.

The goal is to have tiny, focused contracts that demonstrate common idioms:

- ownership and access control
- pull payments and withdrawal patterns
- reentrancy-safe external calls
- minimal upgradeability / proxy sketches

Nothing here is meant to be production-ready. This is mainly for learning,
code reading, and trying ideas in isolation.

## Layout

- `contracts/OwnablePattern.sol` – small owner helper used by other snippets
- `contracts/PullPaymentPattern.sol` – pull based payment escrow example
- `contracts/ReentrancyGuardPattern.sol` – lightweight guard for testing patterns

Later on this may grow with a couple of proxy sketches and gas experiments.
