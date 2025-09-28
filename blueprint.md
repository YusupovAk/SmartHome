
# Reja: Aqlli Uy Ilovasi

Ushbu hujjat zamonaviy va intuitiv aqlli uy ilovasini yaratish rejasini belgilaydi. Ilova dizayni taqdim etilgan rasmga asoslanadi.

## Amalga Oshirilgan Ishlar (1 va 2-versiyalar)

- **Asosiy funksionallik:** `provider` yordamida holatni boshqarish, qurilmalarni qo'shish va yoqish/o'chirish mantig'i amalga oshirildi.
- **Dastlabki UI:** Asosiy `HomePage`, `DeviceCard`, va mavzu (qorong'u/yorug') yaratildi.
- **Xatoliklarni tuzatish:** Dastlabki ishga tushirishdagi muammolar hal qilindi.

---

## Joriy Reja (3-versiya): To'liq Dizayn O'zgarishi

Ushbu versiyaning maqsadi - ilova interfeysini taqdim etilgan dizayn namunasi bilan to'liq moslashtirish.

### 1. Texnik Sozlash
- **Yangi kutubxonalar qo'shish:**
  - `fl_chart`: Quvvat sarfi grafigi uchun.
  - `sleek_circular_slider`: Haroratni ko'rsatuvchi aylanma slayder uchun.
- **Mavzuni yangilash:**
  - To'q binafsha rangli (`#1A1A2E`, `#242442`) yangi ranglar palitrasini `main.dart` da sozlash.
  - Shrift o'lchamlari va qalinligini dizaynga moslashtirish.

### 2. Asosiy Maketni Qurish
- **`DashboardScreen` yaratish:** Asosiy ekran vazifasini bajaradigan yangi vidjet.
- **`SideNavBar`ni amalga oshirish:**
  - Chap tomondagi vertikal navigatsiya paneli.
  - Kompaniya logotipi ('H') va navigatsiya piktogrammalarini (`dashboard`, `home`, `security`, `location`, `group`, `assessment`, `logout`) o'z ichiga oladi.
- **`Dashboard` qismini yaratish:**
  - `DashboardScreen`ni `Row` yordamida `SideNavBar` va asosiy kontentga ajratish.

### 3. Maxsus Vidjetlarni Yaratish
- **`Header`:** Qidiruv paneli, bildirishnomalar va foydalanuvchi profili.
- **`WelcomeCard`:** Salomlashuv xabari va tashqi havo harorati.
- **`DataUsageCard`:** Ma'lumotlar sarfi uchun dumaloq diagramma.
- **`TemperatureControlCard`:** `sleek_circular_slider` yordamida xona haroratini boshqarish paneli.
- **`HomeDevicesGrid`:** "Hasica's Home" bo'limidagi qurilmalar uchun panjara.
- **`PowerConsumedChart`:** `fl_chart` yordamida quvvat sarfi grafigi.
- **`MyDevicesGrid`:** "My Devices" bo'limidagi qurilmalar uchun panjara.
- **`MembersSection`:** "Members" bo'limi uchun a'zolar ro'yxati.

### 4. Barcha Elementlarni Birlashtirish
- Yaratilgan barcha maxsus vidjetlarni `Dashboard`da panjara (`GridView` yoki `Column`/`Row` kombinatsiyasi) yordamida joylashtirish.
- `DeviceProvider` dan olingan ma'lumotlarni yangi UI komponentlariga ulash.
