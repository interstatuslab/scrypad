# ScryPad: done checklist

Ready to ship means every box here is ticked. It doesn't have to feel perfect.
If a box is wrong for this change, say so and skip it. If it's wrong for the app, edit this list.

## It works
- [ ] `npm run build` passes (and `npm run build:itch` for an itch release)
- [ ] Editing on either side updates the other
- [ ] Open a file, change it, Ctrl+S saves it back
- [ ] The library injector adds to `<head>` correctly

## It looks right
- [ ] Checked at desktop (1440) and phone (390) widths
- [ ] Colors, fonts and radii come from this app's tokens
- [ ] No dots, spots or clusters of circles in any art or pattern

## The words
- [ ] Title Case headings and buttons, no trailing periods, American spelling
- [ ] `scripts/slop-check.sh` is clean, or each hit has a reason

## Safe and tidy
- [ ] No keys, passwords or real personal data in the commit
- [ ] No test was edited, skipped or loosened to make it pass
- [ ] The README still says what this is and how to run it

## Going live
- [ ] Graves said yes before it went to `main` (pushing deploys)
