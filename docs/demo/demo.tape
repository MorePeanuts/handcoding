# Run with: uv run --locked docs/demo/setup.sh
Output demo.gif
Require hc
Require nvim
Set Shell "bash"
Set Width 1200
Set Height 720
Set FontSize 16
Set FontFamily "MesloLGS NF"
Set Padding 16
Set Theme "Catppuccin Mocha"
# Use the VHS default capture rate, as in the original README recording.
Set TypingSpeed 60ms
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
Down@120ms 6
Sleep 850ms
Tab
Wait+Screen /negative numbers/
Down
Sleep 1.5s

Type "t"
Wait+Screen /Wrong Answer/
Sleep 3s

# In Neovim, move the insertion below the lookup to avoid reusing index i.
Type "e"
Wait+Screen /func twoSum/
Sleep 900ms
Type "/seen\[x\]"
Enter
Sleep 900ms
Type ":move +3"
Sleep 500ms
Enter
Sleep 1.3s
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
