# FaceTap — Setup Instructions

This is a complete, ready-to-build Xcode project: the 6 face images already
cropped and named, the Swift code with gestures wired up, and a working
`.xcodeproj` file. There are two ways to get an `.ipa` out of it.

## Option A — No Mac needed: build via GitHub Actions (recommended)

This repo includes `.github/workflows/build-ipa.yml`, which builds the app
on GitHub's free hosted macOS runners and hands you back an **unsigned**
`.ipa` as a downloadable artifact. You then sign it yourself (Sideloadly,
ldid, your own cert — whatever you already use).

1. Create a new **public or private GitHub repo** and push this entire
   folder to it (via GitHub's web "Add file → Upload files" works fine too,
   no git experience required — just drag the whole folder in).
2. Go to the repo's **Actions** tab. The workflow runs automatically on
   push. If it doesn't, click **"Build Unsigned IPA" → Run workflow**.
3. Wait for the green checkmark (a couple minutes).
4. Open the finished run → scroll to **Artifacts** → download
   `FaceTapApp-unsigned-ipa`. Unzip it and you've got
   `FaceTapApp-unsigned.ipa`.
5. Sign it with whatever tool you're already using (Sideloadly, AltStore,
   `ldid`, etc.) and install.

Note: this `.ipa` is deliberately **unsigned** — GitHub's runners have no
knowledge of your Apple ID or certificates, so signing has to happen on
your end, which is exactly the part you said you've got covered.

## Option B — Build locally in Xcode (if you have/can access a Mac)

1. Open `FaceTapApp/FaceTapApp.xcodeproj` in Xcode.
2. Plug in your iPhone, select it as the destination, hit **Run (▶)** —
   Xcode signs it with your free Apple ID and installs it directly.
3. For a standalone `.ipa` instead: **Product → Archive → Distribute App →
   Ad Hoc (or Development) → Export**.

## Behavior recap
- **Open app** → Face 1 (smile)
- **Hold down** → Face 3 (laugh) while held, reverts on release
- **Double tap** → Face 2 (angry)
- **Triple tap** → Face 5 (small sad)
- **Quadruple tap** → Face 6 (wink) — the last image
