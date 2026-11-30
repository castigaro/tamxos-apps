# Chat

A chat with a language model for TamXOs 1.1.0 and later, version
1.0.0: a window with the conversation and a prompt field, and `llm.tmxl`
beside it, which asks once and writes the answer into its log. The model
runs in the guest set [GPU](gpu.md) on the graphics card. German:
[de/chat.md](de/chat.md).

## Installing

Chat needs TamXOs 1.1.0 or later (`version` in a shell names the running
one) and uses the guest set [GPU](gpu.md), installed in `/vm/gpu/` as
its page says.

1. Copy the folder `programs/chat` of this repository to `/programs/`
   on the TamXOs, as an admin, since only admins may create entries
   there:

   ```
   scp -O -r programs/chat <admin>@<address>:/programs/
   ```

2. It starts with `start /programs/chat`. To put it on the desktop,
   press the right button on free space and choose `new shortcut...`,
   or type in a shell:

   ```
   shortcut add Chat start /programs/chat
   ```

A newer version is installed the same way over the old one.

## Using it

Start the guest first, with the graphics card and 2 GiB or more (`vm
start gpu` with the start words its page keeps); the programs find it
by its name, as the newest running guest started from `/vm/<name>/`
that the user may reach.

```
start /programs/chat
start /programs/chat gpu qwen2.5:0.5b
start /programs/chat/llm.tmxl gpu qwen2.5:0.5b Why is the sky blue?
```

The window's arguments are the guest's name (`gpu` by default) and the
model (`qwen2.5:0.5b` by default, the one the set carries; `/model`
changes it while the window is open). Enter or `send` sends the prompt,
which appears as `> …`, and the answer follows word by word as the
model writes it; the window keeps drawing and the field keeps taking
keys meanwhile, but the next prompt waits until the answer is complete.
Both programs ask the model without its own thinking phase and with
every layer on the card (`num_gpu` 99). The line at the top names the
guest and the model, `thinking...` while an answer comes, then its size
and time, or why it failed (`no guest gpu`, `error: cannot connect` when
the guest runs no model server, the model server's own error). Without
the guest the field stays usable, and the next `send` looks for the
guest again.

| Key | Does |
| --- | --- |
| Enter | sends the prompt |
| Up, Down, PageUp, PageDown, wheel | scroll the conversation |
| Esc | clears the field |
| F10, Ctrl+Q | quit |

A line that starts with a slash is a command for the chat itself, not
a prompt; its answer appears in the conversation and the line at the
top shows the settings in short:

| Command | Does |
| --- | --- |
| `/model <name>` | the model for the next prompt; the guest loads it then, which takes a while, and `/model` alone shows it |
| `/models` | lists the models the guest's server has |
| `/system <text>` | the system prompt, the instruction the model gets before every prompt; `/system` shows it, `/system off` sends none |
| `/temp <0..2>` | the randomness of the answers, 0.4 by default; 0 answers the same way every time, 1 and more wander |
| `/max <n>`, `/max off` | the answer's length in tokens, 600 by default; a model that cannot stop is cut there |
| `/think on`, `/think off` | the model's own reasoning phase, off by default |
| `/clear` | forgets the conversation so far |
| `/settings` | shows them all |
| `/help` | lists these commands |

The default system prompt is "Answer briefly, in the language of the
question. Give one version, without apologies or corrections."; with
the temperature of 0.4 and the limit of 600 tokens it holds a small
model to one answer. The settings last while the window is open.

The chat sends the conversation along: every prompt goes to the model
with the earlier questions and answers of the window (Ollama's
`/api/chat`), so a follow-up refers to what came before, and the line
at the top shows `ctx N` with the number of exchanges carried. The
memory holds 32 KiB: a question is kept up to 2048 bytes, an answer up
to 8192, and the oldest exchanges are left out first when the request
would grow past 32000 bytes. A failed answer is not kept; `/clear`
forgets the conversation, `/model` keeps it.

`llm.tmxl` needs no window: it takes the guest's name, the model and the
prompt (the rest of the line), writes the answer into its log as it
comes (`log <id>`), and ends with a line such as `llm: 14 frames, 61
bytes in 820 ms`. Errors end it with a line of their own: `llm: no guest
<name>`, `llm: error: …` from the daemon in the guest, or `llm: status
<code>` from the model server. While a video plays from the same guest,
its daemon serves nothing else, and the chat waits.

## How it is built

- `main.tmxl` – the window; a thread reads the guest's stream through
  `/lib/guest.tmxl`, so the window keeps drawing.
- `settings.tmxl` – the settings, the slash commands, the conversation
  and the request's body.
- `json.tmxl` – reads the fields of the model server's answers and
  escapes a prompt.
- `llm.tmxl` – the same request without a window.
- `chat_test.tmxl` – host tests of the JSON, the settings and the
  conversation.
