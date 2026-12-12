@echo off
chcp 65001 >nul
title NOVA AI - Moteur natif llama.cpp (Sans Ollama)
echo ========================================================
echo   NOVA AI - Demarrage du moteur llama-server (40 Go+)
echo ========================================================
echo.

:: Recherche automatique d'un fichier .gguf dans le dossier courant ou Downloads
set "MODEL_PATH="
for %%F in (*.gguf) do (
    set "MODEL_PATH=%%F"
    goto :FOUND
)
for %%F in ("%USERPROFILE%\Downloads\*.gguf") do (
    set "MODEL_PATH=%%F"
    goto :FOUND
)

echo [!] Aucun fichier .gguf trouve dans ce dossier ni dans Telechargements.
set /p "MODEL_PATH=Glisse ici ton fichier .gguf et appuie sur Entree : "
set "MODEL_PATH=%MODEL_PATH:"=%"
if not exist "%MODEL_PATH%" (
    echo [X] Fichier introuvable : "%MODEL_PATH%"
    pause
    exit /b 1
)

:FOUND
echo [+] Modele detecte : %MODEL_PATH%
echo [+] Lancement sur http://127.0.0.1:8080 ...
echo.

llama-server.exe -m "%MODEL_PATH%" --host 127.0.0.1 --port 8080 -c 2048 -ngl 12 -t 16
echo.
pause