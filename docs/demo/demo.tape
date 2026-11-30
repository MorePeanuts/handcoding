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
Sleep 2.2s

Type "v"
Wait+Screen /Example 1/
Sleep 3s
Down@200ms 4
Sleep 1.5s
Tab
Wait+Screen /negative numbers/
Down
Sleep 2.5s

Type "t"
Wait+Screen /Wrong Answer/
Sleep 4s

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
Sleep 3s
Type "s"
Wait+Screen /9\/9 passed/
Sleep 3s

Type "h"
Wait+Screen /SUBMITTED/
Sleep 2s
Enter
Wait+Screen /Submission #1/
Tab
Wait+Screen /return nil/
Sleep 3.5s
