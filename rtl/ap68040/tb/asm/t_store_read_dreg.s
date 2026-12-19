; The destination register of an instruction whose memory source read is
; issued at the acknowledge of the store before it (the read-after-store
; handoff).  After a MOVE <mem>,d8(An,Xn) the issue took the word BEHIND the
; next instruction for that MOVE's extension word and selected the register
; its top nibble names, so "move.w (a0),2(a4,d1.l) / cmp.w 20(a3),d7 / bne.b"
; compared D6.  Quest for Glory's path finder looped for ever on it
; (2026-12-18).  Each case is followed by "moveq #0,d3" ($7600: top nibble 7,
; bit 8 clear), so the fault uses D7, which holds a different value.
; Four passes: the handoff needs the caches warm.
    org 0
    dc.l $3400,start
    dcb.l 254,fail
    org $400
start:
    move.l #$80008000,d0
    movec d0,cacr
    lea ($4000).l,a0
    lea ($4100).l,a3
    lea ($4200).l,a4
    move.l #$12345678,(a0)
    move.l #$000f0003,(a3)
    move.l #$000f0003,20(a3)
    move.w #3,-2(a3)
    move.l #$000f0003,(a3)
    moveq #4,d1
    moveq #3,d6
pass:
; case 1: add.l (a3),d2
    move.w #1,($f100).l
    lea ($4100).l,a3
    move.l #$10,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    add.l (a3),d2
    moveq #0,d3
    cmpi.l #$f0013,d2
    bne fail
; case 2: sub.l (a3),d2
    move.w #2,($f100).l
    lea ($4100).l,a3
    move.l #$100000,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    sub.l (a3),d2
    moveq #0,d3
    cmpi.l #$fffd,d2
    bne fail
; case 3: and.l (a3),d2
    move.w #3,($f100).l
    lea ($4100).l,a3
    move.l #$ffffff03,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    and.l (a3),d2
    moveq #0,d3
    cmpi.l #$f0003,d2
    bne fail
; case 4: or.w (a3),d2
    move.w #4,($f100).l
    lea ($4100).l,a3
    move.l #$12340100,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    or.w (a3),d2
    moveq #0,d3
    cmpi.l #$1234010f,d2
    bne fail
; case 5: add.w (a3),d2
    move.w #5,($f100).l
    lea ($4100).l,a3
    move.l #$12340001,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    add.w (a3),d2
    moveq #0,d3
    cmpi.l #$12340010,d2
    bne fail
; case 6: adda.l (a3),a2
    move.w #6,($f100).l
    lea ($4100).l,a3
    move.l #$1000,a2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    adda.l (a3),a2
    moveq #0,d3
    cmpa.l #$f1003,a2
    bne fail
; case 7: add.l 20(a3),d2
    move.w #7,($f100).l
    lea ($4100).l,a3
    move.l #$10,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    add.l 20(a3),d2
    moveq #0,d3
    cmpi.l #$f0013,d2
    bne fail
; case 8: sub.l 20(a3),d2
    move.w #8,($f100).l
    lea ($4100).l,a3
    move.l #$100000,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    sub.l 20(a3),d2
    moveq #0,d3
    cmpi.l #$fffd,d2
    bne fail
; case 9: and.l 20(a3),d2
    move.w #9,($f100).l
    lea ($4100).l,a3
    move.l #$ffffff03,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    and.l 20(a3),d2
    moveq #0,d3
    cmpi.l #$f0003,d2
    bne fail
; case 10: or.w 20(a3),d2
    move.w #10,($f100).l
    lea ($4100).l,a3
    move.l #$12340100,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    or.w 20(a3),d2
    moveq #0,d3
    cmpi.l #$1234010f,d2
    bne fail
; case 11: add.w 20(a3),d2
    move.w #11,($f100).l
    lea ($4100).l,a3
    move.l #$12340001,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    add.w 20(a3),d2
    moveq #0,d3
    cmpi.l #$12340010,d2
    bne fail
; case 12: adda.l 20(a3),a2
    move.w #12,($f100).l
    lea ($4100).l,a3
    move.l #$1000,a2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    adda.l 20(a3),a2
    moveq #0,d3
    cmpa.l #$f1003,a2
    bne fail
; case 13: add.l (a3)+,d2
    move.w #13,($f100).l
    lea ($4100).l,a3
    move.l #$10,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    add.l (a3)+,d2
    moveq #0,d3
    cmpi.l #$f0013,d2
    bne fail
; case 14: sub.w (a3)+,d2
    move.w #14,($f100).l
    lea ($4100).l,a3
    move.l #$12340020,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    sub.w (a3)+,d2
    moveq #0,d3
    cmpi.l #$12340011,d2
    bne fail
; case 15: add.w -(a3),d2
    move.w #15,($f100).l
    lea ($4100).l,a3
    move.l #$12340001,d2
    move.l #$55555555,d7
    move.w (a0),2(a4,d1.l)
    add.w -(a3),d2
    moveq #0,d3
    cmpi.l #$12340004,d2
    bne fail
; case 16: cmp.w (a3),d2 / bne.b, equal (the $66xx word names D6)
    move.w #16,($f100).l
    lea ($4100).l,a3
    moveq #15,d2
    move.w (a0),2(a4,d1.l)
    cmp.w (a3),d2
    bne.b cf0
    move.w (a0),2(a4,d1.l)
    cmp.l (a3),d2
    beq.b cf0
    bra.b cp0
cf0: bra fail
cp0:
; case 17: cmp.w 20(a3),d2 / bne.b, equal (the $66xx word names D6)
    move.w #17,($f100).l
    lea ($4100).l,a3
    moveq #15,d2
    move.w (a0),2(a4,d1.l)
    cmp.w 20(a3),d2
    bne.b cf1
    move.w (a0),2(a4,d1.l)
    cmp.l 20(a3),d2
    beq.b cf1
    bra.b cp1
cf1: bra fail
cp1:
    dbra d6,pass
    move.w #$600d,($f102).l
    stop #$2700
fail:
    move.w #$bad0,($f102).l
    stop #$2700
