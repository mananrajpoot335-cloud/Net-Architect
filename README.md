NetTopo Studio (upgraded, v2.2)

Run:
  Standalone: open NetTopo_Studio_Standalone.html (no server needed).
  With AI Architect: node server.js -> http://localhost:8787 (server.js and diagnose.js are unchanged).

v2.2: image import fixed for real-world diagrams (zones, gradient backgrounds, old exports); fully offline, never calls any AI API.
v2.1: import no longer freezes on large diagrams (progress shown, ~10x faster); redesigned device icons;
new default "Professional dark" background (+ "Light paper"); faster drawing of large topologies
(off-screen culling, simplified view when zoomed out); tidier tree layout for AI-generated topologies and Auto layout.

Privacy: with "Embed editable data" ticked (default) exported PNG/SVG/PDF carry the whole project
(notes, IPs, all properties). Untick it before sending files to clients.
