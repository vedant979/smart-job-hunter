# Smart Job Hunter — Antigravity Skill

An open-source, zero-config **Google Antigravity Skill** that turns Antigravity's built-in browser agent into a high-precision, account-safe job hunting assistant across **Naukri**, **Indeed**, and **LinkedIn** — tailored automatically to **your own resume**.

## What It Does

1. **Asks Platforms & Verifies Login Right Away:** Immediately after setup, asks which platforms you want (**Naukri**, **Indeed**, **LinkedIn Easy Apply**, **LinkedIn HR Outreach**) and opens them immediately to verify sign-in (pausing cleanly if you need to log in).
2. **Zero-Config Resume Intake:** Reads your attached resume PDF/DOCX — or extracts your profile directly from your signed-in Naukri/LinkedIn profile — and asks once for only missing screening details (CTC, notice period, relocation, degree dates).
3. **Strict Eligibility Gates & Full-JD Match Scoring (0–100):**
   - Primary Tech Stack Gate (never applies to mismatched stacks, generic roles, QA/Support, or service-bond jobs).
   - Freshness Gate (`< 2 days` default; `<= 3 days` on deeper sweeps).
   - Experience Gate (verifies **both** listing header and full JD body).
   - Salary Gate (skips disclosed max salary `<=` Current CTC).
   - Direct / Easy Apply ONLY (skips external redirects and already-applied listings).
   - Mandatory Match Score (`>= 75/100` primary stack, `>= 80/100` secondary stack).
   - Honest screening/chatbot answers only (never fabricates missing skills or unconfirmed details).
4. **Account-Safe LinkedIn HR Outreach:** Max **1 HR/Recruiter per applied company** (capped at **3/day**), checking free Direct Messages first, then `<= 200`-char free connection notes, then plain Connect requests — never triggering Paid upsells or account blocks.
5. **Optional Role-Specific ATS Resume Generator:** Can generate a clean 1-page ATS PDF (e.g., Backend-only) strictly from your verified resume facts.
6. **Verified Reporting:** Checks every platform's Applied/History page and LinkedIn Sent Invitations and outputs clean tables of Applied, Skipped, Paused `In Progress`, and Outreach results.

---

## Quick Install (30 Seconds)

### Option 1: Global Install (Available in All Antigravity Chats)

**Windows (PowerShell):**
```powershell
git clone https://github.com/vedant979/smart-job-hunter.git
cd smart-job-hunter
.\install.ps1
```

**macOS / Linux:**
```bash
git clone https://github.com/vedant979/smart-job-hunter.git
cd smart-job-hunter
chmod +x install.sh
./install.sh
```

This copies `SKILL.md` into `~/.gemini/config/skills/smart-job-hunter/SKILL.md`.

### Option 2: Workspace Install (No Script Needed)
Just clone this repo and open the `smart-job-hunter` folder in Antigravity — Antigravity automatically discovers `.agents/skills/smart-job-hunter/SKILL.md`!

---

## How to Run

1. Open a new Antigravity chat in a **Hub window**.
2. Attach your resume (or let it read your Naukri/LinkedIn profile).
3. Simply type:
   > `Use smart-job-hunter with my resume`

Antigravity will **immediately ask which platforms you want** (Naukri, Indeed, LinkedIn) and **open them right away to check login** before collecting any missing screening fields and starting your job sweep.

---

## Privacy & Safety Notes

- **Zero personal data included:** This repository contains no personal resumes, phone numbers, or emails. `.gitignore` automatically blocks `candidate-profile.md` and `*.pdf` / `*.docx` resumes so private data is never accidentally committed.
- **No CAPTCHA / anti-bot bypassing:** If Indeed or LinkedIn presents a Cloudflare check, CAPTCHA, or login prompt, the skill pauses cleanly so you can complete it in the visible browser pane.
- **LinkedIn account safety:** Limits Easy Apply (~6–8/session) and HR outreach (max 3/day, 1 per company) and stops immediately on any LinkedIn warning or limit.

## License

MIT — see [LICENSE](./LICENSE).
