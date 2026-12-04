AKWAABA FROM EVART - video greetings wall for Gracen and Lilly's trip to Accra

index.html      current version (open it in a browser)
assets\         our own artwork "Greetings from Michigan to Ghana 2027" (artwork-original.png = full size) + app icons
versions\       (on this PC only, not on GitHub) full copy of every version (v1 = design, wall, record page, QR card; v2 = + share buttons; v3 = + language buttons; v4 = + Psalm 133:1 in each language; v5 = + replies from Ghana; v6 = Twi/Ga/Ewe trimmed to verified text only; v7 = + Xender and SHAREit buttons; v8 = QR code points to the live site; v9 = greetings save online (Supabase) + approval page; v10 = whole app translates with the language buttons - Twi/Ga/Ewe beyond the verse are DRAFTS to be checked by a native speaker; v11 = approval page Delete asks on the page instead of a pop-up; v12 = wall and approval page install on phones as apps; v13 = video-space meter on approval page + automatic check every 3 days; v14 = our own artwork replaces the jw.org convention artwork, which is no longer published; v15 = "Welcome to Evart, Michigan!" at the top of the wall: hand-to-map flight video, distance/time/weather, and "More about Evart and Michigan", in all five languages; v16 = the Evart welcome, video and facts now open from a "Where are we from?" button, and the "More apps" button shows its right name again)
ROLLBACK.bat    double-click, type a version (e.g. v1) to restore it

Live site: https://pauljlinenfelser-prog.github.io/akwaaba-evart/

manifest.webmanifest, approve.webmanifest, sw.js, assets\icon-*.png   let phones install the wall and the approval page as apps
approve.html     your approval page: sign in, then Approve / Take off wall / Delete
                 live: https://pauljlinenfelser-prog.github.io/akwaaba-evart/approve.html
assets\evart-flight.mp4  the hand-to-map flight video, inside the "Where are we from?" button (plays, muted, when it is opened)
WELCOME VIDEO from Gracen and Lilly: put the file in assets\ (e.g. welcome.mp4, under about 20 MB), then in index.html
                 set  welcomeVideo: "assets/welcome.mp4"  near the top (CONFIG). Until then that space stays hidden.
preview\         review pages, on this PC only (not on GitHub)
supabase-setup.sql  run once in Supabase SQL Editor (tables, video storage, security rules)

New greetings and replies are saved online but stay hidden until approved.
Videos up to 50 MB each; the free Supabase plan holds about 1 GB in total.
After ROLLBACK, the live site only changes once the files are pushed to GitHub again.
NOTE: v1-v13 contain the jw.org convention artwork (assets\ghana2027.jpg). Do not put those versions
back online: jw.org's terms do not allow posting its artwork on websites or in apps.

AUTOMATIC CHECK (.github\workflows\keepalive.yml)
Every 3 days GitHub visits the database so the free Supabase project never pauses, and checks the video space.
If space reaches 75% or the database does not answer, the check fails and GitHub emails you.
See it at: https://github.com/pauljlinenfelser-prog/akwaaba-evart/actions
If you upgrade Supabase to Pro (100 GB), change PLAN_MB to 102400 in keepalive.yml AND PLAN_MB in approve.html.
