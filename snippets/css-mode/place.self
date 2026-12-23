# -*- mode: snippet -*-
# name: place.self - place-self
# key: place.self
# group: css properties
# expand-env: ((yas-indent-line 'fixed))
# --
place-self: ${1:$$(yas-choose-value '("auto" "normal" "stretch" "anchor-center" "baseline" "center" "start" "end" "self-start" "self-end" "flex-start" "flex-end"))};