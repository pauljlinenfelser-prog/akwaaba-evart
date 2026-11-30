AKWAABA FROM EVART - video greetings wall for Gracen and Lilly's trip to Accra

index.html      current version (open it in a browser)
assets\         the Ghana 2027 artwork
versions\       full copy of every version (v1 = design, wall, record page, QR card; v2 = + share buttons; v3 = + language buttons; v4 = + Psalm 133:1 in each language; v5 = + replies from Ghana; v6 = Twi/Ga/Ewe trimmed to verified text only; v7 = + Xender and SHAREit buttons; v8 = QR code points to the live site; v9 = greetings save online (Supabase) + approval page; v10 = whole app translates with the language buttons - Twi/Ga/Ewe beyond the verse are DRAFTS to be checked by a native speaker; v11 = approval page Delete asks on the page instead of a pop-up; v12 = wall and approval page install on phones as apps)
ROLLBACK.bat    double-click, type a version (e.g. v1) to restore it

Live site: https://pauljlinenfelser-prog.github.io/akwaaba-evart/

manifest.webmanifest, approve.webmanifest, sw.js, assets\icon-*.png   let phones install the wall and the approval page as apps
approve.html     your approval page: sign in, then Approve / Take off wall / Delete
                 live: https://pauljlinenfelser-prog.github.io/akwaaba-evart/approve.html
supabase-setup.sql  run once in Supabase SQL Editor (tables, video storage, security rules)

New greetings and replies are saved online but stay hidden until approved.
Videos up to 50 MB each; the free Supabase plan holds about 1 GB in total.
After ROLLBACK, the live site only changes once the files are pushed to GitHub again.
