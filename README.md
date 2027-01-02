# Duet ZMK keymap

A [Duet](https://github.com/zzeneg/duet) layout for English and Italian typing,
coding, and Windows shortcuts. Use **United States-International** on Windows.

[Layers](#thumb-keys-and-layers) · [Typing](#typing) ·
[Editing and coding](#editing-and-coding) · [Mouse and media](#mouse-and-media) ·
[USB and Bluetooth](#usb-and-bluetooth) · [Build and flash](#build-and-flash)

![Duet keymap diagram showing the base and alternate layers](keymap-drawer/duet.svg)

Shading marks layer activators. `▽` uses the underlying binding.
The combo diagrams show which keys to press together.

## Thumb keys and layers

Shortcuts use **Default key positions**, even in QWERTY. Leader sequences
use the letters on the active layout.

| Thumb key | Tap | Hold |
| --- | --- | --- |
| Minus | `-` | **Symbol** for punctuation and accents |
| Space | Space | **Numeric** for digits and arithmetic |
| Enter | Enter | **Navigation** for arrows, paging, editing, and mouse buttons |
| Repeat | Repeat the last key | **System** for host selection, layout switching, and firmware controls |
| Backspace | Backspace | **Function** for F-keys and Dynamic Macros |
| Right Shift | Shift the next key | **Symbol** for punctuation and accents |

Hold **Space + Backspace** for Media. **System + /** selects QWERTY and
**System + L** selects Default.

On Default, hold **C/R** for Ctrl, **N/A** for Shift, **T/E** for Alt,
**S/I** for Win+Alt, or **Z/Y** for Win. Use the opposite hand for shortcuts.

## Typing

### Accents and literal punctuation

| To type | Gesture with US-International |
| --- | --- |
| `è` | Hold **right Shift** for Symbol and tap the **grave** position |
| `é` | Hold **right Shift** for Symbol and tap **left Magic**, directly below grave |
| `à è ì ò ù` | Tap the base **grave** key, then the vowel |
| `á é í ó ú` | Hold Symbol and tap the base **apostrophe** position, then release Symbol and type the vowel |
| Literal apostrophe | Tap the base **apostrophe** key |
| Literal backtick | Hold Symbol and tap the **comma** position |

### Repeat, Caps Word, and Numword

| Gesture | Result |
| --- | --- |
| Tap **Repeat** | Repeat the last key |
| Hold a home-row **Shift**, tap **Repeat** | **Numword** keeps Numeric active through digits, separators, and editing. Enter or Space ends it. |
| Hold **Ctrl**, tap the **right Shift thumb key** | **Caps Word** capitalizes a word. Digits, underscore, hyphen, Backspace, and Delete keep it active. |
| Hold a home-row **Shift**, tap the **right Shift thumb key** | Toggle Caps Lock |
| Hold a home-row **Shift**, tap **Space** | Insert a period and space, then shift the next key |
| Hold a home-row **Shift**, tap **Backspace** | Delete forward |

### Numeric layout

`0` and `1` sit under the right index and middle fingers. The other digits
keep their familiar groups. [Code frequency reference](http://xahlee.info/comp/computer_language_char_distribution.html)

### Magic keys

After typing a key, tap Magic to append a suffix. For example,
`g` → **Magic R** → **Magic L** types `government`. Hold either for Right Alt.
**Ctrl + Magic L/R** types a literal backtick/apostrophe.
[English n-gram reference](http://phrasesinenglish.org/explorec.html)

<details>
<summary>Magic suffix reference (␣ means space)</summary>

| Key | Magic L | Magic R |
|-----|--------|---------|
| a   | tion   | bout    |
| b   | ject   | ilit    |
| c   | ause   | tion    |
| d   | ition  | iffer   |
| e   | ment   | ople    |
| f   | eren   | irst    |
| g   | ener   | overn   |
| h   | ould   | ough    |
| i   | onal   | tion    |
| j   | ecti   | ects    |
| k   | nowl   | nown    |
| l   | ation  | ight    |
| m   | ember  | ents    |
| n   | ment   | ation   |
| o   | ther   | ught    |
| p   | oint   | eople   |
| q   | uest   | uire    |
| r   | ight   | ough    |
| s   | sion   | hould   |
| t   | ions   | here    |
| u   | nder   | tion    |
| v   | ision  | elop    |
| w   | orld   | here    |
| x   | peri   | pect    |
| y   | stem   | oung    |
| z   | zled   | ation   |
| ␣   | and␣   | the␣    |
| .   | ./     | ..      |
| ,   | ␣and␣  | ␣but␣   |
| #   | define | include |

</details>

## Editing and coding

Hold **Enter** for Navigation. The top-left row runs **Undo, Cut, Copy,
Paste, Redo**. **R A E I** are the arrows and **L / ; Y** are Home, Page Down,
Page Up, and End.

### Base-layer combos

Press both keys in a pair together. The same physical pairs work in Default
and QWERTY.

| Left-hand pair | Action | Right-hand pair | Action |
| --- | --- | --- | --- |
| **W + G** | Tab | **X + period** | Escape |
| **F + C** | `(` | **Q + R** | `<` |
| **H + N** | `[` | **O + A** | `@` |
| **D + T** | `{` | **U + E** | `%` |
| **G + B** | Select word | **period + comma** | Select line |
| **C + P** | `#` | **R + L** | `&` |
| **N + M** | Backslash | **A + /** | `!` |
| **T + K** | `*` | **E + ;** | `$` |

Repeat either selection combo within two seconds to extend it. For continuous
extension, hold **Select word** or hold the second press of **Select line**.
**Shift + Select word** selects a line. Another keypress resets the sequence.

With opening delimiters, **Shift** inserts a pair around the cursor and
**Ctrl** inserts a multiline pair. This works with combos and Symbol keys.

### Leader

Hold **Ctrl**, tap **Repeat**, then release Ctrl and type the sequence.
**G S** types `git status`. An unmatched key cancels Leader and passes through.
Let macros finish before typing. Press Enter yourself to run terminal commands.

| Single key | Result |
| --- | --- |
| A / N / Q | ` => ` / ` ?? ` / `?.` |
| I / V / R | Interpolated, verbatim or raw C# string with the cursor inside |
| E / F | È / fenced Markdown block |
| L / U | Last Device / toggle USB and Bluetooth |
| S / P | Screen snip / clipboard history |

<details>
<summary>Two-letter Leader reference</summary>

Type the prefix, then the second key. IDE auto-pairing and indentation can
change where insertion macros leave the cursor.

| Prefix | Second key and result |
| --- | --- |
| C | A `async Task `, B brace block at line end, C `CancellationToken cancellationToken`, E ` ??= ` |
| C | F `.ConfigureAwait(false)`, G `{ get; set; }`, I `{ get; init; }`, L `Console.WriteLine();` with cursor inside |
| C | N ` is not null`, R `return `, T `// TODO: `, X `/// ` |
| D | D `dotnet `, B build, T test, R run, W watch, F format, E ef, P publish, A add package |
| G | G `git `, S status, D diff, C `commit -m ""` with cursor inside, A add, F fetch --prune |
| G | P push, U pull, L log --oneline --graph --decorate, W switch, N switch -c |
| M | B bold, I italic, C inline code, S C# fence, L link, T task, Q quote, H level-two heading |
| T | A À, E É, I Ì, O Ò, U Ù (US-International) |
| T | T …, D —, S –, Q “”, G «», P ’, M ™, C ©, R ® (Windows numeric Alt codes, Num Lock on, Western code page) |
| B | U prefer USB, B prefer Bluetooth, A/S/D/F/G select profiles 0/1/2/3/4 |
| Z | I Build ID, Q QWERTY, D Default |
| X | E Explorer, T Task Manager, L lock, D desktop, R Run, M emoji, P projection |
| W | M move to the monitor on the right (Windows+Shift+Right) |

Leader **W W** toggles centered floating (Win+Alt+S), **W F** toggles
fullscreen (Win+Alt+C), **W R** reloads GlazeWM (Win+Alt+G), and **W P**
pauses or resumes it (Win+Alt+P).

For **W T** (tile), **W C** (center in floating mode), **W H** (horizontal)
and **W V** (vertical), add these entries to the existing `keybindings` list
in `%USERPROFILE%\.glzr\glazewm\config.yaml` and reload with **W R**.

```yaml
  - bindings: ['lwin+lalt+f15'] # W T
    commands: ['set-tiling']
  - bindings: ['lwin+lalt+f16'] # W C
    commands: ['set-floating --centered']
  - bindings: ['lwin+lalt+f17'] # W H
    commands: ['set-tiling-direction horizontal']
  - bindings: ['lwin+lalt+f18'] # W V
    commands: ['set-tiling-direction vertical']
```

</details>

### Dynamic Macros

On Function, tap **L** to start or stop recording and **comma** to play back.
Recording sends keystrokes to the host. A new recording replaces the old one.
Rebooting clears it.

## Game layer

**System + X** enters Game. Tap **right Shift** to exit. Game uses plain
QWERTY with dedicated left Ctrl and Shift. Left thumbs are **Space**, **Game
Numbers**, and **Tab**. Find Left Alt at the far-right home row and Escape at
the far-right bottom row.

Hold **Game Numbers** for **Q E R F V → 1–5** and **Y U I O P → 6–0**.
WASD stays active. Tap **Repeat** to open chat in your typing layout or send
it and return to Game. Tap **right Shift** while chatting to cancel. The game
must use Enter to open and send chat. Base combos are inactive in Game and Chat.

## Mouse and media

On Media, **S T N C** move the pointer and **Q O U** click left, right, and
middle. The encoder controls volume. Hold **Shift** or use Navigation for paging.

Toggle **Turbo left-click** with **Navigation + Magic L** or **Media + X**.
It continues at five clicks per second across layers. When Turbo is off, hold
its key for over 200 ms to repeat until release.

## USB and Bluetooth

Hold **Repeat** for System and then tap one of these positions.

| Default position | Action |
| --- | --- |
| **K** / **M** | Prefer USB / Bluetooth |
| **P** | Toggle between USB and Bluetooth |
| **C**, **N**, **T**, **S**, **grave** | Select Bluetooth profiles 0 through 4, respectively |
| **left Magic** | Clear the selected Bluetooth pairing |
| **B** | **Last Device** returns to the previous USB output or Bluetooth profile |
| **R** / **A** | Turn external power on / off |
| **L** / **/** | Switch to Default / QWERTY |
| **W** | Type the firmware build ID |
| **V** | Enter the bootloader |

After reboot, switch outputs or profiles once to give Last Device a previous
connection to return to.

## Build and flash

### Download from GitHub

From a successful run, download **duet-firmware** under **Artifacts** and
extract `duet-zmk.uf2` for nice!nano v2. [Build Duet firmware](https://github.com/mattmasc/zmk-config/actions/workflows/build.yml?query=branch%3Adevelopment+is%3Asuccess)

### Build locally

Run from the repo root. Both methods write `build/artifacts/duet-zmk.uf2`
and use the [ZMK development branch](https://github.com/mattmasc/zmk/tree/development).

#### Docker

```bash
docker run --rm \
  --user "$(id -u):$(id -g)" \
  --volume "$PWD:/work" \
  --workdir /work \
  zmkfirmware/zmk-build-arm:stable \
  bash -c 'source init_zmk.sh && build_duet'
```

#### Local toolchain

Requires West and the Zephyr 4.1 ARM toolchain.

```bash
source init_zmk.sh && build_duet
```

### Flash and verify

1. Connect by USB and press **System + V** to enter the bootloader
   (**Repeat + Backspace** on older firmware). Copy `duet-zmk.uf2` to the drive.
2. After restart, press **System + W** in a text editor. The build ID shows
   the 12-character config (`c`) and ZMK (`z`) commits. An asterisk marks
   uncommitted changes at build time.

`build_duet` embeds the ID. A direct West build without its overlay types
`no build id`.
