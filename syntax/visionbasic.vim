" Vim syntax file
" Language:    Vision BASIC (compiled BASIC for the Commodore 64)
" URL:         https://www.visionbasic.net
" Generated:   from the C64 IDE VisionBASIC 1.1 plugin definition.
"              Token table extracted from VISION BASIC.VEX ($AC31);
"              keyword docs from the Vision BASIC Cheat Sheet.
" NOTE:        Generated file — regenerate rather than editing by hand.
scriptencoding utf-8

if exists('b:current_syntax')
  finish
endif

" Vision BASIC listings are traditionally upper case, but accept either.
syntax case ignore
syntax sync minlines=50

" ─── Variables ─────────────────────────────────────────────────────────────────
" Whole names, however long. THEN is the exception: `IFD<SCRTHEN100`.
syntax match vbVariable /\a\%(\%(THEN\)\@![[:alnum:]!@#%&?]\)*/
syntax match vbStringVar /\a\%(\%(THEN\)\@![[:alnum:]!@#%&?]\)*\$/
syntax match vbProcCall /\a[[:alnum:]!@#%&?]*\ze\.\s*[[:alnum:]\"$]/

" ─── Numbers ───────────────────────────────────────────────────────────────────
syntax match vbNumber /\d\+\%(\.\d\+\)\=/
syntax match vbHexNumber /\$\x\+/
syntax match vbBinNumber /%[01]\+/
syntax match vbPi /\%d960/
syntax match vbLineNumber /^\s*\d\+/

" ─── Keywords, shortest first so that FREQ beats FRE ───────────────────────────
syntax match vbRepeat /DO/
syntax match vbMathKeyword /FN/
syntax match vbConditional /IF/
syntax match vbStatement /ON/
syntax match vbOperator /OR/
syntax match vbRepeat /TO/
syntax match vbMathKeyword /ABS/
syntax match vbMathKeyword /ADD/
syntax match vbOperator /AND/
syntax match vbStringFunc /ASC/
syntax match vbUnimplemented /ATN/
syntax match vbType /CLR/
syntax match vbScreenKeyword /CLS/
syntax match vbIOKeyword /CMD/
syntax match vbUnimplemented /COS/
syntax match vbMathKeyword /DEC/
syntax match vbType /DEF/
syntax match vbType /DIM/
syntax match vbIOKeyword /DIR/
syntax match vbStatement /END/
syntax match vbOperator /EOR/
syntax match vbUnimplemented /EXP/
syntax match vbRepeat /FOR/
syntax match vbUnimplemented /FRE/
syntax match vbIOKeyword /GET/
syntax match vbMathKeyword /INC/
syntax match vbMathKeyword /INT/
syntax match vbIOKeyword /JOY/
syntax match vbStringFunc /LEN/
syntax match vbType /LET/
syntax match vbScreenKeyword /LOC/
syntax match vbUnimplemented /LOG/
syntax match vbGraphicsKeyword /MOB/
syntax match vbEditKeyword /NEW/
syntax match vbOperator /NOT/
syntax match vbEditKeyword /OLD/
syntax match vbUnimplemented /POS/
syntax match vbMathKeyword /RND/
syntax match vbEditKeyword /RUN/
syntax match vbMathKeyword /SGN/
syntax match vbUnimplemented /SIN/
syntax match vbScreenKeyword /SPC/
syntax match vbUnimplemented /SQR/
syntax match vbType /SUB/
syntax match vbAsmKeyword /SYS/
syntax match vbScreenKeyword /TAB/
syntax match vbType /TAG/
syntax match vbUnimplemented /TAN/
syntax match vbUnimplemented /USR/
syntax match vbStringFunc /VAL/
syntax match vbSoundKeyword /VOL/
syntax match vbSoundKeyword /ADSR/
syntax match vbEditKeyword /AUTO/
syntax match vbMemoryKeyword /BANK/
syntax match vbStringFunc /CHR\$/
syntax match vbMemoryKeyword /CODE/
syntax match vbEditKeyword /COMP/
syntax match vbEditKeyword /CONT/
syntax match vbMemoryKeyword /COPY/
syntax match vbSystemKeyword /DATA/
syntax match vbEditKeyword /DESC/
syntax match vbIOKeyword /DISK/
syntax match vbType /DUBL/
syntax match vbStringFunc /DUP\$/
syntax match vbConditional /ELSE/
syntax match vbEditKeyword /EXEC/
syntax match vbSystemKeyword /FAST/
syntax match vbIOKeyword /FILE/
syntax match vbMemoryKeyword /FILL/
syntax match vbEditKeyword /FIND/
syntax match vbMathKeyword /FRAC/
syntax match vbSoundKeyword /FREQ/
syntax match vbIOKeyword /GET#/
syntax match vbStatement /GOTO/
syntax match vbMathKeyword /HALF/
syntax match vbEditKeyword /HALT/
syntax match vbMathKeyword /JOIN/
syntax match vbGraphicsKeyword /LINE/
syntax match vbEditKeyword /LIST/
syntax match vbEditKeyword /LITE/
syntax match vbIOKeyword /LOAD/
syntax match vbStringFunc /MID\$/
syntax match vbRepeat /NEXT/
syntax match vbIOKeyword /OPEN/
syntax match vbScreenKeyword /PANX/
syntax match vbScreenKeyword /PANY/
syntax match vbStatement /PASS/
syntax match vbMemoryKeyword /PEEK/
syntax match vbGraphicsKeyword /PLOT/
syntax match vbMemoryKeyword /POKE/
syntax match vbIOKeyword /POLL/
syntax match vbEditKeyword /PREV/
syntax match vbStatement /PROC/
syntax match vbEditKeyword /QUIT/
syntax match vbSystemKeyword /READ/
syntax match vbIOKeyword /SAVE/
syntax match vbStatement /SEND/
syntax match vbSystemKeyword /SLOW/
syntax match vbRepeat /STEP/
syntax match vbStatement /STOP/
syntax match vbStringFunc /STR\$/
syntax match vbMemoryKeyword /SWAP/
syntax match vbConditional /THEN/
syntax match vbStatement /TRAP/
syntax match vbSystemKeyword /WAIT/
syntax match vbSoundKeyword /WAVE/
syntax match vbAsmKeyword /ASSEM/
syntax match vbAsmKeyword /BASIC/
syntax match vbScreenKeyword /BLANK/
syntax match vbMemoryKeyword /BYTES/
syntax match vbScreenKeyword /CATCH/
syntax match vbSystemKeyword /CLOCK/
syntax match vbIOKeyword /CLOSE/
syntax match vbSystemKeyword /DEBUG/
syntax match vbEditKeyword /ERROR/
syntax match vbMemoryKeyword /FETCH/
syntax match vbStatement /GOSUB/
syntax match vbIOKeyword /GSAVE/
syntax match vbGraphicsKeyword /HLINE/
syntax match vbIOKeyword /INPUT/
syntax match vbAsmKeyword /LABEL/
syntax match vbStringFunc /LEFT\$/
syntax match vbEditKeyword /LLIST/
syntax match vbType /LOCAL/
syntax match vbGraphicsKeyword /MOBXY/
syntax match vbScreenKeyword /MULTI/
syntax match vbSystemKeyword /PAUSE/
syntax match vbEditKeyword /PLIST/
syntax match vbStatement /POINT/
syntax match vbScreenKeyword /PRINT/
syntax match vbSoundKeyword /PULSE/
syntax match vbEditKeyword /RENUM/
syntax match vbGraphicsKeyword /SHAPE/
syntax match vbMathKeyword /SPLIT/
syntax match vbAsmKeyword /START/
syntax match vbMemoryKeyword /STASH/
syntax match vbStatement /TREND/
syntax match vbGraphicsKeyword /VLINE/
syntax match vbEditKeyword /VLIST/
syntax match vbSoundKeyword /VOICE/
syntax match vbMathKeyword /WHOLE/
syntax match vbGraphicsKeyword /BITMAP/
syntax match vbGraphicsKeyword /BMPCLR/
syntax match vbGraphicsKeyword /BMPCOL/
syntax match vbGraphicsKeyword /BMPLOC/
syntax match vbIOKeyword /BUTTON/
syntax match vbScreenKeyword /COLORS/
syntax match vbSoundKeyword /CUTOFF/
syntax match vbEditKeyword /DELETE/
syntax match vbGraphicsKeyword /DETECT/
syntax match vbMemoryKeyword /DETEXT/
syntax match vbIOKeyword /DEVICE/
syntax match vbMathKeyword /DOUBLE/
syntax match vbSoundKeyword /FILTER/
syntax match vbType /GLOBAL/
syntax match vbIOKeyword /INPUT#/
syntax match vbSystemKeyword /INTEND/
syntax match vbGraphicsKeyword /LIMITS/
syntax match vbEditKeyword /LISTER/
syntax match vbGraphicsKeyword /MOBCLR/
syntax match vbGraphicsKeyword /MOBCOL/
syntax match vbGraphicsKeyword /MOBEXP/
syntax match vbGraphicsKeyword /MOBPAT/
syntax match vbGraphicsKeyword /MOBSET/
syntax match vbEditKeyword /MODULE/
syntax match vbScreenKeyword /NORMAL/
syntax match vbIOKeyword /PADBUT/
syntax match vbIOKeyword /PADDLE/
syntax match vbIOKeyword /PRINT#/
syntax match vbMathKeyword /RANDOM/
syntax match vbSystemKeyword /RASTER/
syntax match vbEditKeyword /RESUME/
syntax match vbStatement /RETURN/
syntax match vbStringFunc /RIGHT\$/
syntax match vbSoundKeyword /SIDCLR/
syntax match vbIOKeyword /STATUS/
syntax match vbMemoryKeyword /SWITCH/
syntax match vbIOKeyword /VERIFY/
syntax match vbScreenKeyword /VIDLOC/
syntax match vbGraphicsKeyword /ALLMOBS/
syntax match vbScreenKeyword /CHARPAT/
syntax match vbScreenKeyword /CHARSET/
syntax match vbMathKeyword /COMPARE/
syntax match vbScreenKeyword /COPYSET/
syntax match vbType /DECIMAL/
syntax match vbSystemKeyword /HALTINT/
syntax match vbType /INTEGER/
syntax match vbSystemKeyword /RESTORE/
syntax match vbMemoryKeyword /REUPEEK/
syntax match vbMemoryKeyword /REUPOKE/
syntax match vbMemoryKeyword /STRINGS/
syntax match vbSystemKeyword /VERSION/
syntax match vbScreenKeyword /EXTENDED/
syntax match vbIOKeyword /KEYPRESS/
syntax match vbMemoryKeyword /LONGPEEK/
syntax match vbMemoryKeyword /LONGPOKE/
syntax match vbSystemKeyword /STARTINT/
syntax match vbMathKeyword /SUBTRACT/
syntax match vbGraphicsKeyword /COLLISION/
syntax match vbSystemKeyword /INTERRUPT/
syntax match vbScreenKeyword /LOWERCASE/
syntax match vbSystemKeyword /POINT\s*TAG/
syntax match vbScreenKeyword /UPPERCASE/
syntax match vbType /VARIABLES/
syntax match vbEditKeyword /MODULE\s*END/

" ─── Definitions and references ────────────────────────────────────────────────
syntax match vbLabelDef /\%(DESC\s*\d\+\s*,\s*\)\@<=\a[[:alnum:]!@#%&?]*/
syntax match vbLabelDef /\%(\%(TAG\|LABEL\|PROC\)\s*\)\@<=\a[[:alnum:]!@#%&?]*/
syntax match vbLineRef /\%(\%(GOTO\|GOSUB\|THEN\|ELSE\)\s*\)\@<=\d\+/
" Character and sprite rows: `CODE--XXXX--`.
syntax match vbBitPattern /\%(CODE\s*\)\@<=[-.X]\{8,}/

" ─── Strings and comments ──────────────────────────────────────────────────────
syntax region vbString start=/"/ end=/"\|$/ oneline contains=vbPetscii
syntax match vbPetscii contained /{[^}]*}/
syntax region vbComment matchgroup=vbCommentKeyword start=/REM/ end=/$/ oneline contains=vbTodo
" ";" is a comment at the start of a statement; elsewhere in BASIC it is the
" PRINT separator.
syntax match vbMLComment /\%(^\s*\d*\|:\)\@<=\s*;.*$/ contains=vbTodo
syntax keyword vbTodo contained TODO FIXME NOTE XXX HACK

" ─── Assembler ─────────────────────────────────────────────────────────────────
" The closing ] is usually omitted, so the block also ends with the line.
" BASIC may follow on the same line: `[INC KIB:RETURN`.
syntax region vbAsmBlock matchgroup=vbAsmDelimiter start=/\[/ end=/\]\|$/ oneline contains=TOP
syntax match vbAsmMnemonic contained containedin=vbAsmBlock /\%([[:]\s*\)\@<=\%(ADC\|AND\|ASL\|BCC\|BCS\|BEQ\|BIT\|BMI\|BNE\|BPL\|BRK\|BVC\|BVS\|CLC\|CLD\|CLI\|CLV\|CMP\|CPX\|CPY\|DEC\|DEX\|DEY\|EOR\|INC\|INX\|INY\|JMP\|JSR\|LDA\|LDX\|LDY\|LSR\|NOP\|ORA\|PHA\|PHP\|PLA\|PLP\|ROL\|ROR\|RTI\|RTS\|SBC\|SEC\|SED\|SEI\|STA\|STX\|STY\|TAX\|TAY\|TSX\|TXA\|TXS\|TYA\)/
syntax match vbAsmImmediate contained containedin=vbAsmBlock /#/
syntax match vbMLComment contained containedin=vbAsmBlock /;.*$/ contains=vbTodo

" ─── ML-safe commands ────────────────────────────────────────────────────────
" Commands that remain usable inside an ASSEM block. Highlighting is provided
" by the groups above; the list is exposed for :help and for ftplugin use.
let b:visionbasic_ml_safe = ['START', 'GOTO', 'GOSUB', 'RETURN', 'REM', 'TAG', 'PROC', 'MODULE', 'LOCAL', 'GLOBAL', 'ADD', 'SUBTRACT', 'COMPARE', 'HALF', 'DOUBLE', 'VARIABLES', 'HALT', 'RESUME', 'VERSION', 'DEBUG', 'STARTINT', 'RASTER', 'BYTES', 'STRINGS']

" ─── Highlight links ─────────────────────────────────────────────────────────
highlight default link vbLineNumber    Number
highlight default link vbLineRef       Number
highlight default link vbComment       Comment
highlight default link vbCommentKeyword Comment
highlight default link vbMLComment     Comment
highlight default link vbTodo          Todo
highlight default link vbString        String
highlight default link vbStringVar     Identifier
highlight default link vbPetscii       SpecialChar
highlight default link vbHexNumber     Number
highlight default link vbBinNumber     Number
highlight default link vbNumber        Number
highlight default link vbPi            Constant
highlight default link vbAsmBlock      Normal
highlight default link vbAsmDelimiter  Delimiter
highlight default link vbAsmMnemonic   Operator
highlight default link vbAsmImmediate  Delimiter
highlight default link vbLabelDef      Function
highlight default link vbProcCall      Function
highlight default link vbUnimplemented Error
highlight default link vbBitPattern    Constant
highlight default link vbAsmKeyword       PreProc
highlight default link vbEditKeyword      Keyword
highlight default link vbConditional      Conditional
highlight default link vbRepeat           Repeat
highlight default link vbStatement        Statement
highlight default link vbType             Type
highlight default link vbOperator         Operator
highlight default link vbMathKeyword      Function
highlight default link vbStringFunc       Function
highlight default link vbGraphicsKeyword  Special
highlight default link vbSoundKeyword     Special
highlight default link vbScreenKeyword    Special
highlight default link vbMemoryKeyword    Special
highlight default link vbIOKeyword        Keyword
highlight default link vbSystemKeyword    Special

" Legacy group names from earlier releases of this plugin.
highlight default link vbDiskKeyword      vbIOKeyword
highlight default link vbVarKeyword       vbType
highlight default link vbBitmapKeyword    vbGraphicsKeyword
highlight default link vbSpriteKeyword    vbGraphicsKeyword
highlight default link vbInterruptKeyword vbSystemKeyword
highlight default link vbVideoKeyword     vbScreenKeyword
highlight default link vbKeyword          vbStatement
highlight default link vbAsmSwitch        vbAsmKeyword
highlight default link vbSpecial          vbOperator

let b:current_syntax = 'visionbasic'
