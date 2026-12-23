# -*- mode: snippet -*-
# name: overflow.x - overflow-x
# key: overflow.x
# group: css properties
# expand-env: ((yas-indent-line 'fixed))
# --
overflow-x: ${1:$$(yas-choose-value '("visible" "hidden" "clip" "scroll" "auto"))};