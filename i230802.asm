include irvine32.inc
include macros.inc
includelib Winmm.lib


PlaySound PROTO,
        pszSound:PTR BYTE, 
        hmod:DWORD, 
        fdwSound:DWORD


.data
deviceConnect BYTE "DeviceConnect",0

rect SMALL_RECT <0, 0, 159, 49>
bufferSize COORD <100, 40>



centerXMsg db "Screen Center X: ", 0
centerYMsg db "Screen Center Y: ", 0
csbi CONSOLE_SCREEN_BUFFER_INFO <>

startMessage db "CAUTION: This game is highly addictive! Click 'OK' to begin.",0
startTitle db "Zuma Deluxe",0

errorMsg db "Error creating file!", 0
errorTitle db "Error", 0
bytesWritten dd 0

temp db ?
border1 db "%%%%%%%%%%%%%%%%%%%%%%",0
border3 db "%%%%%%%%%%%%%%%%%%%%%%",0
border4 db "%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%",0
border5 db "%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%",0
border2 db "%",0

comment @
player1 BYTE "                       ", 0
                player2 BYTE "        -=+**++=*--", 0
                player3 BYTE "      =*+++===++****=", 0
                player4 BYTE "     **+++*++**+*+*#**", 0
                player5 BYTE "    *##   +=++=+   ###*", 0
                player6 BYTE "    **+-++-++*=-++=-+*+", 0
                player7 BYTE "     #%#####--######%+", 0
                player8 BYTE "    **%+##      #####++", 0
                player9 BYTE "    **+***######==*++*+", 0
                player10 BYTE "     ++==   --    =++*", 0
                player11 BYTE "                       ", 0

   
player_right1 BYTE "                   ", 0
player_right2 BYTE "       -=+**++=*--", 0
player_right3 BYTE "     =*+++===++****=", 0
   player_right4 BYTE "    **+++*++**+*+*#**", 0
player_right5 BYTE "    *##   +=++=+   ###*", 0
player_right6 BYTE "    **+-++-++*=-++=-+*+  --", 0
player_right7 BYTE "     #%#####--######%+", 0
player_right8 BYTE "    **%+##      #####++", 0
player_right9 BYTE "    **+***######==*++*+", 0
player_right10 BYTE "     ++==   --    =++*", 0
player_right11 BYTE "                   ", 0



player_left1 BYTE "                       ", 0
                player_left2 BYTE "        -=+**++=*--", 0
                player_left3 BYTE "      =*+++===++****=", 0
                player_left4 BYTE "     **+++*++**+*+*#**", 0
                player_left5 BYTE "    *##   +=++=+   ###*", 0
player_left6 BYTE "--  **+-++-++*=-++=-+*+", 0
                player_left7 BYTE "     #%#####--######%+", 0
                player_left8 BYTE "    **%+##      #####++", 0
                player_left9 BYTE "    **+***######==*++*+", 0
                player_left10 BYTE "     ++==   --    =++*", 0
                player_left11 BYTE "                       ", 0

player_up1 BYTE "             |         ", 0
player_up2 BYTE "        -=+**++=*--", 0
                player_up3 BYTE "      =*+++===++****=", 0
                player_up4 BYTE "     **+++*++**+*+*#**", 0
                player_up5 BYTE "    *##   +=++=+   ###*", 0
                player_up6 BYTE "    **+-++-++*=-++=-+*+", 0
                player_up7 BYTE "     #%#####--######%+", 0
                player_up8 BYTE "    **%+##      #####++", 0
                player_up9 BYTE "    **+***######==*++*+", 0
                player_up10 BYTE "     ++==   --    =++*", 0
                player_up11 BYTE "                       ", 0

player_down1  BYTE "                       ", 0
                player_down2 BYTE "        -=+**++=*--", 0
                player_down3 BYTE "      =*+++===++****=", 0
                player_down4 BYTE "     **+++*++**+*+*#**", 0
                player_down5 BYTE "    *##   +=++=+   ###*", 0
                player_down6 BYTE "    **+-++-++*=-++=-+*+", 0
                player_down7 BYTE "     #%#####--######%+", 0
                player_down8 BYTE "    **%+##      #####++", 0
                player_down9 BYTE "    **+***######==*++*+", 0
                player_down10 BYTE "     ++==   --    =++*", 0
player_down11 BYTE "             |         ", 0

player_upright1 BYTE "   \                   ", 0
                player_upright2 BYTE "        -=+**++=*--", 0
                player_upright3 BYTE "      =*+++===++****=", 0
                player_upright4 BYTE "     **+++*++**+*+*#**", 0
                player_upright5 BYTE "    *##   +=++=+   ###*", 0
                player_upright6 BYTE "    **+-++-++*=-++=-+*+", 0
                player_upright7 BYTE "     #%#####--######%+", 0
                player_upright8 BYTE "    **%+##      #####++", 0
                player_upright9 BYTE "    **+***######==*++*+", 0
                player_upright10 BYTE "     ++==   --    =++*", 0
                player_upright11 BYTE "                       ", 0

player_upleft1 BYTE "                      /", 0
                player_upleft2 BYTE "        -=+**++=*--", 0
                player_upleft3 BYTE "      =*+++===++****=", 0
                player_upleft4 BYTE "     **+++*++**+*+*#**", 0
                player_upleft5 BYTE "    *##   +=++=+   ###*", 0
                player_upleft6 BYTE "    **+-++-++*=-++=-+*+", 0
                player_upleft7 BYTE "     #%#####--######%+", 0
                player_upleft8 BYTE "    **%+##      #####++", 0
                player_upleft9 BYTE "    **+***######==*++*+", 0
                player_upleft10 BYTE "     ++==   --    =++*", 0
                player_upleft11 BYTE "                       ", 0

player_downright1 BYTE "                       ", 0
                player_downright2 BYTE "        -=+**++=*--", 0
                player_downright3 BYTE "      =*+++===++****=", 0
                player_downright4 BYTE "     **+++*++**+*+*#**", 0
                player_downright5 BYTE "    *##   +=++=+   ###*", 0
                player_downright6 BYTE "    **+-++-++*=-++=-+*+", 0
                player_downright7 BYTE "     #%#####--######%+", 0
                player_downright8 BYTE "    **%+##      #####++", 0
                player_downright9 BYTE "    **+***######==*++*+", 0
                player_downright10 BYTE "     ++==   --    =++*", 0
                player_downright11 BYTE "                        \", 0

player_downleft1 BYTE "                       ", 0
                player_downleft2 BYTE "        -=+**++=*--", 0
                player_downleft3 BYTE "      =*+++===++****=", 0
                player_downleft4 BYTE "     **+++*++**+*+*#**", 0
                player_downleft5 BYTE "    *##   +=++=+   ###*", 0
                player_downleft6 BYTE "    **+-++-++*=-++=-+*+", 0
                player_downleft7 BYTE "     #%#####--######%+", 0
                player_downleft8 BYTE "    **%+##      #####++", 0
                player_downleft9 BYTE "    **+***######==*++*+", 0
                player_downleft10 BYTE "     ++==   --    =++*", 0
                player_downleft11 BYTE "  /                    ", 0
 @

player_right00 db "                   ", 0
player_right0 db "                   ", 0
player_right1 db "       *           ", 0
player_right2 db "        \          ", 0
player_right3 db "         *         ", 0
player_right4 db "    ##--------O    ", 0
player_right5 db "         *         ", 0
player_right6 db "        /          ", 0
player_right7 db "       *           ", 0
player_right8 db "                   ", 0



player_left00 db "                    ", 0
player_left0 db "                    ", 0
player_left1 db "           *        ", 0
player_left2 db "          /         ", 0
player_left3 db "         *          ", 0
player_left4 db "     O--------##    ", 0
player_left5 db "         *          ", 0
player_left6 db "          \         ", 0
player_left7 db "           *        ", 0
player_left8 db "                    ", 0

player_up00 db "                      ", 0
player_up0 db "                      ", 0
player_up1 db "         O            ", 0
player_up2 db "         |            ", 0
player_up3 db "       * | *          ", 0
player_up4 db "      /  |  \         ", 0
player_up5 db "     *   |   *        ", 0
player_up6 db "         #            ", 0
player_up7 db "         #            ", 0
player_up8 db "                      ", 0


player_down00 db "                    ", 0
player_down0 db "                    ", 0
player_down1 db "         #          ", 0
player_down2 db "         #          ", 0
player_down3 db "     *   |   *      ", 0
player_down4 db "      \  |  /       ", 0
player_down5 db "       * | *        ", 0
player_down6 db "         |          ", 0
player_down7 db "         O          ", 0
player_down8 db "                    ", 0


player_upright00 db "                     ", 0
player_upright0 db "                     ", 0
player_upright1 db "       O             ", 0
player_upright2 db "        \  * -- *    ", 0
player_upright3 db "      *  \           ", 0
player_upright4 db "     /    \          ", 0
player_upright5 db "    *      \         ", 0
player_upright6 db "            #        ", 0
player_upright7 db "             #       ", 0
player_upright8 db "                     ", 0


player_upleft00 db "                            ", 0
player_upleft0 db "                            ", 0
player_upleft1 db "               O            ", 0
player_upleft2 db "      * -- *  /             ", 0
player_upleft3 db "             /  *           ", 0
player_upleft4 db "            /    \          ", 0
player_upleft5 db "           /      *         ", 0
player_upleft6 db "          #                 ", 0
player_upleft7 db "         #                  ", 0
player_upleft8 db "                            ", 0


player_downright00 db "                         ", 0
player_downright0 db "                         ", 0
player_downright1 db "             #           ", 0
player_downright2 db "            #            ", 0
player_downright3 db "    *      /             ", 0
player_downright4 db "     \    /              ", 0
player_downright5 db "      *  /               ", 0
player_downright6 db "        /  * -- *        ", 0
player_downright7 db "       O                 ", 0
player_downright8 db "                         ", 0


player_downleft00 db "                           ", 0
player_downleft0 db "                           ", 0
player_downleft1 db "       #                   ", 0
player_downleft2 db "        #                  ", 0
player_downleft3 db "         \      *          ", 0
player_downleft4 db "          \    /           ", 0
player_downleft5 db "           \  *            ", 0
player_downleft6 db "    * -- *  \              ", 0
player_downleft7 db "             O             ", 0
player_downleft8 db "                           ", 0






player1 db "    .-'-.", 0
player2 db "   /  - -\", 0
player3 db "   \  @ @/", 0
player4 db "    (_ <_) |\", 0
player5 db "    _)(`   | \", 0
player6 db ",_(`_))\---|--O", 0
player7 db " '-\)__/   | /", 0
player8 db "  __|||__  |/", 0
player9 db " ((__|__))", 0

 pauseMessage1 db "Return to Game (Press P)", 0
    pauseMessage2 db "Exit (Press ESC)", 0
    clearLine db "                                      ", 0 ; 38 spaces





escline1 db "/-------\",0
escline2 db "| PAUSE |",0
escline3 db "\-------/",0

count db 30

line0 db "                                                                                                                                                           ",0
line1 db "                                                                                                               ,--,                                        ",0
line2 db "                       ,----,                    ____                                                       ,---.'|                                        ",0
line3 db "                     .'   .`|                  ,'  , `.   ,---,.   ,---,                   ,---,       ,---,|   | :                ,--,     ,--,    ,---,. ",0
line4 db "                  .'   .'   ;      ,--,     ,-+-,.' _ | ,'  .'  \ '  .' \                .'  .' `\   ,'  .' :   : |           ,--, |'. \   / .`|  ,'  .' | ",0
line5 db "                ,---, '    .'    ,'_ /|  ,-+-. ;   , |,---.' .' |/  ;    '.            ,---.'     \,---.'   |   ' :         ,'_ /| ; \ `\ /' / ;,---.'   | ",0
line6 db "                |   :     ./.--. |  | : ,--.'|'   |  ;|   |  |: :  :       \           |   |  .`\  |   |   .;   ; '    .--. |  | : `. \  /  / .'|   |   .' ",0
line7 db "                ;   | .'  ,'_ /| :  . ||   |  ,', |  ':   :  :  :  |   /\   \          :   : |  '  :   :  |-'   | |__,'_ /| :  . |  \  \/  / ./ :   :  |-, ",0
line8 db "                `---' /  ;|  ' | |  . .|   | /  | |  |:   |    ;|  :  ' ;.   :         |   ' '  ;  :   |  ;/|   | :.'|  ' | |  . .   \  \.'  /  :   |  ;/| ",0
line9 db "                  /  ;  / |  | ' |  | |'   | :  | :  ||   :     |  |  ;/  \   \        '   | ;  .  |   :   .'   :    |  | ' |  | |    \  ;  ;   |   :   .' ",0
line10 db "                 ;  /  /--:  | | :  ' ;;   . |  ; |--'|   |   . '  :  | \  \ ,'        |   | :  |  |   |  |-|   |  ./:  | | :  ' ;   / \  \  \  |   |  |-, ",0
line11 db "                /  /  / .`|  ; ' |  | '|   : |  | ,   '   :  '; |  |  '  '--'          '   : | /  ;'   :  ;/;   : ;  |  ; ' |  | '  ;  /\  \  \ '   :  ;/| ",0
line12 db "              ./__;       :  | : ;  ; ||   : '  |/    |   |  | ;|  :  :                |   | '` ,/ |   |    |   ,/   :  | : ;  ; |./__;  \  ;  \|   |    \ ",0
line13 db "              |   :     .''  :  `--'   ;   | |`-'     |   :   / |  | ,'                ;   :  .'   |   :   .'---'    '  :  `--'   |   : / \  \  |   :   .' ",0
line14 db "              ;   |  .'   :  ,      .-.|   ;/         |   | ,'  `--''                  |   ,.'     |   | ,'          :  ,      .-.;   |/   \  ' |   | ,'   ",0
line15 db "              `---'        `--`----'   '---'          `----'                           '---'       `----'             `--`----'   `---'     `--``----'     ",0

dash db "_",0

counter dd 0
pauseMenu1 db "Return to Game (Press P)", 0
pauseMenu2 db "Exit (Press ESC)", 0

pauseMessage db "Game Paused...", 0


name1 db "8b,dPPYba,  ,adPPYYba, 88,dPYba,,adPYba,,  ,adPPYba,      ",0
name2 db "88P'    '8a ''     `Y8 88P'   '88'    '8a a8P_____88  88  ",0
name3 db "88       d8 ,adPPPPP88 88      88      88 8PP'''''''      ",0
name4 db "88       88 88,    ,88 88      88      88 '8b,   ,aa  88  ",0
name5 db "88`      88 `'8bbdP'Y8 88      88      88  `'Ybbd8'       ",0
nameinputted db 300 dup(?)
 filename db "Data.txt", 0


 ;wrting Play


 menu1 db "88,dPYba,,adPYba,   ,adPPYba, 8b,dPPYba,  88       88",0
 menu2 db "88P'   '88'    '8a a8P_____88 88P'   `'8a 88       88",0
 menu3 db "88      88      88 8PP''''''' 88       88 88       88",0
 menu4 db "88      88      88 '8b,   ,aa 88       88 '8a,   ,a88",0
 menu5 db "88      88      88  `'Ybbd8'' 88       88  `'YbbdP'Y8",0



 pausscreen1 db ".-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-.",0
 pausscreen2 db "`-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-game paused-'",0
 pausscreen3 db "Return to Game (Press P)", 0
 pausscreen4 db "|", 0
 pausscreen5 db ":", 0


pausing1 db ".-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-.",0
pausing2 db "|                                       |", 0
pausing3 db "|           Press P to resume ...       |", 0
pausing4 db "|                                       |", 0
pausing5 db ":                                       :", 0
pausing6 db "|                                       |", 0
pausing7 db ":-=-=-=-=-=-=-=-=-=-=-=-=-=-game paused-:", 0




blank1 db "                                         ",0
blank2 db "                                         ", 0
blank3 db "                                         ", 0
blank4 db "                                         ", 0
blank5 db "                                         ", 0
blank6 db "                                         ", 0
blank7 db "                                         ", 0



isFirstRun db 1

score1 db "Score: ", 0
scorecount db 0
life1 db "Lives: ", 0
lifecountLevel1 db 3
lifecountLevel2 db 1





bird1 db " ,`````.      , _ ,",0
bird2 db "'Waiting`,   ( o o )",0
bird3 db "'  ^_^   `. /'` ' `'\",0
bird4 db " ` , . , ' `|'''''''|",0
bird5 db "            |\\'''//|",0
bird6 db "         ____ ||_||__",0
bird7 db "        (___(((_(((_( )",0


fireball_hit      BYTE  0   ; Flag for ball hit
    hit_ball_color    BYTE  ?   ; Color of hit ball
    consecutive_count DWORD ?   ; Count of consecutive same-color balls
    current_index     DWORD ? 

 START             DB '                                               ___ ___ ___ ___ ___   ',13,10
                  DB '                                              / __|_ _| . | . |_ _|  ',13,10
                  DB '                                              \__ \| ||   |   /| |   ',13,10
                  DB '                                              <___/|_||_|_|_\_\|_|   ',13,10
                  DB 0  

INSTRUCTIONS    DB '                                     _ _ _ ___ ___ ___ _ _ ___ ___ _ ___ _ _ ___ ',13,10
                DB '                                    | | \ / __|_ _| . | | |  _|_ _| | . | \ / __>',13,10
                DB '                                    | |   \__ \| ||   |   | <__| || | | |   \__ \',13,10
                DB '                                    |_|_\_<___/|_||_\_`___`___/|_||_`___|_\_<___/',13,10
                DB 0
           
EXITED           DB '                                                  _____  _ _ ___   ',13,10
                 DB '                                                 | __\ \/ | |_ _|  ',13,10
                 DB '                                                 | _> \ \ | || |   ',13,10
                 DB '                                                 |____/\_\|_||_|   ',13,10
                 DB 0
                                           
 POINTER            DB'  <<<<<<<<<<<<<<<<   ',13,10


menuTitle db "Main Menu", 0
menuOption1 db "1. Start Game", 0
menuOption2 db "2. Instructions", 0
menuOption3 db "3. Exit", 0
menuPrompt db "Enter your choice: ", 0
consoleCursorPos COORD <>

inputChar db ?
ballsymbol db 'O', 0                   ; Ball symbol
emptysymbol db ' ', 0                  ; Empty space for clearing
ballcolor db 1, 1, 2, 3, 2, 2, 3, 3, 3, 1, 2, 3, 1, 1, 1, 3, 3, 2, 2, 2, 2, 3, 3
numballs dd 20                         ; Number of balls in chain

; Direction and position data
directionflag db 0                     ; 0=down, 1=right, 2=down, 3=left, 4=up
ballchainX db 100 dup(0)               ; X-coordinates of the balls
ballchainY db 100 dup(0)               ; Y-coordinates of the balls

Xaxis dd 101                          ; Initial X position
Yaxis dd 0

yDir db 0
xDir db 0
fire_col db 0
fire_row db 0
fire_color db 4
fire_symbol db '*', 0


isPaused db 0
 ballchainColor BYTE 10 DUP(?) 
yPos db 60
xPos db 15
counter1 db ?
counter2 db ?
direction db ?

comment @
upkey db 48h
downkey db 50h
leftkey db 4Bh
rightkey db 4Dh
Wkey db 57h
Skey db 53h
Dkey db 44h
Ekey db 45h
@

UPKEY    EQU 72h
DOWNKEY  EQU 50h
LEFTKEY  EQU 75h
RIGHTKEY EQU 77h

consoleHandle HANDLE ?
;consoleCursorPos COORD <?>

    levelPrompt BYTE "Select Level (1 or 2): ", 0
    invalidLevelMsg BYTE "Invalid level. Please choose 1 or 2.", 0
menuSelect db 1

INSTRUCTIONS_SCREEN db 'Controls:                                                                                        ',13,10
                       db '                                                                                                 ',13,10
                       db ' 1-Use the (w a s d) to move the shooter in the respective direction.                             ',13,10
                       db ' 2-Use (h) for up-left, (j) for up-right, (n) for down-left, (m) for down-right.               ',13,10
                       db '                                                                                                 ',13,10
                       db 'Gameplay:                                                                                       ',13,10
                       db '                                                                                                 ',13,10
                       db ' 1-Shoot the balls from the shooter and match 3 or more balls of the same color to clear them.  ',13,10
                       db ' 2-The balls will move along a track toward the hole. If they reach the hole, you lose the game. ',13,10
                       db ' 3-Use (spacebar) to shoot the ball.                                                           ',13,10
                       db '                                                                                                 ',13,10
                       db 'Levels:                                                                                         ',13,10
                       db '                                                                                                 ',13,10
                       db ' 1-Level 1: Normal Speed - The balls move at a regular pace.                                   ',13,10
                       db ' 2-Level 2: Fast Speed - The balls move faster, making the game more challenging.              ',13,10
                       db '                                                                                                 ',13,10
                       db 'Game Over:                                                                                      ',13,10
                       db '                                                                                                 ',13,10
                       db ' 1-If you fail to clear the balls before they reach the hole, you lose the game.                ',13,10
                       db ' 2-If the balls fill up the track, the game is over.                                            ',13,10
                       db '                                                                                                 ',13,10
                       db 'Main Menu:                                                                                        ',13,10
                       db '                                                                                                 ',13,10
                       db ' 1-Press (BACKSPACE) to go back to the main menu at any time during the game.                         ',13,10
                       db 0



                       movingback db "Press backspace to go back...", 0

;----------------------------------. CODE   -------------------------------------------------------------------
.code



;SetConsoleDisplayMode PROTO :DWORD, :DWORD, :DWORD


;--------------------------------------------MAIN----------------------------------------------
main PROC



    INVOKE MessageBox, 0, ADDR startMessage, ADDR startTitle, MB_OK
; call waitForKeyPress


INVOKE GetStdHandle, -11
 mov ebx, eax
  mov eax, bufferSize
    INVOKE SetConsoleScreenBufferSize, ebx, bufferSize
 lea eax, rect  
    INVOKE SetConsoleWindowInfo, ebx, TRUE, eax

    ;INVOKE GetStdHandle, STD_OUTPUT_HANDLE
    ;mov ebx, eax    
    ;INVOKE SetConsoleDisplayMode, ebx, 1, 0
   


   mov eax,green
   call settextcolor
  ; call Clrscr

  mov edx, offset line0
call WriteString
call Crlf
  mov edx, offset line0
call WriteString
call Crlf

    mov edx, offset line1
call WriteString
call Crlf
mov edx, offset line2
call WriteString
call Crlf
mov edx, offset line3
call WriteString
call Crlf
mov edx, offset line4
call WriteString
call Crlf
mov edx, offset line5
call WriteString
call Crlf
mov edx, offset line6
call WriteString
call Crlf
mov edx, offset line7
call WriteString
call Crlf
mov edx, offset line8
call WriteString
call Crlf
mov edx, offset line9
call WriteString
call Crlf
mov edx, offset line10
call WriteString
call Crlf
mov edx, offset line11
call WriteString
call Crlf
mov edx, offset line12
call WriteString
call Crlf
mov edx, offset line13
call WriteString
call Crlf
mov edx, offset line14
call WriteString
call Crlf
mov edx, offset line15
call WriteString
call Crlf






mov edx, offset name1
 mgotoxy 3,46
call WriteString
call Crlf

mov edx, offset name2
mgotoxy 3,47  
call WriteString
call Crlf

mov edx, offset name3
mgotoxy 3,48
call WriteString
call Crlf

mov edx, offset name4
mgotoxy 3,49
call WriteString
call Crlf

mov edx, offset name5
mgotoxy 3,50
call WriteString
call Crlf
call crlf


mov ecx,300
mgotoxy 3, 52
mov edx, offset nameinputted
call ReadString
call crlf



;call waitMsg
call clrscr
call mainmenu


 ; ==== File Handling ====
    ; Open or create a file to store the name
    INVOKE CreateFile, ADDR filename, GENERIC_WRITE, 0, 0, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0
    mov ebx, eax                           ; Store file handle in EBX
    cmp ebx, INVALID_HANDLE_VALUE
    je file_error                          ; Jump to error handling if file creation fails

    ; Write the user input to the file
    mov eax, offset nameinputted           ; Address of the inputted name
    mov ecx, 300                           ; Length of input buffer (maximum)
    INVOKE WriteFile, ebx, eax, ecx, ADDR bytesWritten, 0

    ; Close the file
    INVOKE CloseHandle, ebx




    exit


    file_error:
    ; Handle file creation error
    INVOKE MessageBox, 0, ADDR errorMsg, ADDR errorTitle, MB_OK
    exit

main ENDP


;--------------------------------------------MAINMENU----------------------------------------------


mainmenu PROC


call clrscr
            mov edx,offset menu1
            mgotoxy 60, 3
            call WriteString
            call crlf

            mov edx,offset menu2
            mgotoxy 60, 4
            call WriteString
            call crlf

            mov edx,offset menu3
            mgotoxy 60, 5
            call WriteString
            call crlf

            mov edx, offset menu4
            mgotoxy 60, 6
            call WriteString
            call crlf

            mov edx, offset menu5
            mgotoxy 60, 7
            call WriteString
            call crlf

            mov eax, white
            call settextcolor

            mgotoxy 60, 12
            mov edx, offset menuOption1
            call WriteString
            call Crlf
            mgotoxy 60, 13
            mov edx, offset menuOption2
            call WriteString
            call Crlf
            mgotoxy 60, 14
            mov edx, offset menuOption3
            call WriteString
            call Crlf


            mov edx,offset menuPrompt
            mgotoxy 60, 9
            call WriteString
   
            call ReadInt

            cmp eax, 1
            je startGame

            cmp eax, 2
            je instructionss

            cmp eax, 3
            je exitGame


            jmp mainmenu

            startGame:
            call clrscr
            ;call thegame
         mov edx, offset levelPrompt
    call WriteString
    call ReadInt
    
    ; Validate level input
    cmp eax, 1
    je level1
    cmp eax, 2
    je level2


     mov edx, offset invalidLevelMsg
    call WriteString
    call Crlf
    call WaitMsg
    jmp mainmenu

level1:
    call clrscr
    call thegame
    jmp returnToMainMenu

level2:
    call clrscr
    call game2  ; Assuming you have a game2 procedure
    jmp returnToMainMenu

returnToMainMenu:
    jmp mainmenu


            

            instructionss:

            mov edx, offset INSTRUCTIONS_SCREEN
            call WriteString

              mov eax,green 
            call settextcolor
            mgotoxy 118, 39
            mov edx, offset movingback
            call WriteString
            call crlf
                WaitForBackspace:
            call readchar                ; Wait for a key press
            cmp al, 8 
      
            je mainmenu                  ; If Backspace, return to main menu
            jmp WaitForBackspace  

            ret

            exitGame:
            exit

mainmenu endp

   
   score PROC
    ; Set color for score label
    mov eax, green 
    call SetTextColor
    
    ; Position cursor and write score label
    mov edx, OFFSET score1
    ;mov ebx, 160
    ;mov ecx, 31

    mgotoxy 160, 30
    ;call GoToXY
    call WriteString
    
    ; Set color for score value
    mov eax, white 
    call SetTextColor
    
    ; Write score value
    movzx eax, scorecount  ; Use movzx to zero-extend byte to 32-bit
    call WriteDec
    
    ret
score ENDP

life proc

  mov eax, green 
call settextcolor
	mov edx, offset life1
	mgotoxy 160, 32
	call WriteString
   
      mov eax, white  
call settextcolor

    mov al, lifecountLevel1
call WriteDec
call crlf

ret
life endp


life2 proc

  mov eax, green 
call settextcolor
	mov edx, offset life1
	mgotoxy 160, 32
	call WriteString
   
      mov eax, white  
call settextcolor

    mov al, lifecountLevel2
call WriteDec
call crlf

ret
life2 endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;----------------------------------THE GAME ----------------------------------
game2 PROC
    ; Set initial ball positions
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
initialize_positions:
    mov eax, Xaxis
    mov [esi], eax
    mov eax, Yaxis
    mov [edi], eax
    add esi, 4        ; Use 4-byte increment for 32-bit values
    add edi, 4
    loop initialize_positions
  
    ; Initial drawing of game elements
    call path
    call bird
    call player
    call life2
    call crlf
    call score
     
main_loop:
    ; Check if game is paused
    cmp isPaused, 1
    je skip_game_updates

    ; Update game elements
    call ballchainupdate2
   
skip_game_updates:
    ; Check for keyboard input
    call CheckKeyboardState
    
    ; Delay to control game speed
    mov eax, 100       ; Adjust delay as needed
    call Delay
    
    jmp main_loop
exit_game:
    ret
game2 ENDP



thegame PROC
    ; Set initial ball positions
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
initialize_positions:
    mov eax, Xaxis
    mov [esi], eax
    mov eax, Yaxis
    mov [edi], eax
    add esi, 4        ; Use 4-byte increment for 32-bit values
    add edi, 4
    loop initialize_positions
  
    ; Initial drawing of game elements
    call path
    call bird
    call player
    call life
    call crlf
    call score
     
main_loop:
    ; Check if game is paused
    cmp isPaused, 1
    je skip_game_updates

    ; Update game elements
    call ballchainupdate
   
skip_game_updates:
    ; Check for keyboard input
    call CheckKeyboardState
    
    ; Delay to control game speed
    mov eax, 200       ; Adjust delay as needed
    call Delay
    
    jmp main_loop
exit_game:
    ret
thegame ENDP

CheckKeyboardState PROC

    ; Check if a key is pressed
    call ReadKey
    jz keyboard_done  ; If no key pressed, exit immediately
    
    cmp al, 'p'       ; Pause/Unpause key
    je toggle_pause
    
    ; If game is paused, only allow unpausing
    cmp isPaused, 1
    je keyboard_done 
    
    ; Rest of your key handling
    cmp al, 'a'     ; Left key
    je handle_left
    cmp al, 'd'     ; Right key
    je handle_right
    cmp al, 'w'     ; Up key
    je handle_up
    cmp al, 's'     ; Down key
    je handle_down
    cmp al, 'j'     ; UpLeft key
    je handle_upleft
    cmp al, 'h'     ; UpRight key
    je handle_upright
    cmp al, 'm'     ; DownLeft key
    je handle_downleft
    cmp al, 'n'     ; DownRight key
    je handle_downright
    cmp al, ' '     ; Fire key
    je handle_fire
    jmp keyboard_done

toggle_pause:
    ; Toggle pause state
    xor isPaused, 1
    cmp isPaused, 1
    je do_pause
    
    ; If unpausing, redraw all game elements
   call resuming
    
    jmp keyboard_done

do_pause:
    call handle_pause
    jmp keyboard_done


handle_left:
    call playerLeft
    jmp keyboard_done
handle_right:
    call playerRight
    jmp keyboard_done
handle_up:
    call playerUp
    jmp keyboard_done
handle_down:
    call playerDown
    jmp keyboard_done
handle_upleft:
    call playerUpLeft
    jmp keyboard_done
handle_upright:
    call playerUpRight
    jmp keyboard_done
handle_downleft:
    call playerDownLeft
    jmp keyboard_done
handle_downright:
    call playerDownRight
    jmp keyboard_done
handle_fire:
    call FireBall
    jmp keyboard_done

keyboard_done:
    ret
CheckKeyboardState ENDP



;----------------------------------------pause fuctionality----------------

pauseGame PROC
    ; Clear the screen for pause screen
    call clrscr
    
    ; Print the pause message
    mov edx, offset pauseMessage
    mgotoxy 40, 5                  ; Position the message in the center
    call WriteString

    ; Display the pause menu options
    mov edx, offset pauseMenu1
    mgotoxy 40, 7
    call WriteString

    mov edx, offset pauseMenu2
    mgotoxy 40, 8
    call WriteString

waitForPauseInput:
    ; Wait for user input (P to return, ESC to exit)
    call readchar
    cmp al, 'p'                    ; Check if 'P' is pressed
    je resumeGame                  ; Resume the game if 'P' is pressed

    cmp al, 27                     ; Check if ESC (ASCII 27) is pressed
    je exitGame                    ; Exit the game if ESC is pressed

    jmp waitForPauseInput          ; Keep waiting for valid input

resumeGame:
    ; Clear pause screen and return to the game screen
    call clrscr
    ret                            ; Return to the calling procedure (game screen)

exitGame:
    exit                           ; Exit the program
pauseGame ENDP



;------------------------------fire ball-----------------------------------



FireBall PROC

    ; Preserve all registers
    pushad

    ; Check initial player position and direction
    mov dl, xPos     ; Starting X position
    mov dh, yPos     ; Starting Y position

    ; Initialize fire variables
    mov xDir, 0
    mov yDir, 0

    ; Determine fire direction
    mov al, direction
    
    ; Direction mapping
    cmp al, "w"      ; Up
    je fire_up
    cmp al, "s"      ; Down
    je fire_down
    cmp al, "a"      ; Left
    je fire_left
    cmp al, "d"      ; Right
    je fire_right
    cmp al, "h"      ; Up-Left
    je fire_upleft
    cmp al, "j"      ; Up-Right
    je fire_upright
    cmp al, "n"      ; Down-Left
    je fire_downleft
    cmp al, "m"      ; Down-Right
    je fire_downright

    jmp end_fireball

   


fire_up:
    mov xDir, 0
    mov yDir, -1
    jmp fire_draw

fire_down:
    mov xDir, 0
    mov yDir, 1
    jmp fire_draw

fire_left:
    mov xDir, -1
    mov yDir, 0
    jmp fire_draw

fire_right:
    mov xDir, 1
    mov yDir, 0
    jmp fire_draw

fire_upleft:
    mov xDir, -1
    mov yDir, -1
    jmp fire_draw

fire_upright:
    mov xDir, 1
    mov yDir, -1
    jmp fire_draw

fire_downleft:
    mov xDir, -1
    mov yDir, 1
    jmp fire_draw

fire_downright:
    mov xDir, 1
    mov yDir, 1
    jmp fire_draw

fire_draw:
    ; Set a fixed number of steps for the fireball
    mov ecx, 10      ; Maximum 10 steps
    mov fireball_hit, 0  ; Reset hit flag

fire_loop:
    ; Set fire color
    mov eax, red     
    call SetTextColor

    ; Move cursor to current position
    call GoToXY

    ; Draw fireball symbol
    mov al, '*'
    call WriteChar

    ; Check for ball chain collision
    call CheckBallChainCollision

    ; Check if fireball hit a ball
    cmp fireball_hit, 1
    je handle_ball_hit

    ; Small delay to make trajectory visible
    mov eax, 50
    call Delay

    ; Erase previous position
    call GoToXY
    mov al, ' '
    call WriteChar

    ; Update position
    add dl, xDir
    add dh, yDir

    ; Boundary checks
    cmp dl, 5        ; Left boundary
    jl end_fireball
    cmp dl, 100      ; Right boundary
    jg end_fireball
    cmp dh, 5        ; Top boundary
    jl end_fireball
    cmp dh, 27       ; Bottom boundary
    jg end_fireball

    ; Continue loop
    loop fire_loop
    jmp end_fireball

handle_ball_hit:
    ; Call procedure to handle ball chain modification
    call ModifyBallChain

end_fireball:
    ; Increment score after 1 second
    mov eax, 1000    ; 1000 milliseconds = 1 second
    call Delay
    
    ; Increment score
    inc scorecount
    
    ; Update score display
    call score

    ; Restore default color
    mov eax, white
    call SetTextColor

    ; Restore registers
    popad
    ret



FireBall ENDP


; Collision detection procedure
CheckBallChainCollision PROC
    ; Save registers
    push eax
    push ebx
    push ecx
    push edx

    ; Loop through ball chain
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
    mov ebx, offset ballchainColor

check_collision_loop:
    ; Compare fireball position with ball position
    mov al, [esi]
    mov ah, [edi]
    
    ; Check if fireball is at the same position as a ball
    cmp al, dl
    jne next_ball
    cmp ah, dh
    jne next_ball

    ; Collision detected
    mov fireball_hit, 1
    mov al, [ebx]    ; Get color of hit ball
    mov hit_ball_color, al

    jmp end_collision_check

next_ball:
    ; Move to next ball
    add esi, 4
    add edi, 4
    add ebx, 4
    loop check_collision_loop

end_collision_check:
    ; Restore registers
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
CheckBallChainCollision ENDP


; Procedure to modify ball chain after hit
ModifyBallChain PROC
    ; Save registers
    pushad

    ; Find balls of the same color around the hit ball
    mov ecx, numballs
    mov esi, offset ballchainColor
    mov edi, offset ballchainX
    mov ebx, offset ballchainY

    ; Variables to track consecutive same-color balls
    mov consecutive_count, 1
    mov current_index, 0

check_consecutive_loop:
    ; Compare current ball color with hit ball color
    mov al, hit_ball_color
    mov ah, [esi]
    
    cmp al, ah
    je increment_consecutive
    
    ; Reset consecutive count if color different
    mov consecutive_count, 1
    jmp next_ball

increment_consecutive:
    inc consecutive_count
    
    ; Check if 3 or more consecutive balls of same color
    cmp consecutive_count, 3
    jge remove_consecutive_balls

next_ball:
    ; Move to next ball
    add esi, 4
    add edi, 4
    add ebx, 4
    inc current_index
    loop check_consecutive_loop

    jmp end_modify_chain

remove_consecutive_balls:
    ; Remove 3 consecutive balls of same color
    ; Adjust ball chain length and positions
    sub numballs, 3
    
    ; Shift remaining balls
    ; (Implementation depends on your specific ball chain structure)

end_modify_chain:
    ; Restore registers
    popad
    ret
ModifyBallChain ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


ballchainupdate2 PROC
    ; Clear current positions
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
clearing_loop:
    mov dl, [esi]
    mov dh, [edi]
    call gotoxy
    mov al, emptysymbol
    call writechar
    inc esi
    inc edi
    loop clearing_loop

    ; Update positions based on direction
    mov al, directionflag
    cmp al, 0
    je move_down
    cmp al, 1
    je move_right
    cmp al, 2
    je move_down_again
    cmp al, 3
    je move_left
    cmp al, 4
    je move_up

; Downwards (first segment)
move_down:
    mov ecx, numballs
    dec ecx
move_down_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_down_loop

    mov esi, offset ballchainY
    inc byte ptr [esi]                 ; Move head down
    cmp byte ptr [esi], 3              ; Check if reached y=3
    jge switch_to_right
    jmp drawballs

; Rightwards
move_right:
    mov ecx, numballs
    dec ecx
move_right_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_right_loop

    mov esi, offset ballchainX
    inc byte ptr [esi]                 ; Move head right
    cmp byte ptr [esi], 122            ; Check if reached x=122
    jge switch_to_down_again
    jmp drawballs

; Downwards again
move_down_again:
    mov ecx, numballs
    dec ecx
move_down_again_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_down_again_loop

    mov esi, offset ballchainY
    inc byte ptr [esi]                 ; Move head down
    cmp byte ptr [esi], 33             ; Check if reached y=33
    jge switch_to_left
    jmp drawballs

; Leftwards
move_left:
    mov ecx, numballs
    dec ecx
move_left_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_left_loop

    mov esi, offset ballchainX
    dec byte ptr [esi]                 ; Move head left
    cmp byte ptr [esi], 52             ; Check if reached x=52
    jle switch_to_up
    jmp drawballs

; Upwards
move_up:
    mov ecx, numballs
    dec ecx
move_up_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_up_loop

    comment @

    mov esi, offset ballchainY
    dec byte ptr [esi]                 ; Move head up
    cmp byte ptr [esi], 0              ; Check if reached y=0
    jle switch_to_down
    jmp drawballs


    @


    
    mov esi, offset ballchainY
    dec byte ptr [esi]                 ; Move head up
    cmp byte ptr [esi], 8              ; Check if reached y=8
    je reduce_life                     ; If y == 8, reduce life

    cmp byte ptr [esi], 0              ; Check if reached y=0
    jle switch_to_down
    jmp drawballs

reduce_life:
    ; Reduce lives by 1
    dec byte ptr [lifecountLevel2]

    ; Update lives display
    call life

    ; Check if lives are 0 (game over)
    cmp byte ptr [lifecountLevel2], 0
    je game_over

    ; Continue game loop
    jmp drawballs

; Switch directions
switch_to_right:
    mov directionflag, 1
    jmp drawballs

switch_to_down_again:
    mov directionflag, 2
    jmp drawballs

switch_to_left:
    mov directionflag, 3
    jmp drawballs

switch_to_up:
    mov directionflag, 4
    jmp drawballs

switch_to_down:
    mov directionflag, 0
    jmp drawballs

; Draw the balls
drawballs:
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
    mov ebx, offset ballcolor
draw_loop:
    cmp ecx, 0
    jle end_draw

    mov dl, [esi]
    mov dh, [edi]
    call gotoxy

    mov al, [ebx]
    call SetTextColor

    mov al, ballsymbol
    call writechar

    inc esi
    inc edi
    inc ebx
    dec ecx
    jmp draw_loop


game_over:
	; Game over message

    call clrscr
    mwrite "Game Over",0

	call Crlf

	

	; Return to main menu
	call mainmenu

end_draw:
    ret
ballchainupdate2 ENDP
;-------------------------------BALL ChAIN UPDATE----------------------------------


ballchainupdate PROC
    ; Clear current positions
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
clearing_loop:
    mov dl, [esi]
    mov dh, [edi]
    call gotoxy
    mov al, emptysymbol
    call writechar
    inc esi
    inc edi
    loop clearing_loop

    ; Update positions based on direction
    mov al, directionflag
    cmp al, 0
    je move_down
    cmp al, 1
    je move_right
    cmp al, 2
    je move_down_again
    cmp al, 3
    je move_left
    cmp al, 4
    je move_up

; Downwards (first segment)
move_down:
    mov ecx, numballs
    dec ecx
move_down_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_down_loop

    mov esi, offset ballchainY
    inc byte ptr [esi]                 ; Move head down
    cmp byte ptr [esi], 3              ; Check if reached y=3
    jge switch_to_right
    jmp drawballs

; Rightwards
move_right:
    mov ecx, numballs
    dec ecx
move_right_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_right_loop

    mov esi, offset ballchainX
    inc byte ptr [esi]                 ; Move head right
    cmp byte ptr [esi], 122            ; Check if reached x=122
    jge switch_to_down_again
    jmp drawballs

; Downwards again
move_down_again:
    mov ecx, numballs
    dec ecx
move_down_again_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_down_again_loop

    mov esi, offset ballchainY
    inc byte ptr [esi]                 ; Move head down
    cmp byte ptr [esi], 33             ; Check if reached y=33
    jge switch_to_left
    jmp drawballs

; Leftwards
move_left:
    mov ecx, numballs
    dec ecx
move_left_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_left_loop

    mov esi, offset ballchainX
    dec byte ptr [esi]                 ; Move head left
    cmp byte ptr [esi], 52             ; Check if reached x=52
    jle switch_to_up
    jmp drawballs

; Upwards
move_up:
    mov ecx, numballs
    dec ecx
move_up_loop:
    mov esi, offset ballchainX
    add esi, ecx
    mov edi, offset ballchainY
    add edi, ecx

    mov al, [esi-1]
    mov [esi], al
    mov al, [edi-1]
    mov [edi], al

    loop move_up_loop

    comment @

    mov esi, offset ballchainY
    dec byte ptr [esi]                 ; Move head up
    cmp byte ptr [esi], 0              ; Check if reached y=0
    jle switch_to_down
    jmp drawballs


    @


    
    mov esi, offset ballchainY
    dec byte ptr [esi]                 ; Move head up
    cmp byte ptr [esi], 8              ; Check if reached y=8
    je reduce_life                     ; If y == 8, reduce life

    cmp byte ptr [esi], 0              ; Check if reached y=0
    jle switch_to_down
    jmp drawballs

reduce_life:
    ; Reduce lives by 1
    dec byte ptr [lifecountLevel1]

    ; Update lives display
    call life

    ; Check if lives are 0 (game over)
    cmp byte ptr [lifecountLevel1], 0
    je game_over

    ; Continue game loop
    jmp drawballs

; Switch directions
switch_to_right:
    mov directionflag, 1
    jmp drawballs

switch_to_down_again:
    mov directionflag, 2
    jmp drawballs

switch_to_left:
    mov directionflag, 3
    jmp drawballs

switch_to_up:
    mov directionflag, 4
    jmp drawballs

switch_to_down:
    mov directionflag, 0
    jmp drawballs

; Draw the balls
drawballs:
    mov ecx, numballs
    mov esi, offset ballchainX
    mov edi, offset ballchainY
    mov ebx, offset ballcolor
draw_loop:
    cmp ecx, 0
    jle end_draw

    mov dl, [esi]
    mov dh, [edi]
    call gotoxy

    mov al, [ebx]
    call SetTextColor

    mov al, ballsymbol
    call writechar

    inc esi
    inc edi
    inc ebx
    dec ecx
    jmp draw_loop


game_over:
	; Game over message

    call clrscr
    mwrite "Game Over",0

	call Crlf

	

	; Return to main menu
	call mainmenu

end_draw:
    ret
ballchainupdate ENDP



;----------------------------------PATH----------------------------------


path proc
;--------------------------------------
mov ax,118
 mov consoleCursorPos.X, ax
mov consoleCursorPos.Y, 6
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

 mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 7
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


 mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 8
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 9
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 10
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 11
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 12
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 13
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 14
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 15
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 16
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 17
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 18
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 19
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 20
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 21
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 22
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 23
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 24
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 25
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 26
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 27
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 28
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 29
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 30
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 118
mov consoleCursorPos.Y, 31
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf






;----------------very above line-------------------

mov consoleCursorPos.X, 97
mov consoleCursorPos.Y, 0
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 97
mov consoleCursorPos.Y, 1
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 97
mov consoleCursorPos.Y, 2
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 97
mov consoleCursorPos.Y, 3
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 97
mov consoleCursorPos.Y, 4
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

;------------single top %------------------------

mov consoleCursorPos.X, 105
mov consoleCursorPos.Y, 0
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

;----------------very right line-------------------


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 7
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 8
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 9
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 10
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 11
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 12
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 13
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 14
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf



mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 15
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 16
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 17
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 18
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 19
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 20
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 21
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 22
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 23
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 24
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 25
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 26
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 27
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 28
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 29
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 30
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 31
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 32
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 33
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 34
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

;--------------------second last down line----------------


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 31
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border5
call WriteString
call Crlf

;--------------------right line-------------------


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 7
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 8
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 9
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 10
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 11
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 12
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 13
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 14
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf



mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 15
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 16
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 17
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 18
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 19
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 20
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 21
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 22
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 23
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 24
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 25
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 26
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 27
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 28
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 29
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 57
mov consoleCursorPos.Y, 30
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf




;------------------straight line-------------------


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 1
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 2
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 3
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 4
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 5
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf




mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 6
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 7
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 8
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 9
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 10
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 11
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 12
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 13
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 14
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 15
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 16
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 17
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 18
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 19
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 20
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf


mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 21
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 22
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 23
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 24
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 25
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString

call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 26
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 27
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 28
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 29
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 30
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 31
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 32
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 33
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

mov consoleCursorPos.X, 127
mov consoleCursorPos.Y, 34
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border2
call WriteString
call Crlf

;---------------------------------border1 printing

mov cx,97
mov ax,5
 mov consoleCursorPos.X, cx
mov consoleCursorPos.Y, ax
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border1
call WriteString
call Crlf

;---------------------------------border3 printing
 mov consoleCursorPos.X, 105
mov consoleCursorPos.Y, 1
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border3
call WriteString
call Crlf

;--------------------------esc print
 mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 1
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline1
call WriteString
call Crlf

mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 2
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline2
call WriteString
call Crlf


mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 3
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline3

call WriteString
call Crlf
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;


;-------------down line------------------------

mov consoleCursorPos.X, 48
mov consoleCursorPos.Y, 35
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset border4
call WriteString
call Crlf



ret

path endp




;--------------------------------bird printing 
bird proc


mov eax, green 
call SetTextColor


mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 2
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird1
call WriteString
call Crlf

mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 3
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird2
call WriteString
call Crlf

mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 4
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird3
call WriteString
call Crlf

mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 5
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird4
call WriteString
call Crlf

mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 6
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird5
call WriteString
call Crlf

mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 7
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird6
call WriteString
call Crlf



mov consoleCursorPos.X, 31
mov consoleCursorPos.Y, 8
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset bird7
call WriteString
call Crlf

mov eax, white
call SetTextColor


ret
bird endp




ClearScreenArea MACRO startX, startY, width, height
    LOCAL clear_row, clear_loop
   
    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
   
    push ecx
    push esi
   
    ; Set initial cursor position
    mov consoleCursorPos.X, startX
    mov consoleCursorPos.Y, startY
   
    mov ecx, height        ; Number of rows to clear
clear_row:
    push ecx
   
    ; Use the console handle just retrieved
    INVOKE SetConsoleCursorPosition, eax, consoleCursorPos
   
    ; Prepare to write space characters
    mov esi, 0             ; Counter for width
    mov al, ' '            ; Space character to clear
clear_loop:
    call WriteChar
    inc esi
    cmp esi, width
    jl clear_loop
   
    ; Move to next row
    inc consoleCursorPos.Y
    pop ecx
    loop clear_row
   
    pop esi
    pop ecx
ENDM











;---------------------------------player--------------------
player proc
 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 13
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player1
call WriteString
call Crlf

 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 14
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player2
call WriteString
call Crlf


 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 15
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player3
call WriteString
call Crlf


 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 16
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player4
call WriteString
call Crlf

 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 17
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player5
call WriteString
call Crlf

 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 18
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player6
call WriteString
call Crlf

 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 19
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player7
call WriteString
call Crlf

 mov consoleCursorPos.X, 80
mov consoleCursorPos.Y, 20
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset player8
call WriteString
call Crlf


ret
player endp


;-----------------------------------------------player_right---------------

playerRight PROC


    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE

    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax

    ; Initialize the starting position
    mov consoleCursorPos.X, 77
    mov consoleCursorPos.Y, 12


     ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right0
    call WriteString
    call Crlf

    ; First line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right1
    call WriteString
    call Crlf

    ; Second line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right2
    call WriteString
    call Crlf

    ; Third line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right3
    call WriteString
    call Crlf

    ; Fourth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right4
    call WriteString
    call Crlf

    ; Fifth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right5
    call WriteString
    call Crlf

    ; Sixth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right6
    call WriteString
    call Crlf

    ; Seventh line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right7
    call WriteString
    call Crlf

        ; Eigth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_right8
    call WriteString
    call Crlf

    ret
playerRight ENDP



;---------------------------------player_left--------------------

playerLeft PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
   
    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax
   
    ; Positioning and writing first line
    mov consoleCursorPos.X, 77
    mov consoleCursorPos.Y, 12


    ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left0
    call WriteString
    call Crlf


    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left1
    call WriteString
    call Crlf
   
    ; Second line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left2
    call WriteString
    call Crlf
   
    ; Third line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left3
    call WriteString
    call Crlf
   
    ; Fourth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left4
    call WriteString
    call Crlf
   
    ; Fifth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left5
    call WriteString
    call Crlf
   
    ; Sixth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left6
    call WriteString
    call Crlf
   
    ; Seventh line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_left7
    call WriteString
    call Crlf
   
    ret
playerLeft ENDP

;---------------------------------player_UP--------------------

playerUp PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
   
    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax
   
    ; Initialize the starting position
    mov consoleCursorPos.X, 77
    mov consoleCursorPos.Y, 12



      ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up0
    call WriteString
    call Crlf

   
    ; First line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up1
    call WriteString
    call Crlf

    ; Second line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up2
    call WriteString
    call Crlf

    ; Third line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up3
    call WriteString
    call Crlf

    ; Fourth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up4
    call WriteString
    call Crlf

    ; Fifth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up5
    call WriteString
    call Crlf

    ; Sixth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up6
    call WriteString
    call Crlf

    ; Seventh line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_up7
    call WriteString
    call Crlf

    ret
playerUp ENDP


;---------------------------------playerdown--------------------

playerDown PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
   
    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax

    ; Initialize the starting position
    mov consoleCursorPos.X, 77
    mov consoleCursorPos.Y, 12


      ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down00
    call WriteString
    call Crlf

        ; Zero line
        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down0
    call WriteString
    call Crlf


    ; First line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down1
    call WriteString
    call Crlf

    ; Second line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down2
    call WriteString
    call Crlf

    ; Third line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down3
    call WriteString
    call Crlf

    ; Fourth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down4
    call WriteString
    call Crlf

    ; Fifth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down5
    call WriteString
    call Crlf

    ; Sixth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down6
    call WriteString
    call Crlf

    ; Seventh line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_down7
    call WriteString
    call Crlf
 
    ret
playerDown ENDP


;---------------------------------player_upright--------------------
playerUpRight PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE

    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax

    ; Initialize the starting position
    mov consoleCursorPos.X, 76
    mov consoleCursorPos.Y, 12


      ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright0
    call WriteString
    call Crlf

    ; First line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright1
    call WriteString
    call Crlf

    ; Second line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright2
    call WriteString
    call Crlf

    ; Third line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright3
    call WriteString
    call Crlf

    ; Fourth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright4
    call WriteString
    call Crlf

    ; Fifth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright5
    call WriteString
    call Crlf

    ; Sixth line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright6
    call WriteString
    call Crlf

    ; Seventh line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upright7
    call WriteString
    call Crlf

    ret
playerUpRight ENDP




;---------------------------------player_downright--------------------
playerDownRight PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE

    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax

    ; Initialize the starting position
    mov consoleCursorPos.X, 76
    mov consoleCursorPos.Y, 12


      ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright0
    call WriteString
    call Crlf

    ; Line 1
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright1
    call WriteString
    call Crlf

    ; Line 2
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright2
    call WriteString
    call Crlf

    ; Line 3
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright3
    call WriteString
    call Crlf

    ; Line 4
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright4
    call WriteString
    call Crlf

    ; Line 5
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright5
    call WriteString
    call Crlf

    ; Line 6
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright6
    call WriteString
    call Crlf

    ; Line 7
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downright7
    call WriteString
    call Crlf

    ret
playerDownRight ENDP

;---------------------------------player_upleft--------------------
playerUpLeft PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE

    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax

    ; Initialize the starting position
    mov consoleCursorPos.X, 76
    mov consoleCursorPos.Y, 12

      ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft0
    call WriteString
    call Crlf

    ; Line 1
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft1
    call WriteString
    call Crlf

    ; Line 2
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft2
    call WriteString
    call Crlf

    ; Line 3
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft3
    call WriteString
    call Crlf

    ; Line 4
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft4
    call WriteString
    call Crlf

    ; Line 5
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft5
    call WriteString
    call Crlf

    ; Line 6
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft6
    call WriteString
    call Crlf

    ; Line 7
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_upleft7
    call WriteString
    call Crlf

    ret
playerUpLeft ENDP

;---------------------------------playerdownleft--------------------

playerDownLeft PROC

    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE

    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax

    ; Initialize the starting position
    mov consoleCursorPos.X, 76
    mov consoleCursorPos.Y, 12

      ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft00
    call WriteString
    call Crlf

        ; Zero line

        inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft0
    call WriteString
    call Crlf

    ; Line 1
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft1
    call WriteString
    call Crlf

    ; Line 2
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft2
    call WriteString
    call Crlf

    ; Line 3
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft3
    call WriteString
    call Crlf

    ; Line 4
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft4
    call WriteString
    call Crlf

    ; Line 5
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft5
    call WriteString
    call Crlf

    ; Line 6
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft6
    call WriteString
    call Crlf

    ; Line 7
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET player_downleft7
    call WriteString
    call Crlf

    ret
playerDownLeft ENDP

comment @
activatePause PROC
    ; Highlight pause box (make it green)
    mov eax, green            ; Set text color to green
    call settextcolor

    ; Reprint pause box in green
    mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 1
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline1
call WriteString
call Crlf

mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 2
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline2
call WriteString
call Crlf


mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 3
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline3

call WriteString
call Crlf

    ; Display pause menu
    mov edx, offset pauseMessage1    ; "Return to Game (Press P)"
    mov consoleCursorPos.X, 70
    mov consoleCursorPos.Y, 10
    INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
    call WriteString

    mov edx, offset pauseMessage2    ; "Exit (Press ESC)"
    mov consoleCursorPos.X, 70
    mov consoleCursorPos.Y, 11
    INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
    call WriteString

pauseInput:
    call ReadKey                     ; Wait for key press
    cmp al, 'P'                      ; Check if 'P' is pressed
    je resumeGame
    cmp al, 27                       ; Check if ESC (ASCII 27) is pressed
    je exitinggame
    jmp pauseInput                   ; Keep waiting for valid input

resumeGame:
    ; Restore pause box to original color (white)
    mov eax, white
    call settextcolor

    ; Redraw the pause box in white
     mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 1
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline1
call WriteString
call Crlf

mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 2
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline2
call WriteString
call Crlf


mov consoleCursorPos.X, 157
mov consoleCursorPos.Y, 3
INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
mov edx, offset escline3

call WriteString
call Crlf

    ; Clear pause menu
    mov edx, offset clearLine
    mov consoleCursorPos.X, 70
    mov consoleCursorPos.Y, 10
    INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
    call WriteString

    mov consoleCursorPos.X, 70
    mov consoleCursorPos.Y, 11
    INVOKE SetConsoleCursorPosition, ebx, consoleCursorPos
    call WriteString

    ret

    exitinggame:
; Exit the game
exit

activatePause ENDP
@


handle_pause PROC
    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax
    
    ; Initialize the starting position
    mov consoleCursorPos.X, 3
    mov consoleCursorPos.Y, 14

    ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing1
    call WriteString
    call Crlf

    ; Increment Y for each subsequent line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing2
    call WriteString
    call Crlf

    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing3
    call WriteString
    call Crlf

    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing4
    call WriteString
    call Crlf

     inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing5
    call WriteString
    call Crlf

     inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing6
    call WriteString
    call Crlf

     inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET pausing7
    call WriteString
    call Crlf
    ret



handle_pause ENDP


    tester proc 
    call FireBall
    ret
    tester endp


    
resuming PROC
    ; Get console handle
    INVOKE GetStdHandle, STD_OUTPUT_HANDLE
    ; Store console handle in a pre-defined variable
    mov consoleHandle, eax
    
    ; Initialize the starting position
    mov consoleCursorPos.X, 3
    mov consoleCursorPos.Y, 14

    ; Zero Zero line
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank1
    call WriteString
    call Crlf

    ; Increment Y for each subsequent line
    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank2
    call WriteString
    call Crlf

    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank3
    call WriteString
    call Crlf

    inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank4
    call WriteString
    call Crlf

     inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank5
    call WriteString
    call Crlf

     inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank6
    call WriteString
    call Crlf

     inc consoleCursorPos.Y
    INVOKE SetConsoleCursorPosition, consoleHandle, consoleCursorPos
    mov edx, OFFSET blank7
    call WriteString
    call Crlf
    ret

    resuming endp


end main