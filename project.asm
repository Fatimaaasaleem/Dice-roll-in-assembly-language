.model small
.stack 100h

.data

rectX DW ?
rectY DW ?
rectW DW ?
rectH DW ?
rectColor DB ?

xCoord DW ?
yCoord DW ?

title1 DB 'DICE ROLL',0
title2 DB 'CHALLENGE',0

option1 DB 'START GAME',0
option2 DB 'INSTRUCTIONS',0
option3 DB 'EXIT',0

playerMsg DB 'PLAYER',0
computerMsg DB 'COMPUTER',0
rollMsg DB 'PRESS SPACE',0
instructionsMsg DB 'HOW TO PLAY',0
instruction1 DB 'UP DOWN MOVE',0
instruction2 DB 'ENTER SELECT',0
instruction3 DB 'SPACE ROLLS',0
instruction4 DB 'FIVE ROUNDS',0
instruction5 DB 'HIGHER DICE WINS',0
instruction6 DB 'R RESTART ESC MENU',0

roundMsg DB 'ROUND 1',0
playerScoreMsg DB 'P 0',0
computerScoreMsg DB 'C 0',0
resultMsg DB 20 DUP(0)

finalTitle DB 'GAME OVER',0
finalPlayerWins DB 'PLAYER WINS',0
finalComputerWins DB 'COMPUTER WINS',0
finalDraw DB 'DRAW',0
restartMsg DB 'R RESTART',0
menuMsg DB 'ESC MENU',0

textX DW ?
textY DW ?
textColor DB ?
titleColor DB ?

stringPtr DW ?
fontPtr DW ?

baseX DW ?
baseY DW ?

passIndex DB ?
passColor DB ?

rowIndex DB ?
colIndex DB ?
rowBits DB ?
pixelMask DB ?

pixelX DW ?
pixelY DW ?

selectedOption DB 0

buttonY DW ?
buttonTextX DW ?
buttonOption DB ?
buttonString DW ?

; DICE VARIABLES

randomSeed DW ?

playerDice DB ?
computerDice DB ?

diceX DW ?
diceY DW ?
diceValue DB ?

pipX DW ?
pipY DW ?

; GAME VARIABLES

roundNumber DB ?
playerScore DB ?
computerScore DB ?
gameOver DB ?

; 5 X 7 PIXEL FONT

FONT DB 14,17,17,31,17,17,17
     DB 30,17,17,30,17,17,30
     DB 14,17,16,16,16,17,14
     DB 30,17,17,17,17,17,30
     DB 31,16,16,30,16,16,31
     DB 31,16,16,30,16,16,16
     DB 14,17,16,23,17,17,15
     DB 17,17,17,31,17,17,17
     DB 14,4,4,4,4,4,14
     DB 7,2,2,2,18,18,12
     DB 17,18,20,24,20,18,17
     DB 16,16,16,16,16,16,31
     DB 17,27,21,21,17,17,17
     DB 17,25,21,19,17,17,17
     DB 14,17,17,17,17,17,14
     DB 30,17,17,30,16,16,16
     DB 14,17,17,17,21,18,13
     DB 30,17,17,30,20,18,17
     DB 15,16,16,14,1,1,30
     DB 31,4,4,4,4,4,4
     DB 17,17,17,17,17,17,14
     DB 17,17,17,17,17,10,4
     DB 17,17,17,21,21,21,10
     DB 17,17,10,4,10,17,17
     DB 17,17,10,4,4,4,4
     DB 31,1,2,4,8,16,31

; DIGITS 0 TO 9

     DB 14,17,19,21,25,17,14
     DB 4,12,4,4,4,4,14
     DB 14,17,1,2,4,8,31
     DB 30,1,1,14,1,1,30
     DB 2,6,10,18,31,2,2
     DB 31,16,16,30,1,1,30
     DB 14,16,16,30,17,17,14
     DB 31,1,2,4,8,8,8
     DB 14,17,17,14,17,17,14
     DB 14,17,17,15,1,1,14

.code

main PROC

    mov ax, @data
    mov ds, ax

    ; INITIALIZE RANDOM SEED

    mov ah, 00h
    int 1Ah

    mov randomSeed, dx

    cmp dx, 0
    jne SEED_READY

    mov randomSeed, 1

SEED_READY:

    ; GRAPHICS MODE

    mov ax, 0013h
    int 10h

    ; STAR BACKGROUND

    mov rectColor, 15

    mov rectX, 25
    mov rectY, 20
    mov rectW, 2
    mov rectH, 2
    call DRAW_RECT

    mov rectX, 80
    mov rectY, 45
    call DRAW_RECT

    mov rectX, 150
    mov rectY, 25
    call DRAW_RECT

    mov rectX, 270
    mov rectY, 35
    call DRAW_RECT

    mov rectX, 220
    mov rectY, 80
    call DRAW_RECT

    mov rectX, 45
    mov rectY, 115
    call DRAW_RECT

    mov rectX, 290
    mov rectY, 140
    call DRAW_RECT

    mov rectX, 120
    mov rectY, 165
    call DRAW_RECT

    mov rectX, 180
    mov rectY, 130
    call DRAW_RECT

    ; CYAN STARS

    mov rectColor, 11

    mov rectX, 55
    mov rectY, 65
    mov rectW, 3
    mov rectH, 3
    call DRAW_RECT

    mov rectX, 250
    mov rectY, 110
    call DRAW_RECT

    mov rectX, 100
    mov rectY, 145
    call DRAW_RECT

    ; PINK STARS

    mov rectColor, 13

    mov rectX, 200
    mov rectY, 35
    call DRAW_RECT

    mov rectX, 30
    mov rectY, 160
    call DRAW_RECT

    ; YELLOW SPARKLES

    mov rectColor, 14

    mov rectX, 160
    mov rectY, 45
    mov rectW, 2
    mov rectH, 12
    call DRAW_RECT

    mov rectX, 155
    mov rectY, 50
    mov rectW, 12
    mov rectH, 2
    call DRAW_RECT

    mov rectX, 280
    mov rectY, 75
    mov rectW, 2
    mov rectH, 12
    call DRAW_RECT

    mov rectX, 275
    mov rectY, 80
    mov rectW, 12
    mov rectH, 2
    call DRAW_RECT

    ; CONSOLE BODY

    mov rectX, 48
    mov rectY, 35
    mov rectW, 224
    mov rectH, 135
    mov rectColor, 5
    call DRAW_RECT

    mov rectX, 53
    mov rectY, 39
    mov rectW, 214
    mov rectH, 127
    mov rectColor, 13
    call DRAW_RECT

    mov rectX, 58
    mov rectY, 43
    mov rectW, 204
    mov rectH, 4
    mov rectColor, 15
    call DRAW_RECT

    ; DISPLAY

    mov rectX, 73
    mov rectY, 52
    mov rectW, 174
    mov rectH, 78
    mov rectColor, 5
    call DRAW_RECT

    mov rectX, 78
    mov rectY, 57
    mov rectW, 164
    mov rectH, 68
    mov rectColor, 13
    call DRAW_RECT

    mov rectX, 85
    mov rectY, 64
    mov rectW, 150
    mov rectH, 60
    mov rectColor, 11
    call DRAW_RECT

    mov rectX, 90
    mov rectY, 68
    mov rectW, 140
    mov rectH, 3
    mov rectColor, 15
    call DRAW_RECT

    ; CONTROL PANEL

    mov rectX, 60
    mov rectY, 136
    mov rectW, 200
    mov rectH, 24
    mov rectColor, 5
    call DRAW_RECT

    mov rectX, 64
    mov rectY, 138
    mov rectW, 192
    mov rectH, 18
    mov rectColor, 13
    call DRAW_RECT

    ; D-PAD

    mov rectX, 88
    mov rectY, 139
    mov rectW, 9
    mov rectH, 20
    mov rectColor, 5
    call DRAW_RECT

    mov rectX, 82
    mov rectY, 145
    mov rectW, 21
    mov rectH, 9
    call DRAW_RECT

    ; ACTION BUTTONS

    mov rectX, 215
    mov rectY, 140
    mov rectW, 12
    mov rectH, 12
    call DRAW_RECT

    mov rectX, 232
    mov rectY, 147
    mov rectW, 12
    mov rectH, 12
    call DRAW_RECT

    ; BOTTOM HIGHLIGHT

    mov rectX, 75
    mov rectY, 164
    mov rectW, 170
    mov rectH, 3
    mov rectColor, 15
    call DRAW_RECT

    ; DICE ROLL TITLE

    mov titleColor, 13

    mov textX, 106
    mov textY, 65
    mov si, OFFSET title1
    call DRAW_TEXT_BIG

    ; CHALLENGE TITLE

    mov titleColor, 14

    mov textX, 106
    mov textY, 81
    mov si, OFFSET title2
    call DRAW_TEXT_BIG

    ; TITLE SEPARATOR

    mov rectX, 105
    mov rectY, 98
    mov rectW, 110
    mov rectH, 2
    mov rectColor, 5
    call DRAW_RECT

    ; INITIAL MENU

    mov selectedOption, 0
    call DRAW_MENU

    ; KEYBOARD MENU LOOP

MENU_LOOP:

    mov ah, 00h
    int 16h

    cmp ah, 48h
    je MOVE_UP

    cmp ah, 50h
    je MOVE_DOWN

    cmp al, 0Dh
    je SELECT_OPTION

    jmp MENU_LOOP

MOVE_UP:

    cmp selectedOption, 0
    jne UP_NORMAL

    mov selectedOption, 2
    jmp REDRAW_MENU

UP_NORMAL:

    dec selectedOption
    jmp REDRAW_MENU

MOVE_DOWN:

    cmp selectedOption, 2
    jne DOWN_NORMAL

    mov selectedOption, 0
    jmp REDRAW_MENU

DOWN_NORMAL:

    inc selectedOption

REDRAW_MENU:

    call DRAW_MENU
    jmp MENU_LOOP
SELECT_OPTION:

    cmp selectedOption, 0
    je START_GAME

    cmp selectedOption, 1
    je SHOW_INSTRUCTIONS

    jmp EXIT_GAME

START_GAME:

    call GAME_SCREEN
    call DRAW_MENU
    jmp MENU_LOOP

SHOW_INSTRUCTIONS:

    call INSTRUCTIONS_SCREEN
    call DRAW_MENU
    jmp MENU_LOOP

EXIT_GAME:

    mov ax, 0003h
    int 10h

    mov ax, 4C00h
    int 21h

main ENDP


; DRAW RECTANGLE

DRAW_RECT PROC

    mov ax, rectY
    mov yCoord, ax

RECT_Y:

    mov ax, rectX
    mov xCoord, ax

RECT_X:

    mov ah, 0Ch
    mov al, rectColor
    mov bh, 00h
    mov cx, xCoord
    mov dx, yCoord
    int 10h

    inc xCoord

    mov ax, rectX
    add ax, rectW
    cmp xCoord, ax
    jb RECT_X

    inc yCoord

    mov ax, rectY
    add ax, rectH
    cmp yCoord, ax
    jb RECT_Y

    ret

DRAW_RECT ENDP


; DRAW LARGE TITLE

DRAW_TEXT_BIG PROC

    mov ax, textX
    mov baseX, ax

    mov ax, textY
    mov baseY, ax

    mov stringPtr, si
    mov passIndex, 0

BIG_PASS:

    mov ax, stringPtr
    mov fontPtr, ax

    mov ax, baseX
    mov textX, ax

    mov ax, baseY
    mov textY, ax

    cmp passIndex, 0
    jne BIG_FILL

    mov passColor, 5
    jmp BIG_START

BIG_FILL:

    mov al, titleColor
    mov passColor, al

BIG_START:

BIG_NEXT_CHAR:

    mov si, fontPtr
    mov al, [si]

    cmp al, 0
    je BIG_PASS_DONE

    inc fontPtr

    cmp al, ' '
    je BIG_SPACE

    sub al, 'A'

    xor ah, ah
    mov bl, 7
    mul bl

    mov si, OFFSET FONT
    add si, ax

    mov rowIndex, 0

BIG_ROW:

    mov al, [si]
    mov rowBits, al

    mov colIndex, 0
    mov pixelMask, 16

BIG_COL:

    mov al, rowBits
    and al, pixelMask

    jz BIG_SKIP

    mov ax, textX
    xor bx, bx
    mov bl, colIndex
    shl bx, 1
    add ax, bx

    cmp passIndex, 0
    jne BIG_X_FILL

    dec ax

BIG_X_FILL:

    mov rectX, ax

    mov ax, textY
    xor bx, bx
    mov bl, rowIndex
    shl bx, 1
    add ax, bx

    cmp passIndex, 0
    jne BIG_Y_FILL

    dec ax

BIG_Y_FILL:

    mov rectY, ax

    cmp passIndex, 0
    jne BIG_NORMAL_SIZE

    mov rectW, 4
    mov rectH, 4
    jmp BIG_DRAW

BIG_NORMAL_SIZE:

    mov rectW, 2
    mov rectH, 2

BIG_DRAW:

    mov al, passColor
    mov rectColor, al

    call DRAW_RECT

BIG_SKIP:

    shr pixelMask, 1

    inc colIndex
    cmp colIndex, 5
    jne BIG_COL

    inc si
    inc rowIndex

    cmp rowIndex, 7
    jne BIG_ROW

    add textX, 12
    jmp BIG_NEXT_CHAR

BIG_SPACE:

    add textX, 12
    jmp BIG_NEXT_CHAR

BIG_PASS_DONE:

    inc passIndex
    cmp passIndex, 2
    jne BIG_PASS

    ret

DRAW_TEXT_BIG ENDP


; DRAW MENU

DRAW_MENU PROC

    mov buttonOption, 0
    mov buttonY, 101
    mov buttonTextX, 130
    mov buttonString, OFFSET option1
    call DRAW_BUTTON

    mov buttonOption, 1
    mov buttonY, 110
    mov buttonTextX, 124
    mov buttonString, OFFSET option2
    call DRAW_BUTTON

    mov buttonOption, 2
    mov buttonY, 119
    mov buttonTextX, 148
    mov buttonString, OFFSET option3
    call DRAW_BUTTON

    ret

DRAW_MENU ENDP


; DRAW ONE MENU BUTTON

DRAW_BUTTON PROC

    mov rectX, 101

    mov ax, buttonY
    dec ax
    mov rectY, ax

    mov rectW, 118
    mov rectH, 9
    mov rectColor, 15

    call DRAW_RECT

    mov rectX, 102
    mov ax, buttonY
    mov rectY, ax

    mov rectW, 116
    mov rectH, 7

    mov al, selectedOption
    cmp al, buttonOption
    jne BUTTON_NORMAL

    mov rectColor, 13
    jmp BUTTON_BACKGROUND

BUTTON_NORMAL:

    mov rectColor, 5

BUTTON_BACKGROUND:

    call DRAW_RECT

    mov ax, buttonTextX
    mov textX, ax

    mov ax, buttonY
    mov textY, ax

    mov textColor, 15

    mov si, buttonString
    call DRAW_TEXT

    ret

DRAW_BUTTON ENDP


; =================================
; FIVE ROUND GAME SCREEN
; =================================

GAME_SCREEN PROC

GAME_RESTART:

    mov roundNumber, 1
    mov playerScore, 0
    mov computerScore, 0
    mov gameOver, 0

    mov BYTE PTR roundMsg+6, '1'
    mov BYTE PTR playerScoreMsg+2, '0'
    mov BYTE PTR computerScoreMsg+2, '0'

    mov BYTE PTR resultMsg, 'P'
    mov BYTE PTR resultMsg+1, 'R'
    mov BYTE PTR resultMsg+2, 'E'
    mov BYTE PTR resultMsg+3, 'S'
    mov BYTE PTR resultMsg+4, 'S'
    mov BYTE PTR resultMsg+5, ' '
    mov BYTE PTR resultMsg+6, 'S'
    mov BYTE PTR resultMsg+7, 'P'
    mov BYTE PTR resultMsg+8, 'A'
    mov BYTE PTR resultMsg+9, 'C'
    mov BYTE PTR resultMsg+10, 'E'
    mov BYTE PTR resultMsg+11, 0

    ; CLEAR DISPLAY

    mov rectX, 85
    mov rectY, 64
    mov rectW, 150
    mov rectH, 60
    mov rectColor, 11
    call DRAW_RECT

    ; ROUND NUMBER

    mov textX, 105
    mov textY, 65
    mov textColor, 5
    mov si, OFFSET roundMsg
    call DRAW_TEXT

    ; PLAYER HEADING

    mov textX, 105
    mov textY, 73
    mov textColor, 5
    mov si, OFFSET playerMsg
    call DRAW_TEXT

    ; COMPUTER HEADING

    mov textX, 170
    mov textY, 73
    mov textColor, 5
    mov si, OFFSET computerMsg
    call DRAW_TEXT

    ; INITIAL DICE

    mov playerDice, 1
    mov computerDice, 1

    mov diceX, 113
    mov diceY, 82
    mov al, playerDice
    mov diceValue, al
    call DRAW_DIE

    mov diceX, 183
    mov diceY, 82
    mov al, computerDice
    mov diceValue, al
    call DRAW_DIE

    ; ROUND RESULT

    mov textX, 105
    mov textY, 109
    mov textColor, 5
    mov si, OFFSET resultMsg
    call DRAW_TEXT

    ; SCORES

    mov textX, 105
    mov textY, 118
    mov textColor, 5
    mov si, OFFSET playerScoreMsg
    call DRAW_TEXT

    mov textX, 175
    mov textY, 118
    mov si, OFFSET computerScoreMsg
    call DRAW_TEXT

GAME_WAIT:

    mov ah, 00h
    int 16h

    cmp al, 27
    jne GAME_KEY_NOT_ESC

    jmp GAME_RETURN

GAME_KEY_NOT_ESC:

    cmp gameOver, 1
    je FINAL_INPUT

    cmp al, 32
    jne GAME_WAIT

    jmp GAME_ROLL

FINAL_INPUT:

    cmp al, 'r'
    jne CHECK_UPPER_R

    jmp GAME_RESTART

CHECK_UPPER_R:

    cmp al, 'R'
    jne GAME_WAIT

    jmp GAME_RESTART


; ROLL BOTH DICE

GAME_ROLL:

    call GENERATE_DICE
    mov playerDice, al

    call GENERATE_DICE
    mov computerDice, al

    ; DRAW PLAYER DICE

    mov diceX, 113
    mov diceY, 82
    mov al, playerDice
    mov diceValue, al
    call DRAW_DIE

    ; DRAW COMPUTER DICE

    mov diceX, 183
    mov diceY, 82
    mov al, computerDice
    mov diceValue, al
    call DRAW_DIE

    ; COMPARE DICE VALUES

    mov al, playerDice
    cmp al, computerDice

    ja PLAYER_WINS_ROUND
    jb COMPUTER_WINS_ROUND

    jmp ROUND_DRAW


PLAYER_WINS_ROUND:

    inc playerScore

    mov BYTE PTR resultMsg, 'P'
    mov BYTE PTR resultMsg+1, 'L'
    mov BYTE PTR resultMsg+2, 'A'
    mov BYTE PTR resultMsg+3, 'Y'
    mov BYTE PTR resultMsg+4, 'E'
    mov BYTE PTR resultMsg+5, 'R'
    mov BYTE PTR resultMsg+6, ' '
    mov BYTE PTR resultMsg+7, 'W'
    mov BYTE PTR resultMsg+8, 'I'
    mov BYTE PTR resultMsg+9, 'N'
    mov BYTE PTR resultMsg+10, 'S'
    mov BYTE PTR resultMsg+11, 0

    jmp UPDATE_SCORE


COMPUTER_WINS_ROUND:

    inc computerScore

    mov BYTE PTR resultMsg, 'C'
    mov BYTE PTR resultMsg+1, 'O'
    mov BYTE PTR resultMsg+2, 'M'
    mov BYTE PTR resultMsg+3, 'P'
    mov BYTE PTR resultMsg+4, 'U'
    mov BYTE PTR resultMsg+5, 'T'
    mov BYTE PTR resultMsg+6, 'E'
    mov BYTE PTR resultMsg+7, 'R'
    mov BYTE PTR resultMsg+8, ' '
    mov BYTE PTR resultMsg+9, 'W'
    mov BYTE PTR resultMsg+10, 'I'
    mov BYTE PTR resultMsg+11, 'N'
    mov BYTE PTR resultMsg+12, 'S'
    mov BYTE PTR resultMsg+13, 0

    jmp UPDATE_SCORE


ROUND_DRAW:

    mov BYTE PTR resultMsg, 'D'
    mov BYTE PTR resultMsg+1, 'R'
    mov BYTE PTR resultMsg+2, 'A'
    mov BYTE PTR resultMsg+3, 'W'
    mov BYTE PTR resultMsg+4, 0


UPDATE_SCORE:

    ; UPDATE PLAYER SCORE TEXT

    mov al, playerScore
    add al, '0'
    mov playerScoreMsg+2, al

    ; UPDATE COMPUTER SCORE TEXT

    mov al, computerScore
    add al, '0'
    mov computerScoreMsg+2, al

    ; REDRAW RESULT AND SCORES

    mov rectX, 85
    mov rectY, 108
    mov rectW, 150
    mov rectH, 16
    mov rectColor, 11
    call DRAW_RECT

    mov textX, 105
    mov textY, 109
    mov textColor, 5
    mov si, OFFSET resultMsg
    call DRAW_TEXT

    mov textX, 105
    mov textY, 118
    mov si, OFFSET playerScoreMsg
    call DRAW_TEXT

    mov textX, 175
    mov textY, 118
    mov si, OFFSET computerScoreMsg
    call DRAW_TEXT

    ; CHECK WHETHER FIVE ROUNDS ARE COMPLETE

    cmp roundNumber, 5
    je FINAL_RESULT

    inc roundNumber

    mov al, roundNumber
    add al, '0'
    mov roundMsg+6, al

    ; REDRAW ROUND NUMBER

    mov rectX, 85
    mov rectY, 64
    mov rectW, 150
    mov rectH, 8
    mov rectColor, 11
    call DRAW_RECT

    mov textX, 105
    mov textY, 65
    mov textColor, 5
    mov si, OFFSET roundMsg
    call DRAW_TEXT

    jmp GAME_WAIT
FINAL_RESULT:

    mov gameOver, 1

    ; CLEAR DISPLAY FOR FINAL RESULTS

    mov rectX, 85
    mov rectY, 64
    mov rectW, 150
    mov rectH, 60
    mov rectColor, 11
    call DRAW_RECT

    ; GAME OVER TITLE

    mov textX, 132
    mov textY, 65
    mov textColor, 5
    mov si, OFFSET finalTitle
    call DRAW_TEXT

    ; DETERMINE FINAL WINNER

    mov al, playerScore
    cmp al, computerScore
    ja SHOW_PLAYER_FINAL
    jb SHOW_COMPUTER_FINAL

    mov si, OFFSET finalDraw
    jmp DRAW_FINAL_WINNER

SHOW_PLAYER_FINAL:

    mov si, OFFSET finalPlayerWins
    jmp DRAW_FINAL_WINNER

SHOW_COMPUTER_FINAL:

    mov si, OFFSET finalComputerWins

DRAW_FINAL_WINNER:

    mov textX, 105
    mov textY, 77
    mov textColor, 5
    call DRAW_TEXT

    ; FINAL SCORES

    mov textX, 110
    mov textY, 89
    mov textColor, 5
    mov si, OFFSET playerScoreMsg
    call DRAW_TEXT

    mov textX, 175
    mov textY, 89
    mov si, OFFSET computerScoreMsg
    call DRAW_TEXT

    ; RESTART AND MENU INSTRUCTIONS

    mov textX, 105
    mov textY, 105
    mov textColor, 5
    mov si, OFFSET restartMsg
    call DRAW_TEXT

    mov textX, 170
    mov textY, 105
    mov si, OFFSET menuMsg
    call DRAW_TEXT

    jmp GAME_WAIT


GAME_RETURN:

    ; RESTORE TITLE

    mov titleColor, 13
    mov textX, 106
    mov textY, 65
    mov si, OFFSET title1
    call DRAW_TEXT_BIG

    mov titleColor, 14
    mov textX, 106
    mov textY, 81
    mov si, OFFSET title2
    call DRAW_TEXT_BIG

    ; RESTORE SEPARATOR

    mov rectX, 105
    mov rectY, 98
    mov rectW, 110
    mov rectH, 2
    mov rectColor, 5
    call DRAW_RECT

    ret

GAME_SCREEN ENDP


; INSTRUCTIONS SCREEN

INSTRUCTIONS_SCREEN PROC

    ; CLEAR INSTRUCTIONS DISPLAY

    mov rectX, 85
    mov rectY, 64
    mov rectW, 150
    mov rectH, 60
    mov rectColor, 11
    call DRAW_RECT

    ; HEADING

    mov textX, 127
    mov textY, 65
    mov textColor, 5
    mov si, OFFSET instructionsMsg
    call DRAW_TEXT

    ; MOVEMENT CONTROLS

    mov textX, 115
    mov textY, 73
    mov si, OFFSET instruction1
    call DRAW_TEXT

    ; ENTER CONTROL

    mov textX, 115
    mov textY, 81
    mov si, OFFSET instruction2
    call DRAW_TEXT

    ; DICE ROLL CONTROL

    mov textX, 115
    mov textY, 89
    mov si, OFFSET instruction3
    call DRAW_TEXT

    ; NUMBER OF ROUNDS

    mov textX, 115
    mov textY, 97
    mov si, OFFSET instruction4
    call DRAW_TEXT

    ; WINNING RULE

    mov textX, 105
    mov textY, 105
    mov si, OFFSET instruction5
    call DRAW_TEXT

    ; RESTART AND MENU CONTROLS

    mov textX, 105
    mov textY, 113
    mov si, OFFSET instruction6
    call DRAW_TEXT

INSTRUCTION_WAIT:

    mov ah, 00h
    int 16h

    cmp al, 27
    jne INSTRUCTION_WAIT

    ; RESTORE TITLE

    mov titleColor, 13
    mov textX, 106
    mov textY, 65
    mov si, OFFSET title1
    call DRAW_TEXT_BIG

    mov titleColor, 14
    mov textX, 106
    mov textY, 81
    mov si, OFFSET title2
    call DRAW_TEXT_BIG

    ; RESTORE SEPARATOR

    mov rectX, 105
    mov rectY, 98
    mov rectW, 110
    mov rectH, 2
    mov rectColor, 5
    call DRAW_RECT

    ret

INSTRUCTIONS_SCREEN ENDP


; RANDOM DICE GENERATOR

GENERATE_DICE PROC

    mov ax, randomSeed

    mov bx, 25173

    mul bx

    add ax, 13849

    mov randomSeed, ax

    xor dx, dx

    mov bx, 6

    div bx

    mov al, dl

    inc al

    ret

GENERATE_DICE ENDP


; DRAW DICE FACE

DRAW_DIE PROC

    ; OUTER WHITE DICE

    mov ax, diceX
    mov rectX, ax

    mov ax, diceY
    mov rectY, ax

    mov rectW, 25
    mov rectH, 25
    mov rectColor, 15

    call DRAW_RECT

    ; INNER DICE

    mov ax, diceX
    inc ax
    mov rectX, ax

    mov ax, diceY
    inc ax
    mov rectY, ax

    mov rectW, 23
    mov rectH, 23
    mov rectColor, 7

    call DRAW_RECT

    cmp diceValue, 1
    je DICE_ONE

    cmp diceValue, 2
    je DICE_TWO

    cmp diceValue, 3
    je DICE_THREE

    cmp diceValue, 4
    je DICE_FOUR

    cmp diceValue, 5
    je DICE_FIVE

    jmp DICE_SIX


DICE_ONE:

    mov ax, diceX
    add ax, 11
    mov pipX, ax

    mov ax, diceY
    add ax, 11
    mov pipY, ax

    call DRAW_PIP

    jmp DICE_DONE


DICE_TWO:

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    jmp DICE_DONE


DICE_THREE:

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 11
    mov pipX, ax

    mov ax, diceY
    add ax, 11
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    jmp DICE_DONE


DICE_FOUR:

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    jmp DICE_DONE


DICE_FIVE:

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 11
    mov pipX, ax

    mov ax, diceY
    add ax, 11
    mov pipY, ax

    call DRAW_PIP

    jmp DICE_DONE


DICE_SIX:

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 11
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 5
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 5
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 11
    mov pipY, ax

    call DRAW_PIP

    mov ax, diceX
    add ax, 17
    mov pipX, ax

    mov ax, diceY
    add ax, 17
    mov pipY, ax

    call DRAW_PIP


DICE_DONE:

    ret

DRAW_DIE ENDP
; DRAW ONE DICE DOT

DRAW_PIP PROC

    mov ax, pipX
    mov rectX, ax

    mov ax, pipY
    mov rectY, ax

    mov rectW, 4
    mov rectH, 4
    mov rectColor, 0

    call DRAW_RECT

    ret

DRAW_PIP ENDP


; NORMAL PIXEL TEXT

DRAW_TEXT PROC

    mov stringPtr, si

NEXT_CHAR:

    mov si, stringPtr
    mov al, [si]

    cmp al, 0
    je TEXT_DONE

    inc stringPtr

    cmp al, ' '
    je TEXT_SPACE

    ; CHECK IF CHARACTER IS A DIGIT

    cmp al, '0'
    jb CHECK_LETTER

    cmp al, '9'
    ja CHECK_LETTER

    sub al, '0'

    xor ah, ah
    mov bl, 7
    mul bl

    add ax, 182

    jmp GET_FONT


CHECK_LETTER:

    sub al, 'A'

    xor ah, ah
    mov bl, 7
    mul bl


GET_FONT:

    mov si, OFFSET FONT
    add si, ax
    mov fontPtr, si

    mov rowIndex, 0

TEXT_ROW:

    mov si, fontPtr
    mov al, [si]
    mov rowBits, al

    mov colIndex, 0
    mov pixelMask, 16

TEXT_COL:

    mov al, rowBits
    and al, pixelMask

    jz SKIP_PIXEL

    mov ax, textX
    xor bh, bh
    mov bl, colIndex
    add ax, bx
    mov pixelX, ax

    mov ax, textY
    xor bx, bx
    mov bl, rowIndex
    add ax, bx
    mov pixelY, ax

    mov ah, 0Ch
    mov al, textColor
    mov bh, 00h
    mov cx, pixelX
    mov dx, pixelY
    int 10h

SKIP_PIXEL:

    shr pixelMask, 1

    inc colIndex
    cmp colIndex, 5
    jne TEXT_COL

    inc fontPtr
    inc rowIndex

    cmp rowIndex, 7
    jne TEXT_ROW

    add textX, 6
    jmp NEXT_CHAR

TEXT_SPACE:

    add textX, 6
    jmp NEXT_CHAR

TEXT_DONE:

    ret

DRAW_TEXT ENDP

END main