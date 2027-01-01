"""Generate vim-visionbasic/syntax/visionbasic.vim from the plugin database."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
import vbdb

OUT = REPO + "/syntax/visionbasic.vim"

# group id -> (syntax group, default highlight link, comment)
GROUPS = {
    "assembler": ("vbAsmKeyword", "PreProc", "Assembler mode switches"),
    "editor": ("vbEditKeyword", "Keyword", "Editor & compiler commands"),
    "conditional": ("vbConditional", "Conditional", "IF / THEN / ELSE"),
    "loop": ("vbRepeat", "Repeat", "FOR / NEXT / TO / STEP / DO"),
    "flow": ("vbStatement", "Statement", "Program flow"),
    "variable": ("vbType", "Type", "Variable declaration & scope"),
    "operator": ("vbOperator", "Operator", "Word operators"),
    "math": ("vbMathKeyword", "Function", "Math commands & functions"),
    "string": ("vbStringFunc", "Function", "String functions"),
    "graphics": ("vbGraphicsKeyword", "Special", "Bitmap & sprite commands"),
    "sound": ("vbSoundKeyword", "Special", "SID sound commands"),
    "screen": ("vbScreenKeyword", "Special", "Text screen commands"),
    "memory": ("vbMemoryKeyword", "Special", "Memory & expansion RAM"),
    "io": ("vbIOKeyword", "Keyword", "Disk, file & input commands"),
    "system": ("vbSystemKeyword", "Special", "System, timing & interrupts"),
}

# Kept so existing colour-scheme overrides do not break.
LEGACY_LINKS = [
    ("vbDiskKeyword", "vbIOKeyword"),
    ("vbVarKeyword", "vbType"),
    ("vbBitmapKeyword", "vbGraphicsKeyword"),
    ("vbSpriteKeyword", "vbGraphicsKeyword"),
    ("vbInterruptKeyword", "vbSystemKeyword"),
    ("vbVideoKeyword", "vbScreenKeyword"),
    ("vbKeyword", "vbStatement"),
    ("vbAsmSwitch", "vbAsmKeyword"),
    ("vbSpecial", "vbOperator"),
]

db = vbdb.load()
L = []
w = L.append


w('" Vim syntax file')
w('" Language:    Vision BASIC (compiled BASIC for the Commodore 64)')
w('" URL:         {}'.format(db["url"]))
w(
    '" Generated:   from the C64 IDE VisionBASIC {} plugin definition.'.format(
        db["version"]
    )
)
w('"              Token table extracted from VISION BASIC.VEX ($AC31);')
w('"              keyword docs from the Vision BASIC Cheat Sheet.')
w('" NOTE:        Generated file — regenerate rather than editing by hand.')
w("scriptencoding utf-8")
w("")
w("if exists('b:current_syntax')")
w("  finish")
w("endif")
w("")
w('" Vision BASIC listings are traditionally upper case, but accept either.')
w("syntax case ignore")
w("syntax sync minlines=50")
w("")


# Vision BASIC is usually written crunched (`MOB0`, `GOSUB9200`, `FORD=0TO7`),
# so everything is a :syntax match without word boundaries (:syntax keyword
# would need them). Names cannot start with a keyword, and the variable match
# consumes whole names, so mid-name text is left alone. Where two matches start
# at the same place the one defined LAST wins, which fixes the order below.
def section(title):
    w(f'" ─── {title} ' + "─" * max(3, 74 - len(title)))


section("Variables")
w('" Whole names, however long. THEN is the exception: `IFD<SCRTHEN100`.')
w(r"syntax match vbVariable /\a\%(\%(THEN\)\@![[:alnum:]!@#%&?]\)*/")
w(r"syntax match vbStringVar /\a\%(\%(THEN\)\@![[:alnum:]!@#%&?]\)*\$/")
w(r"syntax match vbProcCall /\a[[:alnum:]!@#%&?]*\ze\.\s*[[:alnum:]\"$]/")
w("")
section("Numbers")
w(r"syntax match vbNumber /\d\+\%(\.\d\+\)\=/")
w(r"syntax match vbHexNumber /\$\x\+/")
w(r"syntax match vbBinNumber /%[01]\+/")
w(r"syntax match vbPi /\%d960/")
w(r"syntax match vbLineNumber /^\s*\d\+/")
w("")

section("Keywords, shortest first so that FREQ beats FRE")
entries = []
for gid, _label, members in vbdb.groups(db):
    for k in members:
        name = vbdb.display(k["keyword"])
        if k.get("fragment") or name in ("REM", "π"):
            continue
        group = "vbUnimplemented" if k.get("unimplemented") else GROUPS[gid][0]
        entries.append((name, group))
for name, group in sorted(entries, key=lambda e: (len(e[0]), e[0])):
    # MODULE END and POINT TAG may be written with or without the space.
    pat = name.replace("$", r"\$").replace(" ", r"\s*")
    w(f"syntax match {group} /{pat}/")
w("")

section("Definitions and references")
w(r"syntax match vbLabelDef /\%(DESC\s*\d\+\s*,\s*\)\@<=\a[[:alnum:]!@#%&?]*/")
w(r"syntax match vbLabelDef /\%(\%(TAG\|LABEL\|PROC\)\s*\)\@<=\a[[:alnum:]!@#%&?]*/")
w(r"syntax match vbLineRef /\%(\%(GOTO\|GOSUB\|THEN\|ELSE\)\s*\)\@<=\d\+/")
w('" Character and sprite rows: `CODE--XXXX--`.')
w(r"syntax match vbBitPattern /\%(CODE\s*\)\@<=[-.X]\{8,}/")
w("")

section("Strings and comments")
w(r'syntax region vbString start=/"/ end=/"\|$/ oneline contains=vbPetscii')
w(r"syntax match vbPetscii contained /{[^}]*}/")
w(
    r"syntax region vbComment matchgroup=vbCommentKeyword start=/REM/ end=/$/ oneline contains=vbTodo"
)
w('" ";" is a comment at the start of a statement; elsewhere in BASIC it is the')
w('" PRINT separator.')
w(r"syntax match vbMLComment /\%(^\s*\d*\|:\)\@<=\s*;.*$/ contains=vbTodo")
w("syntax keyword vbTodo contained TODO FIXME NOTE XXX HACK")
w("")

section("Assembler")
w('" The closing ] is usually omitted, so the block also ends with the line.')
w('" BASIC may follow on the same line: `[INC KIB:RETURN`.')
w(
    r"syntax region vbAsmBlock matchgroup=vbAsmDelimiter start=/\[/ end=/\]\|$/ oneline contains=TOP"
)
mnemonics = r"\|".join(sorted(db["mnemonics"]))
w(
    r"syntax match vbAsmMnemonic contained containedin=vbAsmBlock"
    + rf" /\%([[:]\s*\)\@<=\%({mnemonics}\)/"
)
w(r"syntax match vbAsmImmediate contained containedin=vbAsmBlock /#/")
w(r"syntax match vbMLComment contained containedin=vbAsmBlock /;.*$/ contains=vbTodo")
w("")

w('" ─── ML-safe commands ────────────────────────────────────────────────────────')
w('" Commands that remain usable inside an ASSEM block. Highlighting is provided')
w('" by the groups above; the list is exposed for :help and for ftplugin use.')
w("let b:visionbasic_ml_safe = [{}]".format(", ".join(f"'{k}'" for k in db["mlSafe"])))
w("")

w('" ─── Highlight links ─────────────────────────────────────────────────────────')
w("highlight default link vbLineNumber    Number")
w("highlight default link vbLineRef       Number")
w("highlight default link vbComment       Comment")
w("highlight default link vbCommentKeyword Comment")
w("highlight default link vbMLComment     Comment")
w("highlight default link vbTodo          Todo")
w("highlight default link vbString        String")
w("highlight default link vbStringVar     Identifier")
w("highlight default link vbPetscii       SpecialChar")
w("highlight default link vbHexNumber     Number")
w("highlight default link vbBinNumber     Number")
w("highlight default link vbNumber        Number")
w("highlight default link vbPi            Constant")
w("highlight default link vbAsmBlock      Normal")
w("highlight default link vbAsmDelimiter  Delimiter")
w("highlight default link vbAsmMnemonic   Operator")
w("highlight default link vbAsmImmediate  Delimiter")
w("highlight default link vbLabelDef      Function")
w("highlight default link vbProcCall      Function")
w("highlight default link vbUnimplemented Error")
w("highlight default link vbBitPattern    Constant")
for group, link, _ in GROUPS.values():
    w(f"highlight default link {group:<18} {link}")
w("")
w('" Legacy group names from earlier releases of this plugin.')
for old, new in LEGACY_LINKS:
    w(f"highlight default link {old:<18} {new}")
w("")
w("let b:current_syntax = 'visionbasic'")

with open(OUT, "w") as fh:
    fh.write("\n".join(L) + "\n")
print("wrote", OUT, len(L), "lines")
