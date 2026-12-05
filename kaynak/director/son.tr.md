## 14. Yeni projede kurulum
0. Katalogdaki skill ve araçların kurulu olduğuna bakılır (§11).
1. Proje sahibi hangi kutuların açılacağına karar verir (ölçek her projede onun kararı).
2. Baş koordinatör yerel eki aşağıdaki şablonla yazar, kutu belgelerini açar.
3. Her koordinatör zilini kurar (§3.1, metin §3.5), numarasını kutusuna yazar.
4. Baş koordinatör akşam turunu ve Pazartesi gözden geçirmesini §4'e göre kurar.
5. Strateji ve pazarlama işi `references/yontem.tr.md` §3'teki yol haritasıyla başlar: yön, pazar ve rakip, iç durum, segment, strateji seçimi, teklif, birim ekonomisi, pazara çıkış, uygulama, değerlendirme.

Yerel ek şablonu (`claude/koordinasyon/PROTOKOL.md`):
```
# <Proje> · koordinasyon yerel eki
Kurallar: director skill'i (v3.2). Bu dosya yalnız projeye özel olanları tutar.
Baş koordinatör: <ad> · Saat dilimi: <ör. Europe/Istanbul> · Akşam turu: <saat, görev no> · Pazartesi gözden geçirmesi: <saat, görev no>
| Kutu (dosya) | Yazan | Kime yazar | Numara öneki | Zil (görev no) |
Arşiv: <yer> · Çizelge: <bağlantı> · Çalışma günlükleri: <yer> · Kalite hedefleri: <site, görsel, sunum>
Tasarım sistemi: <artifact bağlantısı> · DESIGN.md: <depodaki yolu>
Tek kaynaklar: | Ne | Nerede | Sahibi |
Konu sahipleri: <konu → kutu>
Yerel istisnalar: <varsa, tarihiyle>
```

## 15. Sürüm ve güncelleme
- Kural değişikliği bu skill'de yapılır, yerel eklerde değil. Baş koordinatör sürüm numarasını artırır, aşağıya bir satır ekler ve skill güncellemesini önerir; proje sahibi kaydedince bütün projelerde geçerli olur. Proje sahibine tek satır: "Director vX.Y: <ne değişti>".
- Yerel ekteki değişiklik (kutu, zil numarası, yol) sürüm saymaz.
- Kural değişikliği İngilizce ve Türkçe metni aynı sürümde günceller; çelişirlerse İngilizce geçerlidir.
- §6–13 director-projects skill'iyle ortaktır; değişince iki skill'in sürümü birlikte artar.
- **v3.2 · 05.12.2026:** kurallar İngilizce (`SKILL.md`, `references/kurul.md`, `yontem.md`); Türkçe eş metin `SKILL.tr.md` ve `references/*.tr.md`.
- **v3.1 · 05.12.2026:** yeni Projects kipi ayrı skill oldu (`director-projects`, deneme); director yalnız klasik kip. Tek yazar ilkesi ve dosyadaki karar defteri §6'da. Sahadan: belge alanı 2 MB sınırı ve Drive (§1), zil izni ve zil metninin sahibi (§3). Bölüm numaraları v2.5 ile aynı.
- **v3.0 · 05.12.2026:** ara sürüm: tek skill içinde iki kip; klasik zil metni § anmaz.
- **v2.5 · 05.12.2026:** bağlam ve kayıt (§12): her karar ve yarım iş dosyaya, alt adımda günlük girdisi, %60'ta devir notu, sıkıştırmadan sonra önce durum doğrulanır.
- **v2.4 · 05.12.2026:** yönetim kurulu rolleri (`references/kurul.md`); strateji ve pazarlama yöntemi, yeni proje yol haritası (`references/yontem.md`); katalogdaki skill'lerin kurulumu.
- **v2.3 · 05.12.2026:** adı Director; skill ve araç kataloğu (§11); her değişiklik `ponytail-review`'dan, depo düzenli `ponytail-audit`'ten (§10).
- **v2.2 · 05.12.2026:** adı Telsiz; tasarım (§9) ve kod (§10) bölümleri; proje sahibi adsız.
- **v2.1 · 05.12.2026:** zil yalnız iş ya da cevap bekleniyorsa; akşam turu 24 saattir anılmayan mesajın zilini çalar; zil metni protokole bağlı.
- **v2 · 04.12.2026:** zil, kutu sınırı, kalite kapıları.
