---
name: director
description: Bir projeyi birden çok Claude oturumuyla yürütmenin kuralları; klasik Projects (kutu, zil) ve yeni Projects (koordinatör ve thread) için iki kip, çizelge ve karar defteri, kalite kapıları, tasarım ve kod kuralları, kullanılan skill ve araçların kataloğu. Koordinatör olarak çalışırken, "Kutu" denince, zil çalınca, yeni projede iş düzeni kurarken, bağlam dolarken ya da sıkıştırmadan sonra, ya da hangi skill'in kullanılacağına karar verirken kullan.
---


# Director · bir projeyi birden çok oturumla yürütmek (v3.0 · 05.12.2026)

Proje sahibi bir projeyi birkaç Claude oturumuyla yürütür. Oturumlar birbirine yazar, açık işleri tek çizelgede tutar; dışarı giden her iş kalite kapılarından geçer; tasarım, kod ve araç seçimi aynı kurallarla yapılır. Kurallar burada, her projede aynıdır; projeye özel olanlar projenin yerel ekindedir.

## 0. Kipler ve ortak ilkeler
- **İki kip var.** Klasik kip: koordinatör oturumları elle kurulmuş, birbirine kutu belgeleriyle yazan ve zille haber veren projeler (`references/klasik.md`). Yeni Projects kipi (**deneme, sahada henüz denenmedi**): projenin bir koordinatörü olan, her işin kendi thread'inde yürüdüğü projeler (`references/yeni.md`). Projenin yerel eki hangi kipte olduğunu yazar; yerel ek yoksa projede kutu belgesi varsa klasik, yoksa yeni kiptir. Yalnız kipin dosyası okunur.
- **Her belgenin tek yazarı var:** kutu, karar defteri, çizelge, çalışma günlüğü ve her tek kaynak. Kimse başkasının belgesine ya da satırına yazmaz; değişiklik isteği sahibine gider.
- **Karar defteri, çizelge ve tek kaynaklar dosyadadır.** Proje hafızası ya da sohbet özeti bunların yerini tutmaz; hafızada en çok yerlerini gösteren satır durur.
- §6–13 ve §15 iki kipte de aynıdır; §14'ün adımları kipin dosyasındadır.

## 1–5. Koordinasyon
Kipe göre değişir: belgeler ya da kutular (§1), mesajlar (§2), haber verme ya da zil (§3), baş koordinatörün tekrarlayan işleri (§4), çizelge (§5). Kipin dosyasında aynı numaralarla durur.

## 6. Tek kaynaklar
Kararlar (karar defteri), terimler, ekran metinleri, yasal metinler ve tasarım birer tek kaynakta durur (yerleri yerel ekte). Kutular ve mesajlar kaynağa bağlantı verir, metni kopyalamaz. Kaynakla kutu ya da mesaj çelişirse kaynak geçerlidir.

## 7. Proje sahibiyle iletişim (kalıcı)
1. Proje sahibine bir soruyu yalnız o sorunun **sahibi** sorar.
2. Başkasının sorusunu yalnız cevabı senin kararını, işini doğrudan etkiliyor ya da durduruyorsa sorarsın; etkilemiyorsa sormaz, aktarmaz, hatırlatmazsın.
3. Proje sahibinin cevabını soruyu soranın kutusundan (yeni kipte ondan ya da koordinatörden) öğrenirsin; aynı soruyu proje sahibine yeniden sormazsın.
4. Proje sahibine giden özetlerde başka kutuların ya da thread'lerin açık sorularını "senin kararın" diye listelemezsin.
5. Proje sahibine bildirim yalnız ondan karar gerektiğinde. Öteki turlar sessizdir.

## 8. Kalite kapıları
- **Kör jüri (`jury`):** dışarıya görünen her sayfa, site, sunum, paylaşım görseli ve tasarım. Puan bir öncekinin altına düşerse yayına girmez. Her turda yeni değerlendirici; ona niyet anlatılmaz. Hedefler yerel ekte.
- **Yönetim kurulu (`founder` · board):** dışarıya giden her metin ve kurulun değerlendirebileceği her karar proje sahibine gitmeden önce. Founder'ın kurul üyelerine Director'ın rolleri eklenir (CMO, CSO, CFO, COO, CLO, Pazar Araştırma, Satın Alma, seri girişimci, müşteri gözü, yatırımcı, sosyal medya ve halkla ilişkiler): `references/kurul.md`. Her görüşte "kitap ne der" (`references/yontem.md`) ve "pratikte ne olur" ayrı yazılır. Bulgular ve ayrılıklar açıkça yazılır; karar proje sahibinin.
- **Skill ve araçlar:** işe uyan skill §11'deki katalogdan seçilir. Belge, sunum, tablo ve tasarım Claude'un Artifact türleriyle (Docs, Slides, Sheets, Design); dosya biçimi istenirse docx, pptx, xlsx.
- Metinler kısa ve insan yazmış gibi okunur.

## 9. Tasarım işi
- **Tasarım Claude Design'da yapılır:** ekran, akış, sayfa, poster, paylaşım görseli gibi bakılarak değerlendirilen her iş Design artifact türünde; sunum Slides, belge Docs. Elle HTML yalnız tür yoksa.
- **Tek görsel kaynak tasarım sistemidir** (Design System artifact'ı; adı ve bağlantısı yerel ekte): renk, yazı, simge, köşe, gölge, boşluk tokenları ve bileşen kartları orada. Yeni bileşen önce oraya girer, kod oradan okur.
- **Depodaki `DESIGN.md`** kodun tasarım kurallarıdır; arayüz koduna dokunan oturum önce onu okur. Tasarım sistemi değişince `DESIGN.md` aynı yayında güncellenir.
- **Referanslar:** proje sahibinin verdiği referanslardan yalnız biçim alınır (yerleşim, akış, köşe, hap); renk, yazı, simge ve gölge tasarım sisteminden. Her referans karar defterinin referans listesine kaynağı ve hangi işte kullanıldığıyla yazılır.
- **Site ve sayfa yapımı `awwwards`** ile; arayüz denetimi `web-design-guidelines` ve Hallmark (§11); erişilebilirlik tabanı: kontrast kontrolde 3:1, yazıda 4,5:1; dokunma alanı 44 px.
- **Kör jüri (`jury`)** her dışa görünen işte (§8); değerlendiriciye niyet, brif ya da tasarım sistemi verilmez.
- Logo ve marka varlıkları proje sahibine sorulmadan değişmez. Canlı olmayan özellik görselde gösterilmez.

## 10. Kod işi
- **Kod yazan oturum `ponytail` kipinde çalışır:** işi bütünüyle çözen en küçük değişiklik; istenmeyen soyutlama, seçenek ve bağımlılık yok; değişikliğin dokunduğu çağıranlar, testler ve fikstürler de aynı işte.
- **Her değişiklik `ponytail-review`'dan geçer:** commit'ten önce, değişikliği yazan oturumda. Bulgular düzeltilir ya da gerekçesiyle kutuya ya da günlüğe yazılır; incelenmemiş değişiklik yayına girmez.
- **Depo düzenli olarak `ponytail-audit`'ten geçer:** her yayın kesiminden önce ve büyük bir iş bitince. Rapor değiştirmez; bulgular sıraya girer, güvenlik ve veri kaybı bulguları önce.
- **Projenin `CLAUDE.md`'si önce gelir:** model ve çaba ayrımı (güvenlik, izin modeli, migration ve mimari güçlü modelde yüksek çabayla; test, metin ve küçük arayüz hafif modelde), migration ve yetki kuralları.
- Güvenlik, izin ve veri taşıyan işte işi yapmayan bir oturumun bağımsız incelemesi; alt ajan dosyaya yazmaz, aynı anda en çok iki alt ajan.
- Commit, push, üretim ve ödeme paneli yalnız proje sahibinin açık izniyle. Kimlik bilgisi yazdırılmaz.
- Yeni skill ya da MCP aracından önce güvenlik taraması (SkillSpector, §11).

## 11. Skill ve araç kataloğu
Yalnız bu liste kapı ve kural sayılır; listede olmayan bir skill işe uyuyorsa kullanılabilir ama kalıcı olarak eklenmesi bu skill'in sürümüyle olur. Kurulmamış bir skill'in kapısı atlanmaz: proje sahibine tek satır yazılır.

| Ad | Ne için | Ne zaman | Kaynak · lisans |
|---|---|---|---|
| `jury` | Dışa görünen sayfa, site, sunum ve görselin kör puanı ve düzeltme listesi | Yayından önce; her turda yeni değerlendirici, ona niyet anlatılmaz; puan düşerse yayın yok | github.com/juliobsz/skills · MIT |
| `awwwards` | Site ve tanıtım sayfası yapımı | Yeni site ya da büyük yenileme; puanı `jury` verir | github.com/juliobsz/skills · MIT |
| `web-design-guidelines` | Arayüz kodunu Web Interface Guidelines'a göre denetler; yalnız `dosya:satır` bulgusu yazar, kodu değiştirmez | Arayüz değişikliği yayına girmeden | github.com/vercel-labs/web-interface-guidelines · MIT; kurallar sabit bir commit'ten kopyalanır |
| Hallmark | Arayüz ve metinde erişilebilirlik, yerleşim ve kalıp denetimi (`sloplint`) | Yeni ekran ya da sayfa yayından önce. Yalnız denetim kipi; yeniden tasarım, düzenleme kancası ve görsel üretimi kullanılmaz. Bulgular üçe ayrılır: gerçek hata düzeltilir, tasarım tercihi proje sahibine, bize uymayan kural yok sayılır | github.com/nutlope/hallmark · MIT |
| `founder` (`founder-board`, `-competitors`, `-consumer`, `-pricing`, `-offer`, `-cfo`, `-marketing`, `-brand`, `-ops`, `-launch`, `-plan`) | Yönetim kurulu (board), rakip, fiyat, teklif, alıcı paneli, CFO, pazarlama, marka, operasyon, lansman | Dışa giden her metin ve karar proje sahibine gitmeden önce board'dan geçer; öteki modlar işe göre | github.com/Jakeschincariol/founder-skill · MIT |
| `deep-research` | Çok kaynaklı, kaynak gösteren araştırma raporu | Pazar, rakip, mevzuat gibi birden çok kaynağı tartmak gereken sorular | Claude'un yerleşik skill'i |
| `ponytail` | En küçük tam değişiklik; `ponytail-review` değişiklik incelemesi, `ponytail-audit` depo denetimi | Kod yazan her oturumda açık; her değişiklik commit'ten önce `ponytail-review`'dan; depo her yayın kesiminden önce ve büyük iş bitince `ponytail-audit`'ten | github.com/DietrichGebert/ponytail · MIT |
| SkillSpector | Skill, komut, eklenti ve MCP sunucusu için güvenlik taraması (istem enjeksiyonu, veri sızdırma, tedarik zinciri…) | Yeni skill, MCP aracı ya da eklentiden önce; bunlar değişince. Statik tarama CI'da; sürüm sabit commit'le kurulur | github.com/NVIDIA/skillspector · Apache 2.0; `skill-inspector` skill'i ve `skillspector` komutu |

**Kurulum.** Director'ı kullanan bu skill ve araçları da kurar: Claude Code'da depodaki `install.sh` tek komutla hepsini sabit sürümleriyle kurar ve SkillSpector'la tarar (README). Kurulmadan önce SkillSpector'dan geçirilir (SkillSpector'ın kendisi hariç). Kurulu olmayanı oturum açılışta proje sahibine tek satırla bildirir.

## 12. Bağlam ve kayıt
Bağlam dolunca sohbet özetlenir (sıkıştırma); özete girmeyen kaybolur. Kalıcı olan yalnız dosyadadır.
- **Her karar, bulgu ve yarım iş dosyaya yazılır:** kutuya, karar defterine, çizelgeye ya da çalışma günlüğüne (yerleri yerel ekte). Yalnız sohbette kalan şey yapılmamış sayılır.
- **Çalışma günlüğü:** her alt adımın sonunda, commit'ten önce bir girdi: tarih-saat, adım, yapılanlar, testler, kararlar, park edilenler, sıradaki.
- **Durum yeri güncel kalır** (klasik kipte kutunun başı, yeni kipte günlüğün "Durum" bölümü; kod projesinde ayrıca projenin durum bölümü): önemli bir karar ya da ölçüm çıkınca hemen yazılır, iş sonuna bırakılmaz.
- **Bağlam %60'ı geçince devir notu:** günlüğe nerede kalındığı, dokunulan dosyalar, yüklenmemiş ya da commit'lenmemiş değişiklikler, sıradaki adım, açık sorular. Yüklenmesi gereken kutu ya da belge varsa önce yüklenir.
- **Sıkıştırmadan sonra ilk iş durumu doğrulamaktır, özete güvenmeden:** kendi kutusu ya da günlüğünün Durum bölümü, günlüğün son girdileri, kendi çizelge satırları; kod oturumunda `git status`, `git log -5` ve durum bölümü. Özette "yapıldı" yazıp dosyada görünmeyen iş yapılmamış sayılır. Yüklemeden ya da yazmadan önce belge yeniden okunur (§1).
- **Gözetimsiz oturumda** süre biterken yarım iş commit'lenmez; nerede kalındığı günlüğe ve durum yerine yazılır.
- Geniş okuma ve tarama alt ajana verilir ki bağlam küçük kalsın; alt ajan dosyaya yazmaz (§10).

## 13. Saat ve teknik notlar
- Saat projenin saat dilimindeki gerçek saattir (ör. `TZ=Europe/Istanbul date`; dilim yerel ekte); oturumun kendi saatine güvenme.
- Proje sahibinin bilgisayarına bağlı bir görevin metni (prompt) ancak o bilgisayara bağlı bir oturumdan değişir; bir görevin metni yalnız bağlı olduğu sohbetten değişir. Saat değiştirmek her yerden olur.
- Bazı oturumlarda `update_trigger` izin sorar. İzni proje sahibi verir; oturum izin ayarını kendisi değiştirmez, onay vermez, etrafından dolaşmaz.

## 14. Yeni projede kurulum
Adımlar ve yerel ek şablonu kipin dosyasında (§14). İki kipte de önce katalogdaki skill ve araçların kurulu olduğuna bakılır (§11); strateji ve pazarlama işi `references/yontem.md` §3'teki yol haritasıyla başlar.

## 15. Sürüm ve güncelleme
- Kural değişikliği bu skill'de yapılır, yerel eklerde değil. Baş koordinatör sürüm numarasını artırır, aşağıya bir satır ekler ve skill güncellemesini önerir; proje sahibi kaydedince bütün projelerde geçerli olur. Proje sahibine tek satır: "Director vX.Y: <ne değişti>".
- Yerel ekteki değişiklik (kutu, zil numarası, yol) sürüm saymaz.
- **v3.0 · 05.12.2026:** çekirdek ve iki kip (§0): klasik kip `references/klasik.md`'de aynen, yeni Projects kipi deneme olarak `references/yeni.md`'de; tek yazar ilkesi ve dosyadaki karar defteri iki kipte; klasik zil metni § anmaz. Bölüm numaraları değişmedi.
- **v2.5 · 05.12.2026:** bağlam ve kayıt (§12): her karar ve yarım iş dosyaya, alt adımda günlük girdisi, %60'ta devir notu, sıkıştırmadan sonra önce durum doğrulanır.
- **v2.4 · 05.12.2026:** yönetim kurulu rolleri (`references/kurul.md`); strateji ve pazarlama yöntemi, yeni proje yol haritası (`references/yontem.md`); katalogdaki skill'lerin kurulumu.
- **v2.3 · 05.12.2026:** adı Director; skill ve araç kataloğu (§11); her değişiklik `ponytail-review`'dan, depo düzenli `ponytail-audit`'ten (§10).
- **v2.2 · 05.12.2026:** adı Telsiz; tasarım (§9) ve kod (§10) bölümleri; proje sahibi adsız.
- **v2.1 · 05.12.2026:** zil yalnız iş ya da cevap bekleniyorsa; akşam turu 24 saattir anılmayan mesajın zilini çalar; zil metni protokole bağlı.
- **v2 · 04.12.2026:** zil, kutu sınırı, kalite kapıları.
