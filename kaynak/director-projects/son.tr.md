## 14. Yeni projede kurulum
0. Katalogdaki skill ve araçların kurulu olduğuna bakılır (§11).
1. Proje sahibi rolleri belirler. Koordinatör yerel eki aşağıdaki şablonla yazar; karar defterini, çizelgeyi ve her rol için `roller/<rol>.md` ile `gunluk/<rol>.md` dosyalarını açar. Proje hafızasına yerel eke işaret eden tek satırı yazar.
2. Koordinatör akşam turunu ve Pazartesi gözden geçirmesini §4'e göre kurar.
3. Strateji ve pazarlama işi `references/yontem.tr.md` §3'teki yol haritasıyla başlar.

Yerel ek şablonu (`koordinasyon/PROTOKOL.md`):
```
# <Proje> · koordinasyon yerel eki
Kurallar: director-projects skill'i (v0.2, deneme). Bu dosya yalnız projeye özel olanları tutar.
Saat dilimi: <ör. Europe/Istanbul> · Akşam turu: <saat, görev no> · Pazartesi gözden geçirmesi: <saat, görev no>
Karar defteri: <yol> · Çizelge: <yol> · Roller: | Rol | Dosya | Günlük | Açık thread | · Kalite hedefleri: <site, görsel, sunum>
Tasarım sistemi: <artifact bağlantısı> · DESIGN.md: <depodaki yolu>
Tek kaynaklar: | Ne | Nerede | Sahibi |
Konu sahipleri: <konu → rol>
Yerel istisnalar: <varsa, tarihiyle>
```

Rol dosyası şablonu (`roller/<rol>.md`):
```
# <Rol>
Görev: <bu rolün alanı, tek paragraf>
Sahibi olduğu belgeler: <yol listesi>
Açık işler: | İş | Son gün | Çizelge satırı |
Son durum: <tarih-saat · nerede kalındı, sıradaki adım>
Günlük: gunluk/<rol>.md
```
Günlük girdisi (`gunluk/<rol>.md`, en yenisi altta):
```
### <tarih-saat> · <adım>
Yapılan · Test · Kararlar · Park edilen · Sıradaki
```

## 15. Sürüm ve güncelleme
- Kural değişikliği bu skill'de yapılır, yerel eklerde değil. Koordinatör sürüm numarasını artırır, aşağıya bir satır ekler ve skill güncellemesini önerir. Proje sahibine tek satır: "director-projects vX.Y: <ne değişti>".
- Yerel ekteki değişiklik (rol, yol) sürüm saymaz.
- Kural değişikliği İngilizce ve Türkçe metni aynı sürümde günceller; çelişirlerse İngilizce geçerlidir.
- §6–13 director skill'iyle ortaktır; değişince iki skill'in sürümü birlikte artar.
- **v0.2 · 05.12.2026:** kurallar İngilizce (`SKILL.md`, `references/kurul.md`, `yontem.md`); Türkçe eş metin `SKILL.tr.md` ve `references/*.tr.md`. Sahadan: thread adını thread değil koordinatör koyar (§1).
- **v0.1 · 05.12.2026 (deneme):** director v3.0'daki yeni Projects kipinden ayrıldı; rol dosyaları ve ayrı rol günlükleri (§1).
