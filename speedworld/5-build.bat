@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "$u=New-Object System.Text.UTF8Encoding $false; $r={param($f) [IO.File]::ReadAllText((Join-Path $PWD $f),[Text.Encoding]::UTF8)}; $s=(& $r 'src/00_head.html')+(& $r 'three.min.js')+\"`n</script><script>`n\"+((@('02_core','03_world','04_car','05_ai','06_game') | %% { & $r ('src/'+$_+'.js') }) -join \"`n\")+\"`n</script></html>\"; [IO.File]::WriteAllText((Join-Path $PWD 'index.html'),$s,$u)"
echo Done: index.html
pause
