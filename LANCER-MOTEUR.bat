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

:NOT_FOUND
echo [!] Aucun fichier .gguf trouve dans ce dossier ni dans Telechargements.
set /p MODEL_PATH="Glisse ici ton fichier .gguf (40 Go) et appuie sur Entree : "
set MODEL_PATH=%MODEL_PATH:"=%

:FOUND
echo [+] Modele detecte : %MODEL_PATH%
echo [+] Lancement sur http://127.0.0.1:8080 ...
echo.

:: Lance llama-server avec CORS active pour GitHub Pages et dechargement GPU auto (-ngl 99)
llama-server.exe -m "%MODEL_PATH%" --host 127.0.0.1 --port 8080 -c 4096 -ngl 99 --cors-allow-origin "*"

pause
