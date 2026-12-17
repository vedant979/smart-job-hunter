---
name: smart-job-hunter
description: >-
  Automates end-to-end profile-based job hunting, strict full-JD match scoring,
  Direct/Easy Apply submissions across Naukri, Indeed, and LinkedIn, optional
  role-specific ATS resume generation, and account-safe LinkedIn HR/recruiter
  outreach using the browser subagent. Use whenever the user asks to apply to jobs,
  run a Naukri/Indeed/LinkedIn job sweep, message recruiters on LinkedIn for applied
  companies, or generate a role-tailored resume from their profile.
---

# Smart Multi-Platform Job Hunter & Safe Recruiter Outreach

Runs a high-precision, account-safe job application workflow across **Naukri**, **Indeed**, and **LinkedIn** tailored automatically to **any candidate's own resume and profile** — with strict eligibility filtering, full-JD match scoring, honest screening answers, verified submissions, and low-volume LinkedIn recruiter outreach.

---

## Phase 0: Immediate Platform Selection & Login Check (RUN FIRST, RIGHT AWAY)

The moment this skill is activated on a new session or right after installation:

1. **Ask Platform Choice Immediately (if not already stated by the user)**:
   Ask in one short prompt which platform(s) they want to run right now:
   - **Naukri** (`https://www.naukri.com/`)
   - **Indeed** (`https://in.indeed.com/` or local Indeed domain)
   - **LinkedIn Jobs (Easy Apply)** (`https://www.linkedin.com/jobs/`)
   - **LinkedIn Recruiter / HR Outreach** (`https://www.linkedin.com/`)
   - Or **All of them** *(default recommended order: Naukri → Indeed → LinkedIn)*.

2. **Open & Verify Sign-In Status Right Away (Before Profile Setup or Searching)**:
   - Immediately launch the `browser` subagent (`Model: "flash"`) to open the user's selected platform(s) and check sign-in status.
   - **If ANY selected platform is NOT signed in** (or shows a login screen / 2FA / CAPTCHA / Cloudflare verification):
     - **STOP immediately** on that open tab (never attempt to log in on the user's behalf or bypass CAPTCHAs/bot checks).
     - Leave the browser subagent idle and tell the user clearly which platform(s) need sign-in in the visible browser pane.
     - Once the user replies that they are signed in, resume the same browser subagent via `send_message` in the open tab.
   - **Antigravity Hub Window Note:** The built-in browser requires the conversation to be open in an Antigravity Hub window. If the browser tool reports `conversation is not open in any Hub window`, inform the user to open the conversation in a Hub window and retry.

---

## Phase 1: Zero-Config Candidate Profile & Resume Intake (Run Once Per Candidate)

Once sign-in is confirmed, build the candidate's verified profile from their own resume — **never guess or fabricate skills, dates, metrics, or personal details**.

1. **Extract Profile Automatically**:
   - If the user attached or provided a resume file (PDF/DOCX/TXT/MD), read it completely.
   - Otherwise, use the already-signed-in `browser` subagent to read their **Naukri Profile** (`https://www.naukri.com/mnjuser/profile`) or **LinkedIn Profile** verbatim.
   - Extract:
     - **Primary Target Role(s) & Core Tech Stack** (e.g., Backend / Full Stack `.NET`, Java Spring Boot, MERN, Python/Django, Data Engineering, etc.)
     - **Secondary Target Stack(s)** (optional adjacent strong stack, e.g., Angular + TypeScript Frontend)
     - **Total & Relevant Experience** (exact years & months)
     - **Work History, Real Projects, Metrics & Achievements**
     - **Education** (degree, institution, start & end **months and years**)
     - **Contact Info & Current City**

2. **Confirm Missing Screening Answers Once**:
   If any of these are missing from the resume/profile, ask the user **once** in a short checklist before submitting any applications:
   - **Current Annual CTC** & **Expected Annual CTC**
   - **Notice Period** (e.g., Immediate / 15 days / 30 days / 60 days)
   - **Current Location** + willingness to relocate / Remote / Hybrid / 5-day WFO / F2F interview
   - **Degree Start & End Months** (many ATS/Ceipal Easy Apply forms require exact `From Month` / `To Month`)
   - **Common Screening Confirmations** (work authorization, PF documents for prior companies, spoken language proficiencies, any hard-excluded stacks/roles)

3. **Persist Locally (Optional)**:
   Save confirmed answers to a git-ignored `candidate-profile.md` (see `templates/candidate-profile.example.md`) so repeat daily runs require zero re-entry.

---

## Phase 2: Optional Role-Specific ATS Resume Generation

Only run when the user asks for a tailored resume (e.g., *"create a backend-specific resume and apply only to backend jobs"*):

1. Generate a **single-page, ATS-parsable PDF** (e.g., via Python `reportlab`) highlighting **100% verified experience, projects, and metrics** from the candidate's real resume tailored to the requested focus.
2. Visually inspect the rendered PDF via `read_file` to verify clean 1-page layout, zero clipping/line-wrap bugs, and 100% factual accuracy.
3. To upload via the `browser` subagent, stage a copy in `<Artifact Directory Path>/browser_sandbox/uploads/<filename>.pdf` and pass the bare filename.
   - If the browser blocks automated `browser_upload` permission, pause cleanly, give the user the exact local PDF path so they can click Upload manually in 5 seconds (or tell you to keep their original active resume), and resume in the same tab.

---

## Phase 3: Strict Eligibility Gates & Profile-to-JD Match Scoring (MANDATORY Before Every Apply)

Every job listing MUST pass **ALL** gates below before clicking Apply:

1. **Primary Tech Stack Gate**:
   - The job's **MAIN** tech stack MUST explicitly match the candidate's Primary (or Secondary) stack.
   - **NEVER apply** to generic/unspecified roles, mismatched primary stacks (e.g., Java/Node/Python/PHP/Go-primary for a `.NET` engineer), legacy/desktop-only stacks not on the resume, QA/Support/MIS (unless explicitly targeted), or roles with **service bonds**.
2. **Freshness Gate**:
   - **Default daily run:** Posted **less than 2 days ago** (`Just now`, `Few hours ago`, `Today`, `1 day ago`; Naukri `jobAge=1`, Indeed `fromage=1`, LinkedIn `f_TPR=r86400`).
   - **Deeper sweep (when requested or sparse):** Expand to `<= 3 days` (`jobAge=3` / `fromage=3` / `f_TPR=r259200`), or `<= 7 days` on Indeed if explicitly requested.
3. **Experience Gate**:
   - Minimum required experience must fit the candidate (default: **`min_required_exp <= candidate_years + 1`** — e.g., `<= 3 yrs` minimum for a ~2.3-yr candidate).
   - **Verify BOTH the job card header AND the full JD body** (skip listings that say `2–6 yrs` in the header but demand `4+` or `5+ yrs` inside the JD).
4. **Salary Gate**:
   - Skip any job whose **disclosed maximum salary is `<=` Current CTC**.
   - Do not disqualify jobs with `Not Disclosed` salary.
5. **Direct / Easy Apply ONLY**:
   - Apply ONLY to on-platform Direct Apply / Easy Apply listings. Skip external company-site redirects (`Apply on company site`) and already-applied listings.
6. **Mandatory Profile-to-JD Match Score (0–100)**:
   - Read the **full JD** and score alignment across core languages, frameworks, APIs, databases, cloud/DevOps, and responsibilities:
     - **Primary Stack roles:** Apply ONLY if **Match Score >= 75/100**.
     - **Secondary Stack roles:** Apply ONLY if **Match Score >= 80/100**.
7. **Honest Screening / Chatbot Rule**:
   - Answer screening forms and chatbots **strictly using confirmed candidate facts**.
   - **Skip / abort immediately** if a form demands a mandatory missing skill, specialized unconfirmed domain, or unconfirmed sensitive personal info (passport number, health history, unconfirmed languages/exact dates). Never fabricate answers — list any paused `In Progress` jobs and the exact missing field in the final report so the user can supply it once if they want to submit them.

---

## Phase 4: Sequential Platform Execution (One Platform at a Time)

Execute platforms **sequentially** via the `browser` subagent (`Model: "flash"`) so tabs don't contend and rate limits stay clean.

### Step A — Naukri (`https://www.naukri.com/`)
1. Record baseline `Applies on Naukri` count on `https://www.naukri.com/myapply/historypage`.
2. Check:
   - **Recommended Jobs** (`https://www.naukri.com/mnjuser/recommendedjobs` — all tabs)
   - **NVites** (`https://www.naukri.com/mnjuser/inbox`)
   - **Country-wide Search** (`jobAge=1` default; `jobAge=3` on deeper sweep) across primary & secondary stack keywords.
3. Score every full JD, submit all qualifying Direct Naukri Apply jobs, and verify before/after counts on `https://www.naukri.com/myapply/historypage`.

### Step B — Indeed (`https://in.indeed.com/`)
1. Keep the candidate's active resume on `https://profile.indeed.com/` (unless they uploaded a role-specific resume).
2. **Pace searches gently** (`iafilter=1` for "Easily apply", starting at `fromage=1` and expanding to `fromage=3` if `< 3` eligible matches) to avoid Cloudflare HTTP 429.
3. **CRITICAL CAPTCHA / Cloudflare Rule:** NEVER solve, click through, wait out, or bypass Cloudflare / CAPTCHA / "verify you are human" challenges. Stop immediately, ask the user to complete it in the open Indeed tab, and resume the same subagent via `send_message` once verified.
4. Verify all submitted applications on `https://myjobs.indeed.com/applied`.

### Step C — LinkedIn Jobs (`https://www.linkedin.com/jobs/`)
1. Filter by **Easy Apply** (`f_AL=true`) and **Past 24 hours** (`f_TPR=r86400`, or `r259200` on deeper sweep).
2. Keep pacing natural and **cap at ~6–8 Easy Apply submissions per session** to protect the account.
3. Stop immediately on any CAPTCHA, security verification, or unusual-activity banner.
4. Verify submissions on LinkedIn Job Tracker (`https://www.linkedin.com/jobs-tracker/` -> `Applied`).

---

## Phase 5: Account-Safe LinkedIn Recruiter / HR Outreach

Protect the candidate's LinkedIn account above all else:

1. **Strict Volume & Pacing Guardrails**:
   - Target **ONLY 1** region-relevant **HR / Recruiter / Talent Acquisition** person per newly applied company.
   - Cap at **3 new recruiter outreach actions per day** (view at most 1–2 candidate profiles per company, spaced naturally).
   - **STOP IMMEDIATELY** if LinkedIn displays any weekly invitation limit, CAPTCHA, security verification, or restriction warning.
2. **Check Previous Invitations First**:
   - Check `Notifications`, `Messaging`, and `https://www.linkedin.com/mynetwork/invitation-manager/sent/` to report whether any previously contacted recruiters accepted or replied.
3. **Outreach Priority Ladder (Zero Paid Upsells)**:
   - **Priority 1 — Free Direct Message:** If 1st-degree connected or Open Profile (free composer, NOT a Premium upsell), send a concise intro naming the role, platform applied on, experience, core stack, and notice period.
   - **Priority 2 — Connect + Personalized Note:** Trim strictly to **`<= 200 characters`** (LinkedIn's free account cap) while keeping role, platform, experience, stack, and notice period.
   - **Priority 3 — Plain Connect (Send without a note):** If LinkedIn reports `"You're out of free custom notes"`, dismiss the Premium modal and send 1 plain Connect request (and note any public HR email listed on their hiring posts for direct email follow-up).
4. Verify every invitation visually (`Pending` / `Manage invitations -> Sent`).

---

## Phase 6: Verification & Final Report

Inspect the host-verified screenshot(s) from `BROWSER_HOST_FACTS` and deliver a concise summary containing:
1. **Applied Jobs Table (per platform):** Company, Role, Location, Freshness, Experience, Salary, Primary Stack, Match Score, Verification Status (plus before/after applied counts).
2. **Notable Skipped Jobs:** Grouped concisely by exact reason (JD min exp > cap, wrong stack, external redirect, salary `<=` Current CTC, missing mandatory skill).
3. **Paused `In Progress` Forms (if any):** Exact missing screening fields so the user can reply once to finish them.
4. **LinkedIn HR Outreach Table:** Company, Recruiter Name + Profile URL, Title, Method Used, Verification Status, and any public HR email spotted.
