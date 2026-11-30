# Run with: uv run --locked docs/demo/setup.sh
Output frames/
Require hc
Require nvim
Set Shell "bash"
Set Width 1200
Set Height 720
Set FontSize 16
Set FontFamily "MesloLGS NF"
Set Padding 16
Set Theme "Catppuccin Mocha"
Set Framerate 50
Set TypingSpeed 60ms
Set WaitTimeout 30s

# 0–7s: open Two Sum and show the failing example.
Hide
Type "clear && exec hc"
Enter
Wait+Screen /Two Sum/
Show
Sleep 1.3s

Type "v"
Wait+Screen /Example 1/
Sleep 1.7s
Tab
Wait+Screen /negative numbers/
Down
Sleep 1.25s

Type "t"
Wait+Screen /Wrong Answer/
Sleep 2.35s

# 7–21s: move the insertion below the lookup to avoid reusing index i.
Hide
Type "e"
Wait+Screen /NORMAL.*solution\.go/
Show
Sleep 2.25s
Type@160ms "/seen\[x\]"
Enter
Type "V"
Sleep 2.25s
Type `"ad`
Sleep 1s
Down@350ms 2
Sleep 1s
Type `"ap`
Type "V"
Sleep 2.75s
Escape
Sleep 1.59s
Type@200ms ":wq"
Sleep 650ms
Hide
Enter
Wait+Screen /Wrong Answer/

# 21–28s: retest the same example, submit, and review the saved code.
Type "t"
Show
Wait+Screen /3\/3 passed/
Down
Sleep 1.46s
Type "s"
Wait+Screen /9\/9 passed/
Sleep 1.74s

Type "h"
Wait+Screen /SUBMITTED/
Sleep 1.25s
Enter
Wait+Screen /Submission #1/
Tab
Wait+Screen /return nil/
Sleep 1.7s
