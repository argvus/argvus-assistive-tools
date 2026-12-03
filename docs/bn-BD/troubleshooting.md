---
title: "সমস্যা সমাধান"
---

## চালু করার পরপরই Orca বন্ধ হয়ে যায়

ARGVUS সেশন থেকে স্ক্রিন রিডার সার্ভিসের লগ দেখুন।

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

অ্যাক্সেসিবিলিটি বাসের সংযোগ প্রত্যাখ্যাত হলে AT-SPI বাস ও শেল পুনরায় চালু করুন। তারপর স্ক্রিন রিডার চালু করুন।

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

`argvus screen-reader status` চালিয়ে দেখুন ফলাফল `on` কি না। AT-SPI পুনরায় চালু করলে অ্যাপগুলো সাময়িকভাবে অ্যাক্সেসিবিলিটি পরিষেবা থেকে বিচ্ছিন্ন হয়। Orca যে অ্যাপ এখনও পড়তে পারে না সেটি আবার খুলুন।
