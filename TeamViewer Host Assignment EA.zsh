#!/bin/zsh --no-rcs

####################################################################################################
#
# TeamViewer Host Assignment EA
#
####################################################################################################
#
# Description
#
#   Reports whether TeamViewer Host has been assigned to the ORG TeamViewer account by checking
#   for the Management ID assignment leaves behind. Returns Assigned, Not Assigned or Not Installed.
#
####################################################################################################
#
# HISTORY
#
#   Version 1.0.0, 12.17.2026, Mike Fredette (@beatlemike)
#
####################################################################################################

####################################################################################################
#
# Do The Thing
#
####################################################################################################

# Where TeamViewer Host lives
app_path="/Applications/TeamViewerHost.app"

# Where TeamViewer keeps its settings
prefs_path="/Library/Preferences/com.teamviewer.teamviewer.preferences.plist"

# Bail early if TeamViewer Host isn't there
if [[ ! -d "$app_path" ]]; then
    result="Not Installed"
else
    # Grab the Management ID that assignment leaves behind
    management_id=$(/usr/bin/defaults read "$prefs_path" ManagementId 2>/dev/null)

    # An ID means assignment stuck, no ID means it didn't
    if [[ -n "$management_id" ]]; then
        result="Assigned"
    else
        result="Not Assigned"
    fi
fi

####################################################################################################
#
# Exit
#
####################################################################################################

echo "<result>${result}</result>"
