# Sudoku player guide

Open [index.html](./index.html) in your browser. Fill the 9×9 board so that each row, column, and 3×3 box contains every digit from 1 to 9 exactly once. The starting numbers are locked.

Click or tap a square and type a digit from 1 to 9. With **Notes: Off**, this enters or replaces your answer; use Backspace to clear it. Use the arrow keys to move between squares. Selecting a numbered square highlights matching answers and starting numbers; selecting an empty square clears the highlights.

| Control | What it does |
| --- | --- |
| **Notes: Off / On** | Click the button or press **N** while a square is focused to toggle Notes. With Notes on, mark possible digits in an empty square. Type a digit again to remove that note. Notes survive mode switches, but entering an answer clears that square’s notes. |
| **Undo** | Reverses your last answer or note change, including restoring notes cleared by an answer. Repeat to undo earlier moves. |
| **Check Solution** | Ignores notes. Reports **Incomplete** if any square has no answer, **Incorrect** if the full board has a wrong answer, or **Solved** if all answers are correct. |
| **Hide timer / Show timer** | Hides or shows elapsed time without pausing it. The timer starts with your first answer or note change. |
| **Reset** | Confirm to clear answers, notes, feedback, and undo history and return the timer to 00:00. Your notes mode stays the same. Cancel to keep playing without changes. |

## Save and view completions

Once **Check Solution** reports **Solved**, enter a public nickname of 1–32 characters and press **Save result**. Your solve time is captured at the successful check, so waiting to save does not increase it. Nicknames are trimmed and must not be blank or contain control characters. Use an alias, not personal details.

Saving requires an internet connection. The button is disabled while saving and after success to prevent duplicate clicks. If saving fails, your game stays intact and you can retry. Editing an answer or using Undo requires checking the solution again. Confirmed Reset allows saving a new game; cancelling Reset preserves the current one.

**Recent completions** lists this puzzle's 10 newest public results and each player's solve time. Press **Refresh results** to reload or retry after an error. You can still play the whole game offline; online results are optional.

## Recent gameplay changes

- **Dec 8, 2026** — Toggle Notes mode from any focused square by pressing **N**, without leaving the board. ([PR #10](https://github.com/MatrixTRC/sudoku-copilot/pull/10))
