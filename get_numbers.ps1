$h = (Invoke-WebRequest -Uri 'https://maktabulilm.com' -UseBasicParsing).Content
[regex]::Matches($h, '(?i)(?:phone|call|contact|tel|whatsapp).*?([0-9\+\- ]{8,20})') | ForEach-Object { $_.Value } | Select-Object -Unique
