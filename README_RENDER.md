
# Deploy on Render (cron job)

## 1) Files to include in your repo
- juristart_prospection.py
- email_template_fr.txt
- README.md (optional)
- requirements.txt (empty is fine)
- render.yaml (this file)
- .env.sample (do not include secrets)

## 2) Render setup
- Connect GitHub repo to Render.
- Render → New → Blueprint → Select this repo (with render.yaml).
- After first deploy, go to the service **juristart-scanner → Settings → Environment** and add the env vars from `.env.sample`.
- The job runs daily at **07:30 UTC** (≈ **09:30 Europe/Paris** while DST). Adjust `schedule` in `render.yaml` if needed.

## 3) Test run
You can trigger a manual run: Render → Jobs → Run now
Or temporarily change the schedule to run in a few minutes.

## 4) Output
- The job prints a summary to logs.
- With `--send`, you receive an email with the recap + CSV attached.

## 5) Tips
- To switch to a region/sector, add flags in `startCommand`:
  `python juristart_prospection.py --depts 29 56 --naf-prefix 43 --days 1 --send`
- If you hit API quotas, reduce the window (keep `--days 1`) or segment by departments.
