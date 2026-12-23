# -*- mode: snippet -*-
# name: fn.curry - curry
# key: fn.curry
# group: functions
# expand-env: ((yas-indent-line 'fixed))
# --
const curry = (fn) =>
  function curried(...args) {
    return args.length >= fn.length
      ? fn.apply(this, args)
      : (...rest) => curried.apply(this, [...args, ...rest]);
  };