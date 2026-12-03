
 // Box.asm
 // Roll No. 2501730104, K = 4
 // Starting row = 8, column = 8
 // Starting address = 16648
 // Height = 20 rows
 // Width = 16 pixels

(MAIN_LOOP)
    @KBD
    D=M
    @PRESSED
    D;JNE

    @color
    M=0
    @DRAW
    0;JMP

(PRESSED)
    @color
    M=-1

(DRAW)
    // Starting screen address
    @16648
    D=A
    @addr
    M=D

    // Height = 20 rows
    @20
    D=A
    @rows
    M=D

(ROW_LOOP)
    // Width = 1 word = 16 pixels
    @1
    D=A
    @cols
    M=D

    @addr
    D=M
    @p
    M=D

(COL_LOOP)
    @color
    D=M
    @p
    A=M
    M=D

    @p
    M=M+1

    @cols
    MD=M-1
    @COL_LOOP
    D;JGT

    // Next screen row
    @addr
    D=M
    @32
    D=D+A
    @addr
    M=D

    @rows
    MD=M-1
    @ROW_LOOP
    D;JGT

    @MAIN_LOOP
    0;JMP
