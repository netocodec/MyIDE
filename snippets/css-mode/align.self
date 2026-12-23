# -*- mode: snippet -*-
# name: align.self - align-self
# key: align.self
# group: css properties
# expand-env: ((yas-indent-line 'fixed))
# --
align-self: ${1:$$(yas-choose-value '("auto" "normal" "stretch" "anchor-center" "baseline" "center" "start" "end" "self-start" "self-end" "flex-start" "flex-end"))};