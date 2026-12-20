# Resume: Quest for Glory (CPU) and the PRAM load (RTC), 2026-12-19

Asked by the user on 2026-12-18: why Quest for Glory I hangs on `.143`, then
whether NVRAM settings are saved correctly, with leave to build and test.

## Fixed

1. **CPU, `c0afcce`**: `mem_issue`'s MOVE destination preselect ran for the
   read-after-store handoff with the retiring store's fields. After
   `MOVE <mem>,d8(An,Xn)` the next instruction's register operand came from
   the top nibble of the word behind it (`cmp.w 20(a3),d7 / bne.b` compared
   D6). Now skipped from `S_MWR`. Test `t_store_read_dreg`; the game's own
   routine (CODE 6, `$119e`) replayed in `tb_ap040_program` loops for ever on
   the old core and ends on the new one, in all three suite legs.
2. **PRAM, `b28e58f`**: the `.nvr` load lands while the machine is in reset,
   and `rtc3430042`'s odd-byte register was held clear by that reset: every
   odd PRAM byte lost when the load beats the 3 s backstop. `tb_rtc_pram`
   step 8: 257 mismatches before, 0 after.

CPU suite: 33 of 35 in each leg. `fpu` and `aux_copyout` fail the same way on
the old core: vasm is not on this box and GNU as stood in for it, so both
still need a run with vasm.

## Hardware (`.143`, seed 21 test build, copies of the disk and PRAM)

- Same save, same clicks on the magic-shop street: `20261002` crashed (PC
  running at `$02000000`; not the captured path-list signature), the fixed
  build passed that sequence and eight more walks.
- PRAM: loaded, saved and reloaded with every odd byte intact. Whether those
  loads hit the in-reset window was not measured; the bench covers that.
- The release gate ran on the later seed 33 build, below.

## Open

- **Character selection stalls** after the hero leaves the pedestal, on the
  old and fixed cores **and on QEMU's q800** with the same disk, with either
  sound driver line in `Resource.cfg`. Not specific to this core; cause unknown.
- GitHub issues (read 2026-12-19, nothing posted): #2 (32-bit setting lost on
  a core reload) fits the PRAM fix: the lost odd bytes break the XPRAM
  signature; not tried on 7.5.5. #3 (After Dark 3.0 DOS Shell, error 4 =
  zero divide, 68040 only) may be the CPU fix; no copy here to try. #5 (black
  screen) is the scaler fault, guard b5e79ee in this build, unproven. #1
  (1024p) needs the reporter's ini and monitor. #4 is a feature.
- Released as `releases/MacQuadra800_20261219.rbf` (the user heard the CD audio).

## 2026-12-19, later: area, a clean seed and the multi-screen test

Area, code only (50b2570, 73d33ff): 93 % to 90-91 %, 305 registers fewer, cycle
counts of 19 self-test programs equal to c0afcce. Seeds 38, 21 and 33 all
fitted; 33 is timing clean. On `.143`: town gate, two forest screens, the snow,
back to town, the guild hall street, the magic shop, out again, north, a goblin
battle (Mac ticks 60.2/s during and after it), restore, and a timed walk equal
to a fresh boot's. The speed-up and hang after a battle did not occur.

## Release gate on seed 33 (`2671c7d9`), 2026-12-19 07:25-07:44, on copies of the disks

- Mac OS 8.1: Finder within 60 s of the load; mouse and keyboard; idle 181 s at
  60.15 ticks/s; Special, Shut Down to the safe screen (`mac_shutdown.sh` rc 0).
- CD (ToneTest.cue): "Audio CD 1" mounts; 01 to 20 over 20 s of wall time, Pause
  held 26, Resume to 32, Stop to 00:00; the .bin read at 176 KB/s. Heard by the user.
- A/UX 3.1, 32 MB: Finder by 100 s, no "unreadable" dialog, CommandShell
  (`uname`, `df`, `bc -l`), guest clock 89 s over 89 s, `shutdown -h now` to
  "You may now switch off" between +104 and +121 s.
