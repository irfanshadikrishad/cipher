Output docs/assets/caesar.gif

Require node
Require npm

Set Shell "bash"
Set FontSize 22
Set Width 1000
Set Height 350
Set Padding 24
Set Theme { "name": "Nightfox", "background": "#192330", "foreground": "#cdcecf", "cursor": "#cdcecf", "selection": "#2b3b51", "black": "#393b44", "red": "#c94f6d", "green": "#81b29a", "yellow": "#dbc074", "blue": "#719cd6", "magenta": "#9d79d6", "cyan": "#63cdcf", "white": "#dfdfe0", "brightBlack": "#575860", "brightRed": "#d16983", "brightGreen": "#8ebaa4", "brightYellow": "#e0c989", "brightBlue": "#86abdc", "brightMagenta": "#baa1e2", "brightCyan": "#7ad5d6", "brightWhite": "#e4e4e5" }
Set TypingSpeed 50ms

# Hidden setup: pack the local library and install it in a temp folder
Hide
Type `export DIR="$(mktemp -d)" HUSKY=0`
Enter
Type `npm run build && npm pack --silent --pack-destination "$DIR" && cp docs/tapes/caesar-demo.mjs "$DIR" && cd "$DIR" && npm install --silent ./*.tgz && clear && printf 'RE%s\n' ADY`
Enter
Wait+Screen@120s /READY/
Type "clear"
Enter
Show

Type "cat caesar-demo.mjs"
Enter
Sleep 3s

Type "clear"
Enter
Sleep 500ms
Type "node caesar-demo.mjs"
Enter
Wait+Screen@30s /Decrypted:\s+hello/
Sleep 3s

# Hidden cleanup
Hide
Type `cd / && rm -rf "$DIR"`
Enter
