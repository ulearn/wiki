hub.ulearnschool.com/wiki/... only serves whatever was last exported into /home/hub/public_html/wiki. The fast-feedback loop is <ins>local</ins> (npm run dev), because Passenger only serves static output—it won’t hot-reload. So the normal cycle is:

SSH in, source /home/hub/nodevenv/public_html/wiki/20/bin/activate && cd /home/hub/public_html/wiki/app
Run npm run dev
SSH tunnel port 3000 to your workstation (e.g. ssh -L 3000:localhost:3000 hub@server) and browse http://localhost:3000/wiki. That’s where you see instant updates.
Once you’re happy, stop the dev server, run the production build, and deploy so hub.ulearnschool.com/wiki/... reflects the changes.
If tunneling is a pain, you could run the dev server on a different port and temporarily open it, but tunneling is the typical secure approach.

Workflow for new pages / deploying:

Create or sync content – drop a Markdown file under Docs/GoogleSite/.../index.md (or let the AI run scripts/sync-from-docs.sh, which copies those files into app/pages/.../index.mdx). The folder path determines the URL (app/pages/process/financial/new-page/index.mdx → /wiki/process/financial/new-page/).
Update navigation – add the new slug to the appropriate _meta.js so it shows up in the sidebar (e.g., app/pages/process/financial/_meta.js).
Preview quickly – run npm run dev (with the venv activated) and tunnel port 3000 so you can browse the new page at http://localhost:3000/wiki/....
Publish – stop the dev server, run npm run build (still in /home/hub/public_html/wiki/app), then run ../scripts/build-and-deploy.sh. That copies app/out/ into the Passenger root so hub.ulearnschool.com/wiki/... serves the updated static files.
Repeat – any future edits follow the same pattern; the AI can automate steps 1–4 as long as it activates the venv and knows when to run dev vs. build.
That’s the whole Next workflow: edit MDX (or sync from Docs), tweak _meta, preview via npm run dev, then run the build/export only when you’re ready to update the live site.