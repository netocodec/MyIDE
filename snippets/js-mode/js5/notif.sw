# -*- mode: snippet -*-
# name: notif.sw - show a notification through the service worker (desktop and mobile)
# key: notif.sw
# group: permissions and notifications
# expand-env: ((yas-indent-line 'fixed))
# --
const registration = await navigator.serviceWorker.ready;
await registration.showNotification("${1:Title}", {
  body: "${2:Message}",
  icon: "${3:/icon.png}",
  tag: "${4:message}",
  data: { url: "${5:/}" },
});