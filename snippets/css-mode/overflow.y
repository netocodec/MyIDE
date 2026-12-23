# -*- mode: snippet -*-
# name: overflow.y - overflow-y
# key: overflow.y
# group: css properties
# expand-env: ((yas-indent-line 'fixed))
# --
overflow-y: ${1:$$(yas-choose-value '("visible" "hidden" "clip" "scroll" "auto"))};