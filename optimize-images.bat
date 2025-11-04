@echo off
REM Script d'optimisation des images pour Windows
REM Convertit et optimise toutes les images en WebP

echo.
echo ========================================
echo Optimisation des images Stranger Things
echo ========================================
echo.

REM Vérifier que cwebp est installé
where cwebp >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERREUR] cwebp n'est pas installe
    echo.
    echo Installation avec Chocolatey:
    echo   choco install webp
    echo.
    echo Ou telechargez depuis: https://developers.google.com/speed/webp/download
    exit /b 1
)

cd public\images

echo Traitement des images...
echo.

REM Hero background
if exist poster-hero.png (
    echo [1/4] Hero Background poster-hero.png
    cwebp -q 80 -resize 1920 1080 poster-hero.png -o poster-hero.webp
    echo   ^> Cree: poster-hero.webp
    echo.
)

REM Episodes
if exist episode-1-vanishing.jpg (
    echo [2/4] Episode 1 episode-1-vanishing.jpg
    cwebp -q 75 -resize 400 500 episode-1-vanishing.jpg -o episode-1-vanishing.webp
    echo   ^> Cree: episode-1-vanishing.webp
    echo.
)

if exist episode-2-mind-flayer.webp (
    echo [3/4] Episode 2 episode-2-mind-flayer.webp re-optimisation
    cwebp -q 70 -resize 400 500 episode-2-mind-flayer.webp -o episode-2-temp.webp
    move /Y episode-2-temp.webp episode-2-mind-flayer.webp >nul
    echo   ^> Optimise: episode-2-mind-flayer.webp
    echo.
)

if exist episode-3-starcourt.png (
    echo [4/4] Episode 3 episode-3-starcourt.png
    cwebp -q 75 -resize 400 500 episode-3-starcourt.png -o episode-3-starcourt.webp
    echo   ^> Cree: episode-3-starcourt.webp
    echo.
)

echo ========================================
echo Optimisation terminee!
echo.
echo Fichiers WebP crees:
dir /b *.webp
echo.
echo Prochaines etapes:
echo   1. Verifier les images optimisees
echo   2. Lancer: npm run dev
echo   3. Tester avec Lighthouse
echo.
pause

