# -*- mode: snippet -*-
# name: form.login - login form
# key: form.login
# group: form fields
# expand-env: ((yas-indent-line 'fixed))
# --
<form action="${1:/login}" method="post">
  <label for="email">Email</label>
  <input type="email" id="email" name="email" autocomplete="username" required />

  <label for="password">Password</label>
  <input type="password" id="password" name="password" autocomplete="current-password" required />

  <button type="submit">${2:Sign in}</button>
</form>