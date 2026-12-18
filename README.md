<img src="TeamViewer%20Host%20Assignment%20EA%20Icon.png" alt="TeamViewer Host Assignment EA" width="128">

# TeamViewer Host Assignment EA
![platform][platform-Jamf-shield] ![language][language-zshell-shield]

**macOS** extension attribute for use in **Jamf** that reports whether TeamViewer Host has been assigned to your TeamViewer account.

---

## Overview

| Extension Attribute | Detects TeamViewer Host | Confirms Assignment | Shows Assignment ID |
|---------------------|-------------------------|---------------------|---------------------|
| [TeamViewer Host Assignment EA](TeamViewer%20Host%20Assignment%20EA.zsh) | ✅ | ✅ | ❌ |

---

## Table of Contents

- [What It Does](#what-it-does)
- [Where It Looks](#where-it-looks)
- [How It Works](#how-it-works)
- [Usage](#usage)
- [Notes for Developers](#notes-for-developers)

---

## What It Does

- Checks if TeamViewer Host is installed
- Reads the Management ID TeamViewer saves after a successful assignment
- Reports `Assigned`, `Not Assigned` or `Not Installed` to Jamf

---

## Where It Looks

**TeamViewer Host app:**
```
/Applications/TeamViewerHost.app
```

**System-level paths:**
- `/Library/Preferences/com.teamviewer.teamviewer.preferences.plist` (`ManagementId` key)

---

## How It Works

1. **Check for TeamViewer Host**
   - If `TeamViewerHost.app` isn't in `/Applications`, reports `Not Installed`

2. **Read the Management ID**
   - Pulls the `ManagementId` key from TeamViewer's preferences with `defaults read`

3. **Report the result**
   - An ID means the assignment took and reports `Assigned`
   - No ID reports `Not Assigned`

---

## Usage

Intended to be deployed as a Jamf extension attribute:

- Runs as root during inventory update
- Set the Input Type to Script and the Data Type to String
- Use `Not Assigned` as a Smart Group criteria to find Mac computers where the assignment policy didn't take

---

## Notes for Developers

- The assignment ID itself isn't saved on the Mac computer, so the EA can only confirm an assignment happened, not which ID was used
- The Management ID is written once `TeamViewer_Assignment -assignment_id` succeeds
- The `com.TeamViewer.ConfigurationId` attribute on the app is only set by custom `idc` installer packages, which this setup doesn't use, so don't check for it
- Treat the assignment ID like a password, keep it in the Jamf policy parameter and out of scripts and READMEs

[platform-Jamf-shield]: https://img.shields.io/badge/platform-Jamf-blue
[language-zshell-shield]: https://img.shields.io/badge/language-zshell-green
