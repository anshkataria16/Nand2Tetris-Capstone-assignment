// Box.asm  -  Roll no 2501360005, K = 05
//   start row   = K                  = 5
//   height      = 20 rows            (rows 5 .. 24)
//   width       = 16*((K mod 4)+1)   = 16*2 = 32 pixels = 2 words
//   start addr  = SCREEN + 32*5      = 16384 + 160 = 16544
//
// While any key is pressed -> black box.  No key -> box is white (disappears).

(MAIN)
    @KBD
    D=M
    @BLACK
    D;JNE           // key pressed -> go to BLACK

    @color
    M=0             // no key -> colour = white (0)
    @DRAW
    0;JMP

(BLACK)
    @color
    M=-1            // key -> colour = black (all 16 bits = 1)

(DRAW)
    @16544          // address of row 5, column 0
    D=A
    @addr
    M=D             // addr = first word of current row

    @20
    D=A
    @rows
    M=D             // rows = 20 rows still to draw

(ROWLOOP)
    @2
    D=A
    @cols
    M=D             // cols = 2 words per row

    @addr
    D=M
    @p
    M=D             // p = pointer to current word

(COLLOOP)
    @color
    D=M
    @p
    A=M
    M=D             // RAM[p] = colour

    @p
    M=M+1           // next word in this row

    @cols
    MD=M-1          // cols--
    @COLLOOP
    D;JGT           // more words in this row?

    @32
    D=A
    @addr
    M=D+M           // addr += 32  (next screen row)

    @rows
    MD=M-1          // rows--
    @ROWLOOP
    D;JGT           // more rows?

    @MAIN
    0;JMP           // check keyboard again
