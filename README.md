### Setup
```
ln -sf PATH_TO_DOTFILES/dotfiles/* ~/.config/
```

In the `~/.bashrc` file:

```shell
# User specific aliases and functions
if [ -d ~/.config/bash ]; then
    for rc in ~/.config/bash/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
```

