# HI-LO

The number guessing game, both ways round. Guess the C64's secret number (1–100, 1–500 or 1–1000) while a number line shows which numbers are still possible, or think of a number and let the C64 find it by halving the range: never more than seven guesses for 1–100.

![The number line shrinking in VICE](hilo.gif)

| | |
|---|---|
| Category | Games |
| Language | Commodore BASIC V2 |
| Length | 103 lines, 17 blocks (4,298 bytes) |
| Keys | <kbd>1</kbd>–<kbd>3</kbd> on the menus; digits, INST/DEL and RETURN for a guess; <kbd>H</kbd>/<kbd>L</kbd>/<kbd>Y</kbd> when the C64 guesses; <kbd>Q</kbd> quits |
| Special keys | None (the `^` is the up-arrow key) |
| Video | [YouTube](https://youtu.be/MBEP-arhQMo) |
| Article | [HI-LO: Guess the Number, or Let the C64 Guess Yours](https://www.timetravelplay.com/c64/2026/12/hilo.html) |

## Files

- [`HILO.bas`](HILO.bas) – the listing, with a remark on most lines. Type every letter without SHIFT; the remarks after `:rem` can be left out.
- [`HILO.prg`](HILO.prg) – ready to run: drag it onto a VICE window.
- [`hilo.gif`](hilo.gif), [`hilo-demo.mp4`](hilo-demo.mp4) – recorded in VICE.
- [`hilo-menu.png`](hilo-menu.png), [`hilo-range.png`](hilo-range.png), [`hilo-play.png`](hilo-play.png), [`hilo-win.png`](hilo-win.png), [`hilo-c64.png`](hilo-c64.png), [`hilo-lab.png`](hilo-lab.png) – screenshots.

## How it is built

| Lines | Block |
|---|---|
| 100–170 | Setup: colours, control codes, the SID, `RND(-TI)` |
| 200–280 | Menu, with the session's average |
| 300–370 | Range; `INT(LOG(MX)/LOG(2))+1`, the most tries a perfect player needs; the secret number |
| 400–485 | You guess: `LO` and `HI` close in on the secret |
| 500–589 | The C64 guesses: always `INT((LO+HI)/2)`, and it notices when no number fits the answers |
| 600–690 | Title, cursor helper, the number line (one reverse-video PRINT), beeps |
| 700–798 | Found it |
| 870–884 | Read a number with `GET`: digits only, DEL, RETURN |
| 900–920 | Quit |

## Tested

| Case | Result |
|---|---|
| secret 37 in 1–100: 150, 60, 0, 25, 37 | out of range, lower, out of range, higher, found in 3 |
| 60 then 70 | "(you knew that) lower!" |
| C64 guesses 37 in 1–100: L, H, Y | 50, 25, 37: found in 3 |
| C64 guesses 210 in 1–1000 | 500, 250, 125, 187, 218, 202, 210: found in 7 |
| always L | "no number is left" |
