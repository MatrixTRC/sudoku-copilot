# sudoku-copilot
A browser-based Sudoku game for exploring and testing GitHub Copilot workflows.

Open [index.html](./index.html) in your browser to play one fixed Sudoku puzzle. No installation, server, or internet connection is required.

Enter digits 1 to 9 in the empty squares. The starting numbers are locked. With a square focused, use the arrow keys to move one square at a time, including onto starting numbers. Focus stays put at the board edges.

The timer starts with your first answer or pencil-note change. Use **Hide timer** to hide the display without pausing it, and **Show timer** to see the current elapsed time. Cancelling Reset keeps it running. Confirming Reset returns it to 00:00 and waits for your next move.

Click or focus a numbered square to highlight every occurrence of its number, including starting numbers and player entries. Selecting an empty square clears the highlights; pencil notes do not count as final numbers.

Use the **Notes** button or press **N** while a square is focused to toggle Notes mode. With Notes on, record multiple possible digits in an empty square. Enter the same digit again to remove its note. Notes appear in a small 3×3 grid and remain when you switch modes. Filled squares cannot be edited in notes mode. Toggle Notes off to enter a final number, which clears that square's notes.

**Undo** reverses the most recent entry or note change, including restoring notes cleared by a final number. You can undo repeatedly until there are no changes left.

**Check Solution** ignores notes and reports **Incomplete** if any squares have no final number, or **Incorrect** or **Solved** once the board is full. **Reset** asks for confirmation before clearing your entries, notes, feedback, and undo history. Cancel to keep them.
