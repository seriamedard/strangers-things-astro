# 🎬 Guide des Images d'Épisodes

## Images Requises pour les Épisodes

Le composant `Episodes.astro` nécessite **3 images PNG** correspondant aux épisodes populaires de Stranger Things.

---

## 📋 Liste des Images à Ajouter

### 1. Episode 1 - The Vanishing (Season 1)
**Fichier** : `episode-1-vanishing.png`  
**Emplacement** : `/public/images/episode-1-vanishing.png`  
**Dimensions recommandées** : 400 × 500 pixels (ratio 4:5)  
**Format** : PNG ou JPG  
**Poids max** : 200 Ko

**Suggestions visuelles** :
- Scène de Will Byers disparu
- Vélos abandonnés dans la forêt
- Lumières clignotantes
- Ambiance sombre et mystérieuse
- Couleurs : bleus foncés, noirs

---

### 2. Episode 2 - The Mind Flayer Returns (Season 2)
**Fichier** : `episode-2-mind-flayer.png`  
**Emplacement** : `/public/images/episode-2-mind-flayer.png`  
**Dimensions recommandées** : 400 × 500 pixels (ratio 4:5)  
**Format** : PNG ou JPG  
**Poids max** : 200 Ko

**Suggestions visuelles** :
- Silhouette du Mind Flayer
- Ciel orageux rouge/noir
- Will Byers avec visions
- Créature tentaculaire
- Couleurs : rouges, noirs, orages

---

### 3. Episode 3 - The Battle of Starcourt (Season 3)
**Fichier** : `episode-3-starcourt.png`  
**Emplacement** : `/public/images/episode-3-starcourt.png`  
**Dimensions recommandées** : 400 × 500 pixels (ratio 4:5)  
**Format** : PNG ou JPG  
**Poids max** : 200 Ko

**Suggestions visuelles** :
- Centre commercial Starcourt
- Néons années 80 (roses, bleus)
- Scène d'action/bataille
- Feux d'artifice
- Couleurs : néons vifs, rouges, roses, cyans

---

## 🎨 Spécifications Techniques

### Dimensions Optimales
- **Largeur** : 400 pixels
- **Hauteur** : 500 pixels
- **Ratio d'aspect** : 4:5 (portrait)

### Format de Fichier
- **Préféré** : PNG (meilleure qualité)
- **Alternatif** : JPG (plus léger)
- **WebP** : Supporté pour performance maximale

### Optimisation
- **Compression** : Utilisez TinyPNG ou Squoosh
- **Poids cible** : 150-200 Ko par image
- **Qualité** : 85-90% (équilibre qualité/poids)

---

## 🔍 Sources Suggérées

### Option 1 : Images Libres de Droits
- **Unsplash** : https://unsplash.com
  - Recherchez : "dark forest", "80s neon mall", "storm clouds"
- **Pexels** : https://pexels.com
  - Recherchez : "retro 80s", "dark atmosphere", "neon lights"
- **Pixabay** : https://pixabay.com
  - Images gratuites haute résolution

### Option 2 : Créer vos Propres Images
- **Canva** : Créez des designs avec templates 80s
- **Photoshop/GIMP** : Composez des scènes thématiques
- **Midjourney/DALL-E** : Générez des images IA

### Option 3 : Images Placeholder Temporaires
Si vous n'avez pas encore les images finales, utilisez :
- **Placeholder.com** : https://placeholder.com/400x500
- **Lorem Picsum** : https://picsum.photos/400/500

---

## 📦 Structure des Fichiers

Une fois ajoutées, votre dossier `public/images/` devrait contenir :

```
public/images/
├── episode-1-vanishing.png       ✅ (400×500)
├── episode-2-mind-flayer.png     ✅ (400×500)
├── episode-3-starcourt.png       ✅ (400×500)
├── poster-hero.png               (1920×1080)
├── character-eleven.png          (avec transparence)
├── partners-netflix.svg          ✅ (déjà créé)
├── partners-hawkins-lab.svg      ✅ (déjà créé)
└── partners-surfer-boy-pizza.svg ✅ (déjà créé)
```

---

## 🎨 Palette de Couleurs Recommandée

Pour que les images s'harmonisent avec le design :

**Episode 1 - The Vanishing**
- Dominante : Bleus foncés (#0B1C3B)
- Accents : Cyan (#00FFF0)
- Ombres : Noir (#0A0A0A)

**Episode 2 - Mind Flayer**
- Dominante : Rouges sombres (#D31E25)
- Accents : Rouge vif (#FF003C)
- Ombres : Noir profond

**Episode 3 - Starcourt**
- Dominante : Néons roses/cyans
- Accents : Amber (#FFB300), Orange (#FF6E40)
- Ombres : Bleu foncé

---

## 🛠️ Outil de Redimensionnement Rapide

### Avec ImageMagick (ligne de commande)
```bash
# Installer ImageMagick
brew install imagemagick  # macOS
sudo apt install imagemagick  # Linux

# Redimensionner une image
convert input.jpg -resize 400x500^ -gravity center -extent 400x500 episode-1-vanishing.png

# Optimiser le poids
convert episode-1-vanishing.png -quality 85 -strip episode-1-vanishing.png
```

### En ligne (sans installation)
1. **TinyPNG** : https://tinypng.com (compression)
2. **Squoosh** : https://squoosh.app (redimensionnement + compression)
3. **ResizeImage.net** : Redimensionnement simple

---

## ✅ Checklist de Vérification

Après avoir ajouté les images, vérifiez que :

- [ ] Les 3 fichiers PNG sont dans `/public/images/`
- [ ] Noms de fichiers corrects :
  - [ ] `episode-1-vanishing.png`
  - [ ] `episode-2-mind-flayer.png`
  - [ ] `episode-3-starcourt.png`
- [ ] Dimensions : 400×500 pixels (ratio 4:5)
- [ ] Poids de chaque image : < 200 Ko
- [ ] Images optimisées (compression)
- [ ] Les images s'affichent dans le navigateur
- [ ] Effet hover zoom fonctionne
- [ ] Images responsive sur mobile

---

## 🚀 Test Rapide

Après avoir ajouté les images :

1. **Lancer le serveur** :
   ```bash
   npm run dev
   ```

2. **Ouvrir** : http://localhost:4321

3. **Vérifier** :
   - Les 3 images d'épisodes s'affichent
   - Hover sur une carte : l'image zoom légèrement
   - Mobile : les images sont responsive
   - Console : aucune erreur 404

---

## 💡 Alternative Temporaire

Si vous ne pouvez pas ajouter les images immédiatement, vous pouvez utiliser des placeholders en ligne :

**Modifiez temporairement le fichier Episodes.astro** (ligne 8, 15, 22) :

```javascript
// Placeholders temporaires
image: 'https://picsum.photos/seed/ep1/400/500'  // Episode 1
image: 'https://picsum.photos/seed/ep2/400/500'  // Episode 2
image: 'https://picsum.photos/seed/ep3/400/500'  // Episode 3
```

---

## 🎬 Résultat Attendu

Une fois les images ajoutées, chaque carte d'épisode affichera :
- ✅ Image PNG haute qualité (400×500)
- ✅ Tag coloré en haut à droite (Pilot/Popular/Epic)
- ✅ Effet zoom sur l'image au hover
- ✅ Bordure rouge glow au hover de la carte
- ✅ Responsive parfait sur tous les écrans

---

## 📞 Besoin d'Aide ?

Si vous avez des difficultés à trouver ou créer les images :
1. Utilisez des placeholders temporaires (voir section ci-dessus)
2. Le site fonctionne déjà, les images améliorent juste l'expérience
3. Vous pouvez les ajouter plus tard sans modifier le code

---

**Bon design ! 🎨🎬**

