# Status

One-page card: read at the start of every session, update at the end. Older detail and the
full wording of shortened items: [history/](history/) (one file per month, newest first;
the 2026-11-25 trim kept the whole old card in history/2026-11.md).

_Last updated: 2026-11-25 (away run: keep-fixed list, watch mode, #163 sims, idea triage; game unchanged since 2026-10-31)_

## Now
- **Plan to the demo:** `docs/ROADMAP.md`, "Road to the demo": v0.0.24 to v0.0.29, then v1.0. Waiting on the owner: which art the demo uses (#167).
- **v0.0.23 is out** (2026-10-30, old saves work): waiting on the owner's spot check.
- **In master, not in a build yet:** the lunch rows (18 Pokémon); v0.0.24 fixes #113 #117 #119 #160. Still to do for v0.0.24: #137, #138 (held until the spot check notes).

## Waiting on the owner
- [ ] Spot check v0.0.23: `F:\ROM-DATABASE\ROMs\gba\RomhackDev\ResearchRed_v0.0.23 - what to check.txt`
- [ ] Balance: Pewter rematch with Elm and Jenny wins 8% at the cap (Lv 14), Brock 100%: tune it or keep it hard? (#162) New 2026-11-25: Delia's first battle wins 0% (Oak + Daisy 100%): lower her levels, or keep her as the optional hard one? (#163)
- [ ] Try the viewer and the hub's look, Today screen, Settings, desktop shortcut.
- [ ] The 3 questions at the end of `docs/ART_BIBLE.md`.
- [ ] Rework draft lines: Oak's grant / Lab Supplies, the lab's Oak rounds (#105), the aide's PC topic, Slowking's pages.
- [ ] Delete the stray top-level file `as the Reporter) | game |#`? Checked 2026-11-25: an old copy of CREDITS.md from 2026-10-21 (nothing in it that CREDITS.md lacks), not saved in git. Safe to delete; your OK first.
- [ ] Pick from the claude-setup ideas (GitHub settings 1-4, 6; accounts 7, 8, 11; bigger 13-17): `docs/ideas-from-claude-setup-2026-11-16.md`, top section.
- [ ] Read the theming suggestions draft (yes/no per line): `docs/drafts/theming-suggestions-2026-11-25.md`.
- [ ] Optional: phone emulator / real hardware (#16); workshop the report's playtest form.

## Next up
- **v0.0.24 Pallet and Daisy's house** (Gerald #113, the lunch rows), then a full playthrough round (due after v0.0.23).
- Later builds: v0.0.25 text and menus, v0.0.26 levels and balance, v0.0.27 moves and evolution, v0.0.28 battle pictures, v0.0.29 the lab's look. Then #142, #121, #114 and the rest of ROADMAP.md.
- 2026-11-25: added `tools/check-all.sh` (+ `tools/checks.txt`: rr_check.py, check_history.sh), template style, ~3 s full / under 1 s `--quick`; never builds the ROM. `check-projects` now finds it.
- Owner tasks: #129 credits list, #130 Oak's aides list. Tooling: smaller patch (#17), compare.py (#168).

## Asked for, not done yet
- [ ] **From claude-setup / Claude Hub (2026-12-19), owner, HIGH PRIORITY:** the hub is being overhauled so labs share their tools and lessons (each lab gets a `docs/HUB.md`, one studio-wide tool index that refreshes itself, studio-wide lessons lifted out of single-project memories). Once claude-setup says it is done: check in: read its STATUS/HISTORY for the new rules, follow them here, and list this project's tools and lessons that belong in a lab (or that a lab already has, so we stop duplicating).
- [ ] Unify testers (claude-setup 12-01): shared kit `~/studio/claude-setup/tools/testkit.py` (TEST-TOOLS.md top): use its `check`/`report` and `repeat` (flaky runs) in the tester. Light.
- [ ] Owner notes 2026-10-31, NOT filed yet (waiting for the owner's OK, then `owner-notes`): six notes (sprites, evolving, Master Balls).
- [x] Ideas from claude-setup 2026-11-16: sorted 2026-11-25 (top of `docs/ideas-from-claude-setup-2026-11-16.md`): 5, 10, 17 (half), 18 done; the rest need the owner (see Waiting).
- [x] Watch mode (owner 2026-11-02): done 2026-11-25. `smoke.py --window lab` plays scenes in a visible window at normal speed (Tab fast-forwards); docs/TESTING.md. Tested on breakfast (picture in the E: screenshots folder).
- [x] Lessons from mecha64 (2026-11-02): (1) safety check before saves: done (b172e6e25); (2) look at every picture before showing it: rule in CLAUDE.md + TESTING.md (2026-11-25); (3) stray file: see Waiting on the owner.
- [x] Visual theming overhaul (2026-10-30): already shipped in v0.0.23 (CHANGELOG, DESIGN "Interface look"). The suggestions you asked for (font colour, coloured-text rule for #161): draft `docs/drafts/theming-suggestions-2026-11-25.md`.
- [ ] Filed as issues, for later: #166 Pewter scene order (v0.0.28), #161 coloured text (v0.0.25, rule suggested in the theming draft), #164 Day Care and level caps, #165 trainer AI.
- [x] #163 measure the first fights: done 2026-11-25 (balance.py `oak`, `delia`; BALANCE.md). Lv 14 team, no badge: Oak + Daisy (Lv 10) won 50 of 50; Delia (Lv 14 double, Mimey's Confusion + Oddish's Mega Drain) won 0 of 50, all 6 of yours faint in ~8 turns. FireRed's Route 22 rival is 2 Pokémon at Lv 9, so Delia is far harder. Issue not updated (nothing sent online).

## Open threads
- Not played since the seating change: reaching lunch by saying yes outside the Center.
- Needs the owner's eyes: #20, #14, #37, #41. The League gate block has no automatic test (#2).
- Moment boards are a proof of concept; 13 "memory" rows in `docs/reference/kanto_anime.csv` to verify.
