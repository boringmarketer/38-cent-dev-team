# The 38 cent dev team

I gave Claude Opus 5.5 and six open weight models the same 10 coding jobs. Opus passed all 10 for $19.03. DeepSeek V4.1 Flash passed all 10 for 38 cents.

This is the setup from that study, so you can try it on your own work. The rule: if you can write a check for it, give it to a cheap model and let it work alone. If you can't, pay for Opus.

## What's here

| File | What it's for |
| --- | --- |
| `models.json` | Adds DeepSeek V4.1 Flash and Mistral 5 Flash to Pi |
| `SPEC.md` | A blank spec to fill in |
| `prompts/1-read-the-spec.md` | Give this to Opus. It questions your spec and lists the test cases |
| `prompts/2-write-the-check.md` | Give this to DeepSeek. It turns those cases into a check |
| `prompts/3-build.md` | The cheap model gets this. `run.sh` sends it for you |
| `run.sh` | Runs the job, shows the cost, then runs your check |
| `example/` | A small job to test your setup |
| `SCORING.md` | How the study behind this was scored |

## Set up

You need a Mac or Linux machine, Python 3, Node and an [OpenRouter](https://openrouter.ai) key.

1. Install Pi and add your key:

   ```bash
   npm install -g @earendil-works/pi-coding-agent
   export OPENROUTER_API_KEY=[your key]
   ```

2. Copy `models.json` to `~/.pi/agent/models.json`. If you already have that file, add the two models to it instead of replacing it.

3. Test it from this folder:

   ```bash
   ./run.sh example/project "python3 $PWD/example/check/check.py"
   ```

   You should see `PASS`. It cost me less than a cent and took 14 seconds on DeepSeek.

You can also run Pi inside [T3 Code](https://github.com/pingdotgg/t3code) if you'd rather have a window than a terminal. Turn on Pi under Settings, then Providers.

## Run your own job

1. Copy `SPEC.md` into your project folder and fill it in.
2. Have Opus read the spec. This cost me 10 to 14 cents on a clean install:

   ```bash
   cd [project folder]
   pi --model openrouter/anthropic/claude-opus-5.5 --thinking high --tools read
   ```

   Paste in `prompts/1-read-the-spec.md`. Fix what it finds in the spec.
3. Make a second folder for the check. Put a copy of the fixed `SPEC.md` in it, and save Opus's test cases there as `CASES.md`. Start DeepSeek in that folder and paste in `prompts/2-write-the-check.md`. That cost me about half a cent.
4. Read through the check, and run it on something you know works if you can. Checks can be wrong too.
5. Run the job from this folder:

   ```bash
   ./run.sh [project folder] "[command that runs your check]"
   ```

6. If it fails, give the model the failure and let it try once more. If it fails again, give that job to Opus.

To use Mistral, or allow more time:

```bash
MODEL=openrouter/mistralai/mistral-5-flash MINUTES=15 ./run.sh [project folder] "[check command]"
```

## Before you use it on real work

- The model can run commands on your computer. Commit your work first, and don't point it at a folder with passwords or keys in it.
- Keeping the check in another folder doesn't fully hide it. One model in my tests searched the disk and found it. Use another machine or a container if that matters.
- `data_collection: deny` asks OpenRouter to skip providers that collect your prompts. It isn't a security guarantee.
- Prices were checked on December 21, 2026.

MIT license. Made by [@boringmarketer](https://x.com/boringmarketer).
