# -*- mode: snippet -*-
# name: justify.self - justify-self
# key: justify.self
# group: css properties
# expand-env: ((yas-indent-line 'fixed))
# --
justify-self: ${1:$$(yas-choose-value '("auto" "normal" "stretch" "left" "right" "anchor-center" "baseline" "center" "start" "end" "self-start" "self-end" "flex-start" "flex-end"))};