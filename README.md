# praise

> bad command. good girl.

Run a command, get validated.

```console
$ praise make
...
clean exit. good girl.

$ praise false
exit 1. it was probably DNS.

$ praise
no command? just here for the praise? valid.
```

`praise` runs whatever you give it, then says something nice, whether or not it worked.

## What it does to your command

Nothing.

- The exit code passes through unchanged.
- Praise goes to stderr, so pipes and redirects still work.
- It's a shell function, so your own functions work too. In bash and zsh, so do your aliases.

## Install

You need `sh`, `awk`, and one of fish, bash or zsh.

```sh
git clone https://github.com/clemperorpenguin/praise
cd praise
mkdir -p ~/.local/bin ~/.config/praise
install -m 755 praise-say ~/.local/bin/
```

Make sure `~/.local/bin` is in your `PATH`. Then set up your shell.

**fish**

```fish
cp shell/praise.fish ~/.config/fish/functions/
```

**bash or zsh**

```sh
cp shell/praise.sh ~/.config/praise/
echo '. ~/.config/praise/praise.sh' >> ~/.bashrc   # or ~/.zshrc
```

Open a new terminal and try `praise true`.

## Make it yours

Put your settings in `~/.config/praise/config`:

```sh
praise_term="girl"
praise_pronouns="she/her/her"
```

| Setting | Default | What it does |
| --- | --- | --- |
| `praise_term` | `human` | What you're a good one of. `girl`, `boy`, `sysadmin`, `little gremlin`, anything. |
| `praise_pronouns` | `they/them/their` | Subject/object/possessive. Neopronouns work: `xe/xem/xyr`. |

Use more than one set? Separate them with spaces, and one is picked at random each time:

```sh
praise_pronouns="she/her/her they/them/their"
```

The config file is run as shell code, so don't copy one from someone you don't trust.

## Write your own lines

Add any of these files to `~/.config/praise/`, with one line of praise per line:

| File | Used when |
| --- | --- |
| `success` | the command exits 0 |
| `fail` | the command exits with anything else |
| `empty` | you run `praise` with no command |

A file replaces the built-in lines for that case. Changes apply the next time you run `praise`.

To start with the full example set:

```sh
cp examples/success examples/fail examples/empty ~/.config/praise/
```

Lines can use these placeholders:

| Placeholder | Becomes |
| --- | --- |
| `{term}` | your `praise_term` |
| `{they}` `{them}` `{their}` | your pronouns |
| `{code}` | the exit code |

```
exit {code}. still a good {term}.
{they} did it. {they} actually did it.
```

Two tips:

- Use the past tense after `{they}`. "{they} did it" works for everyone, but "{they} is amazing" doesn't.
- `{term}s` won't pluralize every word. Nobody wants to be one of the good puppys.

## FAQ

**Does it work with sudo?**
Yes, as `praise sudo command`. `sudo praise command` won't work. Root doesn't get praised.

**My command failed. Why is it being nice to me?**
You tried. Good girl!
