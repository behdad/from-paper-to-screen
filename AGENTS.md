# Presentation maintenance

Build the presentation with `make`; the output is `from-paper-to-screen.pdf`.
Track the PDF, Typst source, Makefile, required assets/fonts, and credits.
Keep speaker notes, working research notes, and previews untracked.

Whenever the PDF changes, also copy it to
`/home/behdad/bu/doc/from-paper-to-screen.pdf` and commit that update in
`/home/behdad/bu` (the behdad.org repository). Keep the presentation entry
in `doc/index.html` in reverse chronological order under its year.

For deployment, `bu` in that repository is the user's shell alias:
`git puff && ssh behdad "cd d && git pull"`.

For small follow-up slide edits, amend the latest presentation commit and push
`main` with `--force-with-lease`. Run `git gc` after finishing the edits.
The website retains normal commits so its `git pull` deployment can advance.

The presentation repository was squashed to one commit at the user's request
so clones do not download historical PDF revisions. Keep this single-commit
history by amending it for subsequent updates and using --force-with-lease.

Deployment hold: do not push either repository or run `bu` until the user
says we are done or explicitly requests deployment. Continue building,
syncing the local website PDF, and committing local updates.
