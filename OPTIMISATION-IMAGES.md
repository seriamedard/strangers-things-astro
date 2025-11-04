# 🚀 Guide d'Optimisation des Images

## 📊 Problèmes de Performance Actuels

**Score Performance : 54/100** ⚠️

### Images à Optimiser (Total: ~1.5 MB)

| Fichier | Poids Actuel | Dimensions | Problème | Économie Possible |
|---------|--------------|------------|----------|-------------------|
| `episode-3-starcourt.png` | **862 KiB** | 1024×1282 (affiché 319×479) | Trop lourd, mauvais format | ~700 KiB (WebP) |
| `poster-hero.png` | **329 KiB** | 1920×1080 | Format PNG non optimal | ~250 KiB (WebP) |
| `episode-1-vanishing.jpg` | **171 KiB** | Résolution excessive | Compression insuffisante | ~120 KiB |
| `episode-2-mind-flayer.webp` | **62 KiB** | 1199×1500 (affiché 399×399) | Surdimensionné | ~20 KiB |

**Économies totales possibles : ~1 MB (66% de réduction)**

---

## 🎯 Objectif : Atteindre 90+ de Performance

### Actions Prioritaires

1. ✅ **Convertir toutes les images en WebP** (gain: ~60-80%)
2. ✅ **Redimensionner aux bonnes dimensions** (gain: ~40-60%)
3. ✅ **Optimiser la compression** (gain: ~20-30%)
4. ✅ **Implémenter le lazy loading** (déjà fait ✓)
5. ✅ **Ajouter fetchpriority sur image LCP** (déjà fait ✓)

---

## 🛠️ Comment Optimiser les Images

### Méthode 1 : Outils en Ligne (Plus Simple)

#### **Squoosh.app (Recommandé)**
https://squoosh.app

**Pour chaque image :**

1. **Uploadez l'image**
2. **Sélectionnez WebP** dans le panneau de droite
3. **Réglez la qualité** :
   - Hero background : 75-80%
   - Episodes : 70-75%
   - Autres : 70%
4. **Redimensionnez** si nécessaire :
   - `poster-hero.png` : 1920×1080 → conserver
   - `episode-3-starcourt.png` : 1024×1282 → 400×500
   - `episode-1-vanishing.jpg` : → 400×500
   - `episode-2-mind-flayer.webp` : 1199×1500 → 400×500
5. **Téléchargez** le fichier optimisé

#### **TinyPNG** (Alternative)
https://tinypng.com
- Upload jusqu'à 20 images à la fois
- Compression automatique intelligente
- Format PNG/JPG uniquement

---

### Méthode 2 : Ligne de Commande (Plus Rapide)

#### **Avec ImageMagick + cwebp**

**Installation :**
```bash
# macOS
brew install imagemagick webp

# Linux
sudo apt install imagemagick webp

# Windows (avec Chocolatey)
choco install imagemagick webp
```

**Scripts d'Optimisation :**

#### 1. Hero Background (poster-hero.png → poster-hero.webp)
```bash
cwebp -q 80 -resize 1920 1080 public/images/poster-hero.png -o public/images/poster-hero.webp
```
**Économie attendue** : 329 KiB → ~70 KiB

#### 2. Episode 3 (episode-3-starcourt.png → webp)
```bash
cwebp -q 75 -resize 400 500 public/images/episode-3-starcourt.png -o public/images/episode-3-starcourt.webp
```
**Économie attendue** : 862 KiB → ~40 KiB

#### 3. Episode 1 (episode-1-vanishing.jpg → webp)
```bash
cwebp -q 75 -resize 400 500 public/images/episode-1-vanishing.jpg -o public/images/episode-1-vanishing.webp
```
**Économie attendue** : 171 KiB → ~35 KiB

#### 4. Episode 2 (episode-2-mind-flayer.webp → optimisé)
```bash
cwebp -q 70 -resize 400 500 public/images/episode-2-mind-flayer.webp -o public/images/episode-2-mind-flayer-opt.webp
mv public/images/episode-2-mind-flayer-opt.webp public/images/episode-2-mind-flayer.webp
```
**Économie attendue** : 62 KiB → ~30 KiB

---

### Méthode 3 : Script Automatique (Batch)

Créez un fichier `optimize-images.sh` :

```bash
#!/bin/bash

# Naviguer vers le dossier images
cd public/images

# Optimiser le hero background
echo "Optimizing hero background..."
cwebp -q 80 -resize 1920 1080 poster-hero.png -o poster-hero.webp

# Optimiser les épisodes
echo "Optimizing episodes..."
for file in episode-*.{png,jpg,jpeg}; do
  if [ -f "$file" ]; then
    filename="${file%.*}"
    cwebp -q 75 -resize 400 500 "$file" -o "${filename}.webp"
    echo "✓ Optimized: $file → ${filename}.webp"
  fi
done

# Optimiser les webp existants
for file in episode-*.webp; do
  if [ -f "$file" ]; then
    cwebp -q 70 -resize 400 500 "$file" -o "temp_${file}"
    mv "temp_${file}" "$file"
    echo "✓ Re-optimized: $file"
  fi
done

echo "✅ All images optimized!"
```

**Lancez le script :**
```bash
chmod +x optimize-images.sh
./optimize-images.sh
```

---

## 📋 Dimensions Cibles par Type

| Type d'image | Dimensions Optimales | Format | Qualité WebP |
|--------------|----------------------|--------|--------------|
| Hero background | 1920×1080 | WebP | 75-80% |
| Episode cards | 400×500 | WebP | 70-75% |
| Partners logos | 200×60 (SVG) | SVG | - |
| Favicon | 32×32 (SVG) | SVG | - |

---

## ✅ Checklist d'Optimisation

### Étape 1 : Conversion en WebP
- [ ] `poster-hero.png` → `poster-hero.webp` (1920×1080, 80%)
- [ ] `episode-1-vanishing.jpg` → `episode-1-vanishing.webp` (400×500, 75%)
- [ ] `episode-2-mind-flayer.webp` → optimiser (400×500, 70%)
- [ ] `episode-3-starcourt.png` → `episode-3-starcourt.webp` (400×500, 75%)

### Étape 2 : Vérification
```bash
# Vérifier les tailles des fichiers
ls -lh public/images/*.webp

# Résultat attendu :
# poster-hero.webp       ~70K
# episode-1-vanishing.webp  ~35K
# episode-2-mind-flayer.webp ~30K
# episode-3-starcourt.webp  ~40K
```

### Étape 3 : Mise à Jour des Références

**Fichiers à mettre à jour (déjà fait ✓) :**
- ✅ `src/components/Hero.astro` - image LCP avec fetchpriority
- ✅ `src/components/Episodes.astro` - picture avec source WebP
- ✅ `src/layouts/default.astro` - preload de l'image hero

### Étape 4 : Test
```bash
npm run build
npm run preview
```

Ouvrez DevTools → Lighthouse → Lancez l'audit

**Score attendu après optimisation : 85-95/100** 🎯

---

## 🎨 Paramètres de Compression Recommandés

### WebP Quality Guide

| Type de contenu | Qualité | Résultat |
|-----------------|---------|----------|
| Photos haute qualité | 80-85% | Excellent, quasi invisible |
| Photos standard | 70-75% | Très bon, léger flou acceptable |
| Images avec texte | 75-80% | Bon, texte lisible |
| Backgrounds | 65-75% | Acceptable, détails moins critiques |

**Pour Stranger Things :**
- Hero (poster-hero) : **80%** (image principale LCP)
- Episodes cards : **70-75%** (bon compromis)
- Autres assets : **70%**

---

## 📊 Gain de Performance Attendu

### Avant Optimisation
```
Total images : 1,425 KiB
LCP : ~3.5s
Performance Score : 54/100
```

### Après Optimisation
```
Total images : ~175 KiB (-88%)
LCP : ~1.2s (-66%)
Performance Score : 85-95/100
```

### Autres Optimisations Appliquées

✅ **Fonts asynchrones** - Google Fonts avec `media="print"` + onload  
✅ **Image LCP préchargée** - `<link rel="preload">` dans head  
✅ **fetchpriority="high"** - sur l'image hero  
✅ **Lazy loading** - toutes les images hors viewport  
✅ **Layout shift fix** - Header avec requestAnimationFrame  
✅ **GPU acceleration** - will-change sur animations  
✅ **Picture element** - WebP avec fallback  

---

## 🚨 Erreurs Courantes à Éviter

### ❌ Mauvais
```html
<img src="huge-image.png" width="100">
```
→ Télécharge une image énorme même si affichée petite

### ✅ Correct
```html
<picture>
  <source type="image/webp" srcset="image-400w.webp">
  <img src="image-400w.jpg" width="400" height="500" loading="lazy">
</picture>
```

---

## 🔍 Vérification Finale

### Commandes de Test

```bash
# 1. Vérifier les poids
du -sh public/images/*.{webp,jpg,png} 2>/dev/null | sort -h

# 2. Comparer avant/après
echo "Hero:"
stat -f%z public/images/poster-hero.png
stat -f%z public/images/poster-hero.webp

# 3. Build de production
npm run build

# 4. Analyser le bundle
ls -lh dist/_astro/
```

### Lighthouse Audit
1. Ouvrir Chrome DevTools (F12)
2. Onglet "Lighthouse"
3. Sélectionner "Performance"
4. Mode "Desktop" ou "Mobile"
5. Cliquer "Analyze page load"

**Cibles à atteindre :**
- Performance : **90+**
- LCP : **< 2.5s**
- CLS : **< 0.1**
- FID : **< 100ms**

---

## 💡 Conseils Pro

### 1. Format Moderne (WebP vs AVIF)
- **WebP** : Excellent support (96%), compression -30% vs JPEG
- **AVIF** : Meilleur compression (-50%), mais support limité (85%)
- **Recommandation** : WebP pour compatibilité maximale

### 2. Responsive Images
Pour des images très grandes, utilisez srcset :
```html
<img 
  srcset="
    hero-small.webp 640w,
    hero-medium.webp 1280w,
    hero-large.webp 1920w
  "
  sizes="100vw"
  src="hero-large.webp"
>
```

### 3. Placeholder LQIP (Low Quality Image Placeholder)
Générer une version ultra-compressée pour le chargement :
```bash
cwebp -q 10 -resize 40 50 image.jpg -o image-placeholder.webp
```

---

## 📞 Ressources Supplémentaires

- **Squoosh** : https://squoosh.app
- **TinyPNG** : https://tinypng.com
- **ImageOptim** : https://imageoptim.com (macOS)
- **WebP Converter** : https://convertio.co/webp-converter/
- **Lighthouse CI** : https://github.com/GoogleChrome/lighthouse-ci

---

## ✅ Résumé des Actions

1. ✅ **Code optimisé** (Hero, Episodes, Header, Layout)
2. ⚠️ **Images à convertir en WebP** (commandes fournies ci-dessus)
3. ✅ **Fonts chargées asynchronement**
4. ✅ **Layout shifts corrigés**
5. ✅ **LCP optimisé avec fetchpriority**

**Prochaine étape : Convertir les images avec les commandes ci-dessus ! 🚀**

---

**Score attendu après optimisation des images : 85-95/100** 🎯

