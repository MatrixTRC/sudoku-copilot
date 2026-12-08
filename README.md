# sudoku-copilot
A browser-based Sudoku game for exploring and testing GitHub Copilot workflows.

Open [index.html](./index.html) in your browser to play one fixed Sudoku puzzle. No installation or server is required. Gameplay works offline; saving and loading completion results require an internet connection.

Enter digits 1 to 9 in the empty squares. The starting numbers are locked. With a square focused, use the arrow keys to move one square at a time, including onto starting numbers. Focus stays put at the board edges.

The timer starts with your first answer or pencil-note change. Use **Hide timer** to hide the display without pausing it, and **Show timer** to see the current elapsed time. Cancelling Reset keeps it running. Confirming Reset returns it to 00:00 and waits for your next move.

Click or focus a numbered square to highlight every occurrence of its number, including starting numbers and player entries. Selecting an empty square clears the highlights; pencil notes do not count as final numbers.

Use the **Notes** button or press **N** while a square is focused to toggle Notes mode. With Notes on, record multiple possible digits in an empty square. Enter the same digit again to remove its note. Notes appear in a small 3×3 grid and remain when you switch modes. Filled squares cannot be edited in notes mode. Toggle Notes off to enter a final number, which clears that square's notes.

**Undo** reverses the most recent entry or note change, including restoring notes cleared by a final number. You can undo repeatedly until there are no changes left.

**Check Solution** ignores notes and reports **Incomplete** if any squares have no final number, or **Incorrect** or **Solved** once the board is full. **Reset** asks for confirmation before clearing your entries, notes, feedback, and undo history. Cancel to keep them.

## Completion results

After **Check Solution** reports **Solved**, enter a public nickname of 1–32 characters and choose **Save result**. Surrounding whitespace is trimmed; blank names and control characters are rejected. The saved elapsed time is captured when Solved is reported, not while entering your nickname or waiting for the network. Changing an answer or using Undo requires checking the solution again before saving.

Saving disables duplicate submissions while pending and after success. Confirmed Reset starts a new game that can save another result; cancelling Reset preserves the current game. Failed saves can be retried without changing gameplay. Nickname entry and network requests do not start or pause the timer.

**Recent completions** shows the 10 newest results for this puzzle, with nicknames and times displayed as minutes:seconds. Use **Refresh results** to retry loading. Loading, empty, and error states are shown separately from solution feedback, and network failures never prevent offline play.

The page uses Supabase's REST API with a browser-safe publishable key, without an SDK or external scripts. The puzzle ID is the fixed starting grid's 81 digits, including zeros for empty cells. The SQL migration in `supabase/migrations/` stores positive integer milliseconds and database-generated UUIDs/timestamps. Row-level security allows visitors to read and submit results but not update, delete, or supply IDs/timestamps. Results are public and self-reported, not an anti-cheat leaderboard; use an alias rather than personal details.
