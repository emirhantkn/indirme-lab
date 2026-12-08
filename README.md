# Nohup ile dosya indirme

SSH bağlantısını kapattığımda indirme işleminin devam etmesi için bu denemeyi yaptım.

indir.sh dosyasında wget kullandım. İndirmek için kendi GitHub projemdeki setup.sh dosyasının bağlantısını verdim. Dosya küçük olduğu için hemen bitiyordu, denemeye zaman kalması için hızı 10 bayt/saniye yaptım.

Başlatmak için:

nohup bash indir.sh "DOSYA_LINKI" > download.log 2>&1 < /dev/null &

nohup bağlantı kapandığında işlemin devam etmesini sağlar.
Sondaki & işlemi arka planda başlatır.
İndirme bilgileri ve hatalar download.log dosyasına yazılır.

Loga bakmak için:

tail -n 20 download.log

Logda dosyanın 76 saniyede tamamen indirildiğini gördüm.
Ubuntu kapatılırsa indirme de durur.

Indirme sonucunu mail olarak gonderecek sekilde guncelledim.
Basariliysa tamamlandi, basarisizsa hata mesaji geliyor.
Mail gondermek icin msmtp kullandim.
Sifre iceren .msmtprc dosyasi projeye eklenmedi.
