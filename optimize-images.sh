#!/bin/bash

# Script d'optimisation automatique des images pour Stranger Things
# Convertit et optimise toutes les images en WebP

echo "🚀 Optimisation des images Stranger Things..."
echo "=============================================="

# Vérifier que cwebp est installé
if ! command -v cwebp &> /dev/null; then
    echo "❌ Erreur: cwebp n'est pas installé"
    echo "Installation:"
    echo "  macOS:   brew install webp"
    echo "  Linux:   sudo apt install webp"
    echo "  Windows: choco install webp"
    exit 1
fi

# Naviguer vers le dossier images
cd public/images || exit 1

echo ""
echo "📸 Traitement des images..."
echo ""

# 1. Optimiser le hero background
if [ -f "poster-hero.png" ]; then
    echo "🖼️  Hero Background (poster-hero.png)"
    SIZE_BEFORE=$(du -h poster-hero.png | cut -f1)
    cwebp -q 80 -resize 1920 1080 poster-hero.png -o poster-hero.webp 2>/dev/null
    if [ -f "poster-hero.webp" ]; then
        SIZE_AFTER=$(du -h poster-hero.webp | cut -f1)
        echo "   ✓ Avant: $SIZE_BEFORE → Après: $SIZE_AFTER"
    fi
else
    echo "⚠️  poster-hero.png non trouvé"
fi

echo ""

# 2. Optimiser les épisodes (PNG/JPG → WebP)
for ext in png jpg jpeg; do
    for file in episode-*.$ext; do
        if [ -f "$file" ]; then
            filename="${file%.*}"
            echo "🎬 $file"
            SIZE_BEFORE=$(du -h "$file" | cut -f1)
            cwebp -q 75 -resize 400 500 "$file" -o "${filename}.webp" 2>/dev/null
            if [ -f "${filename}.webp" ]; then
                SIZE_AFTER=$(du -h "${filename}.webp" | cut -f1)
                echo "   ✓ Avant: $SIZE_BEFORE → Après: $SIZE_AFTER"
            fi
        fi
    done
done

# 3. Re-optimiser les WebP existants qui sont trop lourds
echo ""
echo "🔄 Vérification des WebP existants..."
for file in episode-*.webp; do
    if [ -f "$file" ]; then
        SIZE=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null)
        # Si le fichier fait plus de 50KB, le ré-optimiser
        if [ "$SIZE" -gt 51200 ]; then
            echo "🔧 Ré-optimisation: $file (trop lourd)"
            SIZE_BEFORE=$(du -h "$file" | cut -f1)
            cwebp -q 70 -resize 400 500 "$file" -o "temp_${file}" 2>/dev/null
            if [ -f "temp_${file}" ]; then
                mv "temp_${file}" "$file"
                SIZE_AFTER=$(du -h "$file" | cut -f1)
                echo "   ✓ Avant: $SIZE_BEFORE → Après: $SIZE_AFTER"
            fi
        fi
    fi
done

echo ""
echo "=============================================="
echo "✅ Optimisation terminée!"
echo ""
echo "📊 Résumé des fichiers WebP créés:"
ls -lh *.webp 2>/dev/null | awk '{print "   " $9 ": " $5}'
echo ""
echo "🎯 Prochaines étapes:"
echo "   1. Vérifier les images optimisées"
echo "   2. Lancer: npm run dev"
echo "   3. Tester la performance avec Lighthouse"
echo ""

