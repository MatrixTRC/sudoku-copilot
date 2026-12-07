# Repository instructions

## Structure and running
- The game is a single `index.html` containing HTML, inline CSS, and vanilla JavaScript, with one fixed puzzle and its solution.
- Open `index.html` directly in a browser. No installation, build, server, or internet connection is needed.
- Keep changes focused and dependency-free; update README.md when player-facing behavior changes.

## Gameplay to preserve
- Starting numbers stay locked. Editable cells accept one final digit from 1–9 or remain empty.
- Notes mode toggles candidate digits in empty cells; entering a candidate again removes it. Filled cells cannot be edited in notes mode.
- Show multiple candidates in a compact 3×3 grid. Preserve notes across mode switches; entering a final digit clears that cell’s notes.
- Check Solution ignores notes and reports Incomplete, Incorrect, or Solved based on final entries.
- Reset requires confirmation. Accepting clears entries, notes, and feedback; cancelling preserves them. Reset keeps the current notes mode.
- Editing a cell clears solution feedback.
- Preserve responsive cells, keyboard/mobile number entry, accessible cell labels, and the notes toggle’s visible and aria-pressed states.
