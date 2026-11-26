# Run with: uv run --locked docs/demo/setup.sh
Output demo.gif
Require hc
Require nvim
Set Shell "bash"
Set Width 1120
Set Height 648
Set FontSize 18
Set Padding 14
Set Theme "Catppuccin Mocha"
Set Framerate 12
Set TypingSpeed 85ms
Set WaitTimeout 30s

# Start on the problem list, with the recording shell hidden.
Hide
Type "clear && exec hc"
Enter
Wait+Screen /Two Sum/
Show
Sleep 1.6s

Type "v"
Wait+Screen /Example 1/
Sleep 2s
Tab
Wait+Screen /negative numbers/
Sleep 1.8s

Type "t"
Wait+Screen /Wrong Answer/
Sleep 3s

# In Neovim, move the insertion below the lookup to avoid reusing index i.
Type "e"
Wait+Screen /Neovim/
Type "6G"
Sleep 1.3s
Type "dd"
Type "2j"
Type "p"
Sleep 1.5s
Type ":wq"
Enter
Wait+Screen /Wrong Answer/

Type "t"
Wait+Screen /3\/3 passed/
Sleep 1.4s
Type "s"
Wait+Screen /9\/9 passed/
Sleep 2.3s

Type "h"
Wait+Screen /SUBMITTED/
Sleep 1.5s
Enter
Wait+Screen /Submission #1/
Tab
Wait+Screen /return nil/
Sleep 2.5s
