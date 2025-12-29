#!/bin/bash  -x
#2025-10-01.Wed.08:35:25am:APK:SKK:GDS-#file:gds-pension-page-URL-load-firefox-librewolf-zen.sh
#----------------------------------------------------------------------------------------#

#----------------------------------------------------------------------------------------#
# to modify firefox, librewolf, zen  browser profile to read xml Toggle
#----------------------------------------------------------------------------------------#

#----------------------------------------------------------------------------------------#
FFP="/home/mint/.mozilla/firefox/j76fkyrk.default/prefs.js"
FFD="/home/mint/.mozilla/firefox/j76fkyrk.default/"
LWP="/home/mint/.librewolf/fr8wqhq3.default/prefs.js"
LWD="/home/mint/.librewolf/fr8wqhq3.default/"
ZNP="/home/mint/.zen/yjt82ppy.Default Profile/prefs.js"
ZND="/home/mint/.zen/yjt82ppy.Default Profile/"
#----------------------------------------------------------------------------------------#

#----------------------------------------------------------------------------------------#
if [ -d "$FFD" ]; then
		if  grep -q "security.ssl.require_safe_negotiation" "$FFP"; then
					sed -i '/security.ssl.require_safe_negotiation/d' "$FFP"
					notify-send "Pension-page-can-be-loaded in Firefox is removed"
			else
					sed -i '153i user_pref("security.ssl.require_safe_negotiation", false);' "$FFP"
					notify-send "Pension-page-can-be-loaded in Firefox is invoked"
		fi
	else
		notify-send "firefox is yet to be installed"
fi
#----------------------------------------------------------------------------------------#

#----------------------------------------------------------------------------------------#
if [ -d "$LWD" ]; then
		if  grep -q "security.ssl.require_safe_negotiation" "$LWP"; then
					sed -i '/security.ssl.require_safe_negotiation/d' "$LWP"
					notify-send "Pension-page-can-be-loaded in Librewolf is removed"
			else
					sed -i '153i user_pref("security.ssl.require_safe_negotiation", false);' "$LWP"
					notify-send "Pension-page-can-be-loaded in Librewolf is invoked"
		fi
	else
		notify-send "Librewolf is yet to be installed"
fi
#----------------------------------------------------------------------------------------#

#----------------------------------------------------------------------------------------#
if [ -d "$ZND" ]; then
		if  grep -q "security.ssl.require_safe_negotiation" "$ZNP"; then
					sed -i '/security.ssl.require_safe_negotiation/d' "$ZNP"
					notify-send "Pension-page-can-be-loaded in Zen is removed"
			else
					sed -i '153i user_pref("security.ssl.require_safe_negotiation", false);' "$ZNP"
					notify-send "Pension-page-can-be-loaded in Zen is invoked"
		fi
	else
		notify-send "Zen is yet to be installed"
fi
#----------------------------------------------------------------------------------------#

