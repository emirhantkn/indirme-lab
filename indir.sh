#!/bin/bash
if wget --limit-rate=10 --progress=dot:giga "$1"
then
    mesaj="Indirme tamamlandi."
else
    mesaj="Indirme sirasinda hata olustu."
fi

printf 'To: emirhan.tekiin@outlook.com\nSubject: Indirme sonucu\n\n%s\n' "$mesaj" | msmtp emirhan.tekiin@outlook.com
