# RTX Helper

**Shizuku আর Termux দিয়ে যেকোনো অ্যাপের restricted permission (যেমন Display over other apps) সরাসরি Termux থেকে দেওয়ার টুল।**

কম্পিউটার লাগবে না, App Ops অ্যাপের দরকার নেই। শুধু দুটো অ্যাপ: **Shizuku** আর **Termux**।

---

## এটা কী কাজে লাগে

কিছু অ্যাপের পারমিশন Settings থেকে দেওয়া যায় না, বা সুইচ ধূসর হয়ে থাকে। Shizuku চালু থাকলে Termux থেকে কমান্ড দিয়ে সেগুলো দেওয়া যায়। RTX Helper সেই কমান্ডগুলো আপনার জন্য তৈরি করে দেয়। অ্যাপ আর পারমিশন বেছে নিন, কমান্ড কপি করুন, Termux-এ পেস্ট করুন, ব্যস।

যা পারবেন:

- Display over other apps, Write settings, All files access, Install unknown apps, Usage access, Exact alarms
- Camera, Microphone, Location, Contacts, Notifications, Storage, Bluetooth সহ রানটাইম পারমিশন
- ব্যাটারি অপ্টিমাইজেশন বন্ধ, ব্যাকগ্রাউন্ডে চলার অনুমতি
- Accessibility আর Notification access
- অ্যাপ Force stop, Disable/Enable, ডেটা মোছা
- প্রতিটা কমান্ডের সাথে **যাচাই** আর **ফিরিয়ে নেওয়ার** কমান্ড

---

## কী কী লাগবে

| জিনিস | কেন |
|---|---|
| Android 11 বা তার ওপরে | ফোনেই Wireless debugging দিয়ে Shizuku চালু করতে |
| Wi-Fi | Wireless debugging চালু করতে Wi-Fi কানেক্টেড থাকতে হবে |
| Shizuku অ্যাপ | পারমিশন দেওয়ার ক্ষমতা দেয় |
| Termux অ্যাপ | কমান্ড চালানোর জায়গা |

> Android 11-এর নিচের ফোনে ফোনের ভেতরে Wireless debugging নেই। সেখানে কম্পিউটার থেকে USB দিয়ে Shizuku চালু করতে হয়। বিস্তারিত: [Shizuku-র অফিসিয়াল গাইড](https://shizuku.rikka.app/guide/setup.html)।

---

## ধাপ ১: Shizuku ইনস্টল করুন

এই তিন জায়গার যেকোনো একটা থেকে নামান:

1. **অফিসিয়াল সাইট:** https://shizuku.rikka.app/
2. **GitHub (APK ফাইল সরাসরি):** https://github.com/RikkaApps/Shizuku/releases
   - Releases পেজে সবচেয়ে ওপরের ভার্সনের নিচে **Assets** খুলুন, `.apk` ফাইলে চাপ দিন।
3. **Play Store:** https://play.google.com/store/apps/details?id=moe.shizuku.privileged.api

### কম RAM বা 32-bit ফোন হলে

- Shizuku-র APK মাত্র কয়েক MB, কম RAM-এর ফোনেও চলে।
- Play Store-এ "not available" বা "not compatible" দেখালে **GitHub** থেকে APK নামান। সেখানে সব ফোনের জন্য একই APK।
- APK ইনস্টলের সময় "Install unknown apps" চাইলে, যে ব্রাউজার বা ফাইল ম্যানেজার দিয়ে খুলছেন তাকে অনুমতি দিন।
- নিজের ফোন 32-bit কিনা বুঝতে না পারলে সমস্যা নেই, কিছু আলাদা করতে হবে না।

---

## ধাপ ২: Developer options চালু করুন

সব ফোনে মূল পদ্ধতি একই: **About phone**-এ গিয়ে **Build number** ৭ বার চাপুন। কিন্তু নামটা আর জায়গাটা ফোনভেদে আলাদা:

| ফোন | কোথায় চাপবেন | Developer options পাবেন |
|---|---|---|
| Xiaomi / Redmi / POCO | Settings → About phone → **OS version** (HyperOS) বা **MIUI version** | Settings → Additional settings |
| Samsung | Settings → About phone → Software information → **Build number** | Settings-এর একদম নিচে |
| Vivo | Settings → System management → About phone → Software version → **Build number** (কিছু মডেলে সরাসরি About phone) | System management বা Settings |
| OPPO / Realme | Settings → About device → Version → **Build number** | Settings → Additional settings |
| OnePlus | Settings → About device → Version → **Build number** | Settings → System settings |
| Pixel / Motorola / স্টক Android | Settings → About phone → **Build number** | Settings → System |
| Huawei / Honor | Settings → About phone → **Build number** | Settings → System & updates |

৭ বার চাপার পর পিন বা প্যাটার্ন চাইবে, তারপর "You are now a developer" লেখা আসবে।

### খুঁজে না পেলে

1. Settings-এর **সার্চ বক্সে** লিখুন: `build number`, `developer`, বা `বিল্ড নাম্বার`।
2. অন্য অ্যাপ বা ভার্সনে চাপা হয়ে গেলে কিছু হবে না। ঠিক জায়গায় (ওপরের টেবিল) চাপুন।
3. তারপরও না পেলে ইউটিউবে সার্চ করুন: `how to enable developer options <আপনার ফোনের ব্র্যান্ড ও মডেল>`।
4. Google-এর অফিসিয়াল ব্যাখ্যা (ইংরেজি): https://developer.android.com/studio/debug/dev-options

---

## ধাপ ৩: Wireless debugging দিয়ে Shizuku চালু করুন

এই ধাপটাই সবচেয়ে ঝামেলার। ধীরে ধীরে করুন।

**১. Wi-Fi-তে কানেক্ট থাকুন।**

**২. Wireless debugging চালু করুন:** Settings → Developer options → **Wireless debugging** সুইচ অন করুন। "Allow on this network?" এলে **Allow** দিন।

**৩. Pairing:**

1. Shizuku অ্যাপ খুলুন, **Start via Wireless debugging** অপশনের **Pairing** বাটনে চাপুন।
2. Developer options-এ **Wireless debugging**-এ ঢুকে **Pair device with pairing code** চাপুন। (QR code নয়, **pairing code** বেছে নিন।) একটা ৬ সংখ্যার কোড দেখাবে।
3. ওপরের নোটিফিকেশন বারে Shizuku-র একটা নোটিফিকেশন আসবে, নাম **Enter pairing code**। সেখানে ৬ সংখ্যার কোড লিখে **Send** চাপুন।
4. নোটিফিকেশন না এলে নোটিফিকেশন বার নিচে টানুন, Shizuku-র নোটিফিকেশনে কোড লেখার ঘর পাবেন।
5. "Pairing successful" এলে সফল।

**৪. Shizuku চালু করুন:**

1. Shizuku অ্যাপে ফিরে এসে **Start** চাপুন।
2. ১০ থেকে ১৫ সেকেন্ড অপেক্ষা করুন। একটা স্ক্রিন কিছুক্ষণ চলবে, তারপর নিজে থেকে Shizuku-র মেইন স্ক্রিনে ফিরে আসবে।
3. ওপরে **"Shizuku is running"** লেখা দেখালে সফল।

**৫.** এবার Shizuku অ্যাপ মিনিমাইজ করুন বা Recent apps থেকে সরিয়ে দিন (সার্ভিস চালু থাকবে), এবং Termux-এ যান।

ভিডিওতে দেখতে চাইলে Shizuku-র নিজস্ব সেটআপ ভিডিও: https://youtu.be/Nk24nhn0Jcs

### Shizuku বন্ধ হয়ে যাওয়া ঠেকাতে (গুরুত্বপূর্ণ)

- Settings → Apps → **Shizuku** → Battery → **Unrestricted**
- Settings → Apps → **Termux** → Battery → **Unrestricted**
- Wi-Fi বন্ধ করলে বা নেটওয়ার্ক বদলালে Shizuku বন্ধ হতে পারে। কাজ শেষ না হওয়া পর্যন্ত Wi-Fi ঠিক রাখুন।
- Developer options-এ **Disable child process restrictions** অপশন থাকলে চালু করুন।

---

## ধাপ ৪: Termux ইনস্টল করুন

**Play Store-এর Termux ব্যবহার করবেন না**, ওটা পুরনো। এই দুটোর একটা থেকে নামান:

- F-Droid: https://f-droid.org/packages/com.termux/
- GitHub: https://github.com/termux/termux-app/releases

GitHub-এ `termux-app_..._universal.apk` ফাইলটা নামালে সব ফোনে চলে।

---

## ধাপ ৫: RTX Helper ইনস্টল করুন

Termux খুলে নিচের কমান্ড কপি করে পেস্ট করুন, তারপর Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/piyal2545/rtx-helper/main/install.sh | bash
```

এটা নিজে নিজে করবে:

1. Termux-এর সব প্যাকেজ আপডেট (কোনো প্রশ্ন ছাড়াই)
2. দরকারি প্যাকেজ ইনস্টল
3. RTX Helper বসানো
4. Shizuku থেকে `rish` বের করে সেটআপ

কয়েক মিনিট লাগতে পারে। শেষে "সব শেষ!" লেখা আসবে।

> Shizuku ইনস্টল করার **পরে** এই কমান্ড চালান। আগে চালালে "rish বসানো যায়নি" লিখবে। সেক্ষেত্রে Shizuku ইনস্টল করে একই কমান্ড আবার চালালেই হবে।

পরীক্ষা করুন (Shizuku চালু থাকতে হবে):

```bash
rish -c id
```

`uid=2000(shell)` দিয়ে শুরু হওয়া লাইন এলে সবকিছু ঠিক।

---

## ধাপ ৬: ব্যবহার

Termux-এ লিখুন:

```bash
rtxhelper
```

ব্রাউজারে RTX Helper খুলবে। এরপর:

1. **অ্যাপ খুঁজুন:** অ্যাপের নামের একটা অংশ লিখুন, package name খোঁজার কমান্ড পাবেন। সেটা কপি করে Termux-এ চালান, ফলাফল থেকে package name নিন।
2. **Package name বসান।**
3. **পারমিশন বেছে নিন** (সার্চ বা ক্যাটেগরি দিয়ে)।
4. **কমান্ড কপি করে Termux-এ চালান।** কোনো এরর না এলে পারমিশন দেওয়া হয়ে গেছে। চাইলে "যাচাই" কমান্ড দিয়ে নিশ্চিত হন।

Termux আর ব্রাউজারের মধ্যে যাতায়াত করতে Recent apps ব্যবহার করুন।

### হাতে হাতে কমান্ড (ইউআই ছাড়া)

```bash
# Display over other apps দেওয়া
rish -c "appops set com.example.app SYSTEM_ALERT_WINDOW allow"

# একটা পারমিশন দেওয়া
rish -c "pm grant com.example.app android.permission.CAMERA"
```

---

## সমস্যা হলে

| সমস্যা | সমাধান |
|---|---|
| `Server is not running` | Shizuku বন্ধ হয়ে গেছে। Shizuku খুলে আবার **Start** চাপুন। |
| `Request timeout... battery optimization` | Shizuku আর Termux, দুটোর Battery → **Unrestricted** করুন। তারপর Shizuku আবার Start করুন। |
| `couldn't find "librish.so"` | Shizuku-র সর্বশেষ ভার্সন GitHub থেকে নামিয়ে ইনস্টল করুন, তারপর `install.sh` আবার চালান। কিছু ফোনে (বিশেষ করে 32-bit) এই সমস্যা হয়, ভার্সন বদলালে ঠিক হতে পারে। |
| `rish: command not found` | ধাপ ৫-এর কমান্ড আবার চালান। |
| `rtxhelper: command not found` | ধাপ ৫-এর কমান্ড আবার চালান, শেষ পর্যন্ত চলতে দিন। |
| Pairing নোটিফিকেশন আসছে না | নোটিফিকেশন বার টানুন। তবুও না এলে Wireless debugging বন্ধ করে চালু করে আবার Pair device চাপুন। |
| পারমিশন দেওয়ার পর `check` কমান্ড timeout দেয় | `set` কমান্ড এরর ছাড়া শেষ হলে পারমিশন দেওয়া হয়ে গেছে। অ্যাপ খুলে দেখুন। |
| ফোন রিস্টার্টের পর কাজ করছে না | রিস্টার্টের পর Shizuku আবার চালু করতে হয়: Wi-Fi কানেক্ট, Wireless debugging অন, Shizuku → Start। |

---

## ক্রেডিট ও লাইসেন্স

- [Shizuku](https://github.com/RikkaApps/Shizuku) তৈরি করেছেন RikkaApps। RTX Helper তাদের সাথে সম্পর্কিত নয়।
- [Termux](https://github.com/termux/termux-app) একটি আলাদা ওপেন সোর্স প্রজেক্ট।
- RTX Helper: [MIT License](LICENSE)

কমান্ড চালানোর আগে বুঝে নিন সেটা কী করে। ভুল পারমিশন দিলে অ্যাপ বা ফোনের আচরণ বদলে যেতে পারে। প্রতিটা কমান্ডের সাথে "ফিরিয়ে নিন" কমান্ড দেওয়া আছে।
