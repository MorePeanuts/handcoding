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

# Start on the problem list, with the recording shell hidden.
Hide
Type "clear && exec hc"
Enter
Wait+Screen /Two Sum/
Show
Sleep 850ms

Type "v"
Wait+Screen /Example 1/
Sleep 1.25s
Tab
Wait+Screen /negative numbers/
Down
Sleep 950ms

Type "t"
Wait+Screen /Wrong Answer/
Sleep 1.65s

# In Neovim, move the insertion below the lookup to avoid reusing index i.
Hide
Type "e"
Wait+Screen /NORMAL.*solution\.go/
Show
Sleep 2.5s
Type@160ms "/seen\[x\]"
Enter
Type "V"
Sleep 2.5s
Type `"ad`
Sleep 1s
Down@350ms 2
Sleep 1s
Type `"ap`
Type "V"
Sleep 3s
Escape
Sleep 2s
Type@200ms ":wq"
Sleep 650ms
Hide
Enter
Wait+Screen /Wrong Answer/
Show

Type "t"
Wait+Screen /3\/3 passed/
Down
Sleep 1s
Type "s"
Wait+Screen /9\/9 passed/
Sleep 1.1s

Type "h"
Wait+Screen /SUBMITTED/
Sleep 850ms
Enter
Wait+Screen /Submission #1/
Tab
Wait+Screen /return nil/
Sleep 1.3s
