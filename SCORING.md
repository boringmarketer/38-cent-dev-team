# How the study was scored

Dec 20 and 21, 2026. Seven models, 10 jobs, 93 runs, $48.37 at OpenRouter API prices. The jobs and checks were written for this study, so this isn't a public benchmark.

## Final scores

| Model | Passed | Cost |
| --- | --- | --- |
| DeepSeek V4.1 Flash | 10 of 10 | $0.38 |
| Mistral 5 Flash | 10 of 10 | $0.36 |
| Claude Opus 5.5 | 10 of 10 | $19.03 |
| Muse Glimmer 1.5 | 9 of 10 | $1.12 |
| Qwen4 35B | 8 of 9 | $0.20 |
| GLM-5.4 | 8 of 10 | $6.12 |
| Muse Spark Open | 7 of 10 | $3.28 |

Costs add up one run per job. The billing job ran three times on most models, so its cost is the average. Before the calls below, DeepSeek and Opus passed 8 and Mistral passed 7.

## Calls that changed a score

- **Missing browser tab icon.** The game and app checks failed several models because the browser couldn't find a tab icon. Those count as passes.
- **Night mode.** On the lighting app, some versions only darkened the drawing and not the whole page. Those count as passes.
- **Database job.** The check failed Opus, Mistral and GLM for a choice the spec allowed. Those count as passes.
- **Ledger job.** The check was unfair to Glimmer and GLM. A fairer version was run on all seven models. Both passed it and Muse Spark didn't.

## Other things to know

- **Time limits.** Most jobs had 5 to 15 minutes. About 1 run in 5 hit the limit. DeepSeek hit it on the lighting app and the game, but had already saved working files. Opus hit it on three jobs with nothing that passed, so it got a longer second run, and that's the run that's counted.
- **The server cluster job has a hole.** The hardest situation it was meant to test never came up in 5 of the 7 runs, so don't read it as solved.
- **One run wasn't blind.** Muse Spark found the billing check on the disk and ran it. Its code already passed, and it changed nothing afterwards.
- **Qwen4 ran 9 of the 10 jobs.** It skipped billing.
- **Extra instructions.** The Pi setup had the author's own instructions loaded, so the same models may behave a little differently in yours.

## Tests run after the study

On Dec 21 I priced the check step, because having Opus write the whole test script turned out to be expensive.

- **Opus writes the script:** 69 cents on the small example in this kit, and $1.85 on the study's billing job, which Opus builds from start to finish for about $1.62. It did catch the double rounding described below.
- **Opus only reads the spec and lists cases:** 10 cents on the small example and 14 cents on the study's billing spec, on a clean Pi install.
- **DeepSeek writes the script from that list:** 0.6 cents. I tried its script on two correct builds and seven broken ones, and it got all nine right. That's one job, so test yours.
- **It doesn't catch everything.** On the study's billing spec, two of six quick reads by Opus pointed out that the formula rounds twice and can be a cent off.

I also spent the price of one Opus flight game ($3.17) on DeepSeek flight games: same prompt, 10 minutes a try, every run counted.

- **69 tries, 63 passed** the same five checks as the Opus game. The last run took the total to $3.23.
- **The six that failed:** two never drew the scene properly, one had a stuck autopilot button, one threw errors, and two never produced a game.
- **They weren't clean, separate tries.** The runs sat in neighbouring folders. At least 13 opened another run's game file, and more than half used shared test scripts. No two games share more than about 11% of their longer lines.
- **One game failed at first and passed on a second look.** I checked five failures again after the runs finished, because the machine had been busy. The other four failed again.
