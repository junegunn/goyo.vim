set nocompatible hidden
let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
runtime plugin/goyo.vim

file goyo-test-original
call setline(1, repeat(['abcdef'], 70))
let s:original = bufnr('%')
call cursor(5, 2)

Goyo
badd goyo-test-other
bnext
call assert_notequal(s:original, bufnr('%'))
call setline(1, repeat(['uvwxyz'], 70))
call cursor(31, 5)
Goyo
call assert_equal(s:original, bufnr('%'))
call assert_equal([5, 2], [line('.'), col('.')])

Goyo
call cursor(21, 4)
Goyo
call assert_equal(s:original, bufnr('%'))
call assert_equal([21, 4], [line('.'), col('.')])

if !empty(v:errors)
  for error in v:errors
    echomsg error
  endfor
  cquit
endif
qa!
