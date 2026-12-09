# ኮልፌ ቀራኒዮ ምክር ቤት — Android መነሻ ፕሮጀክት

ይህ የFlutter መነሻ ፕሮጀክት ነው። የተጠቃሚውን ኦሪጅናል ሎጎና የረያን መስጂድ ፎቶ በassets ውስጥ ይዟል።

## አሁን የሚሰሩ ክፍሎች
- የሆም ስክሪን እና የመስጂድ ፎቶ
- የሎጎ ማሳያ
- የቋንቋ መምረጫ (የምናሌ ርዕሶች)
- ወደ አገልግሎት ክፍሎች መሄድ
- የAdmin መግቢያ የማሳያ ገጽ

## ገና ያልተገናኙ ክፍሎች
Admin መግቢያው ገና ከእውነተኛ Authentication ጋር አልተገናኘም። ዳታቤዝ፣ የዜና ማጽደቂያ፣ የጥያቄ መልስ፣ የPush notification እና የሰላት ሰዓት አገልግሎቶች በቀጣይ ደረጃ ይገነባሉ። እውነተኛ የAdmin የይለፍ ቃል በsource code ውስጥ አይቀመጥም።

## ለማስኬድ
1. Flutter SDK ይጫኑ።
2. በዚህ ፎልደር `flutter pub get` ያስኪዱ።
3. በAndroid ስልክ/Emulator `flutter run` ያስኪዱ።
4. APK ለመገንባት `flutter build apk --release` ይጠቀሙ።

## የሚቀጥለው የልማት ደረጃ
የBackend አገልግሎት መምረጥና ማዋቀር (ለምሳሌ Firebase)፣ የCouncil Admin እና Nesr Media Admin ሚናዎችን በserver-side rules መጠበቅ፣ ከዚያም ዳታቤዙን ከአፕሊኬሽኑ ጋር ማገናኘት።
