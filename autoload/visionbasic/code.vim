" Line-level parsing of Vision BASIC source.
"
" Vision BASIC is usually written crunched (`GOSUB9200`, `THEN10100`,
" `BNE9270`), so nothing here may rely on a word boundary after a keyword.
scriptencoding utf-8

let s:save_cpo = &cpoptions
set cpoptions&vim

" Blank out strings and comments, byte for byte so that offsets still line up.
" `;` starts a comment only at the start of a statement or inside a [...]
" assembler statement; elsewhere it is the PRINT separator.
function! visionbasic#code#mask(text) abort
  let l:len = strlen(a:text)
  let l:i = matchend(a:text, '^\s*\d*')
  let l:out = strpart(a:text, 0, l:i)
  let l:asm = 0
  let l:previous = ''
  while l:i < l:len
    let l:c = strpart(a:text, l:i, 1)
    if l:c ==# '"'
      let l:close = stridx(a:text, '"', l:i + 1)
      let l:end = l:close < 0 ? l:len : l:close + 1
      let l:out .= repeat(' ', l:end - l:i)
      let l:i = l:end
      let l:previous = '"'
      continue
    endif
    if l:c ==# ';' && (l:asm || l:previous ==# '' || l:previous ==# ':')
      return l:out . repeat(' ', l:len - l:i)
    endif
    if strpart(a:text, l:i, 3) ==? 'REM'
      return l:out . strpart(a:text, l:i, 3) . repeat(' ', l:len - l:i - 3)
    endif
    if l:c ==# '['
      let l:asm = 1
    elseif l:c ==# ']'
      let l:asm = 0
    endif
    if l:c !=# ' ' && l:c !=# "\t"
      let l:previous = l:c
    endif
    let l:out .= l:c
    let l:i += 1
  endwhile
  return l:out
endfunction

" [pattern, which arguments are line numbers: 'all' or the Nth]
let s:references = [
  \ ['\c\%(GOTO\|GOSUB\|THEN\|ELSE\|RESTORE\)', 'all'],
  \ ['\c\%(DESC\|TRAP\|DO\)', 1],
  \ ['\cINTERRUPT', 2],
  \ ['\c\%(JMP\|JSR\|BCC\|BCS\|BEQ\|BMI\|BNE\|BPL\|BVC\|BVS\)', 1],
  \ ]
let s:list = '^\%(\s*\d\+\s*,\)*\s*\d\+'

" Every line-number reference on a line, as [byte offset, number], in order.
function! visionbasic#code#references(text) abort
  let l:code = visionbasic#code#mask(a:text)
  let l:refs = []

  for [l:head, l:which] in s:references
    let l:end = matchend(l:code, l:head)
    while l:end >= 0
      let l:args = matchstr(strpart(l:code, l:end), s:list)
      let l:index = 0
      let l:n = matchstrpos(l:args, '\d\+')
      while l:n[1] >= 0
        let l:index += 1
        if l:which is# 'all' || l:which is l:index
          call add(l:refs, [l:end + l:n[1], l:n[0]])
        endif
        let l:n = matchstrpos(l:args, '\d\+', l:n[2])
      endwhile
      let l:end = matchend(l:code, l:head, l:end)
    endwhile
  endfor

  " POINT var=line  /  POINT TAG a=line,TAG b=line
  let l:point = matchstrpos(l:code, '\cPOINT[^:]*')
  while l:point[1] >= 0
    let l:n = matchstrpos(l:point[0], '=\s*\zs\d\+')
    while l:n[1] >= 0
      call add(l:refs, [l:point[1] + l:n[1], l:n[0]])
      let l:n = matchstrpos(l:point[0], '=\s*\zs\d\+', l:n[2])
    endwhile
    let l:point = matchstrpos(l:code, '\cPOINT[^:]*', l:point[2])
  endwhile

  return sort(l:refs, {a, b -> a[0] - b[0]})
endfunction

" Renumber one line and every line-number reference it contains.
function! visionbasic#code#renumber_line(text, map) abort
  let l:out = a:text
  " Right to left so earlier offsets stay valid.
  for [l:start, l:value] in reverse(visionbasic#code#references(a:text))
    if has_key(a:map, l:value)
      let l:out = strpart(l:out, 0, l:start) . a:map[l:value]
        \ . strpart(l:out, l:start + strlen(l:value))
    endif
  endfor
  let l:own = matchstr(l:out, '^\s*\zs\d\+')
  if has_key(a:map, l:own)
    let l:out = substitute(l:out, '\d\+', a:map[l:own], '')
  endif
  return l:out
endfunction

" The longest name in `names` (a dictionary keyed by upper-case name) that
" `word` starts with, or ''. Names may not start with a keyword, so `MOB0` is
" MOB followed by 0.
function! visionbasic#code#prefix(word, names) abort
  let l:upper = toupper(a:word)
  let l:length = strlen(l:upper)
  while l:length > 1
    let l:head = strpart(l:upper, 0, l:length)
    if has_key(a:names, l:head)
      return l:head
    endif
    let l:length -= 1
  endwhile
  return ''
endfunction

let &cpoptions = s:save_cpo
unlet s:save_cpo
