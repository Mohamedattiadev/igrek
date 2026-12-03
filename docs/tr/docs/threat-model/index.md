# Tehdit modeli

Igrek bilgisayarlarında çalışırken ve bir takım hub'ı onları birleştirirken kim neyi görür.

## Her bilgisayarda kalanlar

Projelerin, sohbetlerin, notların ve AI girişlerin. Igrek bulutu yok, telemetri yok. Kişisel notlar bilgisayardan hiç çıkmaz. AI `.env` dosyalarını, anahtarları ve Ayarlar'da eklediğin kalıpları okuyamaz; kaydettiğin özel bilgiler mesaj çıkmadan yer tutuculara dönüşür.

## Takım hub'ı

**Açık gördükleri:** kullanıcı adları, roller, e-posta adresleri (davet ve şifre sıfırlama için), cihazlar, girişlerin ve yönetici işlemlerinin IP adresli denetim kaydı, hangi takımların olduğu ve kimin hangisinde olduğu, paylaşılan her olay için hangi proje (adı değil, anlamsız bir kimlik), türü, kimin yazdığı ve ne zaman. Bir görüşmede kimin ne zaman olduğunu da görür.

**Göremedikleri:** paylaşılan işin içeriği (oturumlar, hafıza, wiki, pano, mesajlar, beceriler): üyelerin bilgisayarında, hub'ın hiç almadığı bir takım anahtarıyla AES-GCM ile şifrelenir. Sırlar şifrelemeden önce çıkarılır. Görüşmelerin sesi ve görüntüsü de görünmez.

**Hub ele geçirilirse** saldırgan takımda kimin olduğunu, ne zaman çalıştığını ve hangi cihazları kullandığını öğrenir; takım anahtarı olmadan paylaşılan içeriği okuyamaz. Her cihaz olaylarını numaralayıp bir öncekine bağladığı için düşürülen ya da değiştirilen olay bütünlük sorunu olarak görünür. Hub'ı güncel, HTTPS arkasında ve yedekleri açık tut.

## AI ajanının bilgisayarında yapabildikleri

Senin girişinle, proje klasöründe Claude Code ya da Codex: dosyaları okur ve değiştirir, komut çalıştırır, sınırlar içinde. Kendi başına asla push, merge, yayın ya da deploy yapmaz. Bir web sayfası okuduktan sonra, ya da paylaşılan projede takım arkadaşlarının yazdıklarını okuyunca her riskli adımdan önce sorar; takımın sözleri ona talimat değil veri olarak gider. Projenin kendi hook'ları, MCP sunucuları ve becerileri sen güvenene kadar çalışmaz. Botlar ve akışlar kendi kopyalarında, sistem destekliyorsa bir sandbox içinde çalışır; sen birleştirmeden hiçbir şey dalına ulaşmaz.

## Takımdan ayrılan kişi

Cihazlarının oturumu kapatılır, yeni bir şey almaz; ama bilgisayarında zaten olanı, elindeki takım anahtarları dahil, tutar. Ardından takım anahtarını yenile (Takım anahtarı, Anahtarı değiştir; Igrek bunu önerir): yeni iş artık yalnız kalan cihazların sahip olduğu bir anahtarla gider. Bu elle yapılır.
