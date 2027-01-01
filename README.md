# Duet ZMK keymap

A [Duet](https://github.com/zzeneg/duet) layout for English and Italian typing,
coding, and Windows shortcuts. Set the Windows keyboard layout to
**United States-International** for accents and literal quotes.

[Layers](#thumb-keys-and-layers) · [Typing](#typing) ·
[Editing and coding](#editing-and-coding) · [Mouse and media](#mouse-and-media) ·
[USB and Bluetooth](#usb-and-bluetooth) · [Build and flash](#build-and-flash)

![Duet keymap diagram showing the base and alternate layers](keymap-drawer/duet.svg)

Shaded thumb keys show how to activate a layer. `▽` uses the binding from the
layer underneath. The combo diagrams at the bottom highlight which keys to
press together on Default and QWERTY.

## Thumb keys and layers

Letter and punctuation names in shortcuts refer to **physical positions on
the Default layer**. For example, **hold Repeat, tap B** means the same two
physical keys even when QWERTY is active.

| Thumb key | Tap | Hold |
| --- | --- | --- |
| Minus | `-` | **Symbol** for punctuation and accents |
| Space | Space | **Numeric** for digits and arithmetic |
| Enter | Enter | **Navigation** for arrows, paging, editing, and mouse buttons |
| Repeat | Repeat the last key | **System** for host selection, layout switching, and firmware controls |
| Backspace | Backspace | **Function** for F-keys and Dynamic Macros |
| Right Shift | Shift the next key | **Symbol** for punctuation and accents |

Hold **Space + Backspace** together to activate **Media**. Use **System + /**
to switch to QWERTY and **System + L** to return to Default. Both layouts
share the same thumb keys and other layers.

The home-row modifier keys tap their letters and act as modifiers when held.
On Default, **C/R** are Ctrl, **N/A** are Shift, **T/E** are Alt, and **S/I**
are Windows+Alt. **Z/Y** hold the Windows key. For a modifier shortcut, prefer
the modifier on the opposite hand from the key you want to press.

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

The base apostrophe sends the quote and completes the dead key so you can type
contractions and code. The apostrophe at the same position on Symbol starts an
acute accent.

### Repeat, Caps Word, and Numword

| Gesture | Result |
| --- | --- |
| Tap **Repeat** | Repeat the last key |
| Hold a home-row **Shift**, tap **Repeat** | **Numword** keeps Numeric active for a run of digits. Decimal separators, minus, slash, equals, and editing keys such as Backspace can keep it active. Enter or Space ends it. |
| Hold **Ctrl**, tap the **right Shift thumb key** | **Caps Word** capitalizes letters until a word break. Digits, underscore, hyphen, Backspace, and Delete keep it active. |
| Hold a home-row **Shift**, tap the **right Shift thumb key** | Toggle Caps Lock |
| Hold a home-row **Shift**, tap **Space** | Insert a period and space, then shift the next key |
| Hold a home-row **Shift**, tap **Backspace** | Delete forward |

### Numeric layout

The Numeric layer puts `0` and `1` under the right index and middle fingers
on the home row. These positions give two frequently typed digits easy access
while you hold Space. The layer also keeps the groups `1 2 3`, `4 5 6`, and
`7 8 9` together.

Xah Lee’s published character-frequency chart combines source code from
multiple programming languages and ranks `0` first and `1` second among the
digits. The Keyboard Layout Optimizer’s published counts for 50 ActionScript
repositories show the same ordering. These rankings describe source text,
where the mix can vary by language and project. [Xah Lee’s original analysis](http://xahlee.info/comp/computer_language_char_distribution.html) · [Chart mirror](https://github.com/binarybottle/engram-2021/blob/aa317648267ea210828fbc87858dcc1ac964fcd7/data/computer_language_char_frequency.png) · [ActionScript digit counts](https://github.com/dariogoetz/keyboard_layout_optimizer/blob/4944b30e5f460212154d6635beb514b594472b19/ngrams/code_actionScript/1-grams.txt)

### Magic keys

Tap **left Magic** or **right Magic** soon after a letter or punctuation key
to append a suffix based on the last key typed. For example,
`g` → **right Magic** → **left Magic** produces `g` + `overn` + `ment`,
or `government`. Hold either Magic key for Right Alt. **Ctrl + tap left
Magic** types a literal backtick, and **Ctrl + tap right Magic** types a
literal apostrophe. The suffixes draw on common English letter sequences.
[English n-gram reference](http://phrasesinenglish.org/explorec.html)

<details>
<summary>Magic suffix reference (␣ means space)</summary>

| Key | 🪄 L   | 🪄 R    |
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

Hold **Enter** for Navigation. The top-left row is **Undo, Cut, Copy, Paste,
Redo** from left to right. On the right, the home-row **R A E I** positions
are **Left, Down, Up, Right**. The **L**, **slash**, **semicolon**, and **Y**
positions below are **Home**, **Page Down**, **Page Up**, and **End**. The
left side also provides modifiers and mouse buttons.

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

Tap **Select word** or **Select line** to start a selection. Repeat the same
combo within two seconds to extend it to the right or down. Hold **Select
word** to keep extending through words. To keep extending through lines,
select the first line and then press and hold **Select line** again. Typing
or moving the cursor with another key starts a fresh selection next time.
Holding Shift with **Select word** selects a line.

The selection behavior comes from the pinned
[zmk-getreuer module](https://github.com/mattmasc/zmk-getreuer).

For the opening delimiter combos and their Symbol-layer counterparts,
**Shift** inserts both delimiters with the cursor between them. **Ctrl**
inserts a multiline pair. For example, **Shift + F + C** inserts `()`
and leaves the cursor inside.

### Leader

Hold **Ctrl** and tap **Repeat** to activate Leader. Release Ctrl, then
tap the letters in order on the active layout, including QWERTY. For
example, tap **G** then **S**
for `git status`. A mismatched key cancels Leader and passes through.
Wait for text to finish before typing more. Terminal commands leave Enter to you.

| Single key | Result |
| --- | --- |
| A / N / Q | ` => ` / ` ?? ` / `?.` |
| I / V / R | Interpolated, verbatim or raw C# string with the cursor inside |
| E / F | È / fenced Markdown block |
| L / U | Last Device / toggle USB and Bluetooth |
| S / P | Screen snip / clipboard history |

<details>
<summary>Two-letter Leader reference</summary>

Tap the prefix once, then the indicated letter. For example, **D D** types
`dotnet` with a trailing space. Pair insertion assumes a plain text editor.
Automatic pairing or indentation in an IDE can change the cursor position.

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

1. Hold **Backspace** for Function and tap **L** to start recording. Release
   Backspace, then type the sequence.
2. Hold **Backspace** and tap **L** again to stop.
3. Hold **Backspace** and tap **comma** to play it back.

Keystrokes reach the host during recording. A new recording replaces the old
one, and rebooting clears it.

## Game layer

Hold **Repeat** for System and tap the **X** position to enter Game. Tap the
**right Shift thumb** to exit. Game uses plain QWERTY letters with
dedicated left Shift and Ctrl, so holding movement keys works without
triggering home-row modifiers. The left thumbs are **Space**, **Game Numbers**,
and **Tab** from left to right. Left Alt is on the far-right home-row key.

For one-handed hotbar selection, hold **Game Numbers** with your left thumb.
**Q, E, R, F, V** send **1, 2, 3, 4, 5**, respectively. WASD still sends
movement keys. **Y, U, I, O, P** send **6–0** when you need the rest of the
number row.
The rightmost key on the bottom letter row sends Escape during gameplay.

Tap the **Repeat thumb** to open in-game chat using the typing layout you were
on before entering Game. Tap it again to send and return to Game, or press
the **right Shift thumb** to send Escape and return.
This assumes the game uses Enter to open and send chat. Base-layer combos
are inactive while Game or Game Chat is active.

## Mouse and media

On **Media**, the **S T N C** positions move the pointer left, up, down, and
right. **Q O U** are left, right, and middle click. The remaining media keys
include volume, brightness, and playback controls.

For **Turbo left-click**, hold **Enter** for Navigation and tap **left Magic**,
or hold **Space + Backspace** for Media and tap **X**. Either shortcut toggles
the same five-clicks-per-second repeat. Clicking continues after you leave the
layer, and either shortcut stops it. If Turbo is off, holding the Turbo key for
more than 200 ms repeats only until you release it.

The **encoder** changes volume by default. Hold **Shift** or activate
**Navigation** to use it for Page Up and Page Down.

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

Last Device starts with empty history after reboot. Use the output or profile
keys to switch once, then use **System + B** to move between the two outputs.

## Build and flash

### Download from GitHub

Sign in to GitHub and open [Build Duet firmware](https://github.com/mattmasc/zmk-config/actions/workflows/build.yml?query=branch%3Adevelopment+is%3Asuccess).
Choose a successful run for the revision you want. Under **Artifacts**, download
**duet-firmware** and unzip it to get `duet-zmk.uf2` for nice!nano v2.

### Build locally

The West manifest follows the `development` branch of the ZMK firmware fork.
Run either method from the root of your `zmk-config` checkout. Both write the
nice!nano v2 firmware to `build/artifacts/duet-zmk.uf2`. [Firmware fork](https://github.com/mattmasc/zmk/tree/development)

#### Docker

Run in Bash with Docker running. The image includes West and the ARM toolchain.

```bash
docker run --rm \
  --user "$(id -u):$(id -g)" \
  --volume "$PWD:/work" \
  --workdir /work \
  zmkfirmware/zmk-build-arm:stable \
  bash -c 'source init_zmk.sh && build_duet'
```

The first run downloads firmware dependencies into `build/workspace`.
Later runs reuse that workspace and fetch firmware branch updates.

#### Local toolchain

With West and a Zephyr 4.1 ARM toolchain installed, run the same build function.

```bash
source init_zmk.sh && build_duet
```

### Flash and verify

1. Connect the Duet by USB, enter its bootloader, and copy `duet-zmk.uf2` to
   the bootloader drive. **Hold Repeat and tap V** to enter the bootloader.
   On firmware with the old binding, use **Repeat + Backspace** for this flash.
2. After the keyboard restarts, open a text editor. **Hold Repeat and tap W**
   to type a build ID such as `c983ac448d990 zb4d1dcb74c1b`.
3. Compare the first 12 characters after `c` with the `zmk-config` commit and
   the first 12 after `z` with the firmware commit. An asterisk marks a checkout
   that had uncommitted changes at build time.

The `build_duet` function embeds the ID. A direct West build without its
generated overlay types `no build id`.
