# -*- mode: snippet -*-
# name: worker.self - worker side
# key: worker.self
# group: workers and tabs
# expand-env: ((yas-indent-line 'fixed))
# --
self.addEventListener("message", ({ data }) => {
  const result = ${1:compute}(data);
  self.postMessage(result);
});