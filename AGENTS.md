# For coding agents

This is a small kit for running one coding job on a cheap open weight model and then checking the result.

- `run.sh <project folder> "<check command>"` runs the job. The project folder needs a `SPEC.md`.
- The check must stay outside the project folder. If you are the model doing the build, don't go looking for it.
- `models.json` holds the Pi model settings. Prices change, so check OpenRouter before you quote them.
- Never commit `logs/`, API keys or anything from a user's project.
- Test a change by running the example in the README. It costs less than a cent.
