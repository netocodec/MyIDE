# -*- mode: snippet -*-
# name: notif.click - notificationclick handler (inside the service worker)
# key: notif.click
# group: permissions and notifications
# expand-env: ((yas-indent-line 'fixed))
# --
self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const url = new URL(event.notification.data?.url ?? "/", self.location.origin).href;
  event.waitUntil(
    (async () => {
      const windows = await self.clients.matchAll({ type: "window", includeUncontrolled: true });
      const open = windows.find((client) => client.url === url);
      return open ? open.focus() : self.clients.openWindow(url);
    })(),
  );
});