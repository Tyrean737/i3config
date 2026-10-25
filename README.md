# i3config

To set the Keyboard to German (nodeadkeys) run:



For Console/TTY:
```bash
sudo localectl set-keymap de-latin1-nodeadkeys

```

For X11:
```bash
sudo localectl set-x11-keymap de "" nodeadkeys
setxkbmap de -variant nodeadkeys
```
