# -*- mode: snippet -*-
# name: loop.for - for loop
# key: loop.for
# group: control flow
# expand-env: ((yas-indent-line 'fixed))
# --
for (let ${1:i} = 0; $1 < ${2:items}.length; $1++) {
  $0
}