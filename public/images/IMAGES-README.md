# 📸 Guide des Images

## Images Requises (Optionnel)

Le site fonctionne parfaitement avec des **placeholders SVG animés** déjà intégrés. Cependant, pour une expérience visuelle optimale, vous pouvez ajouter vos propres images :

### 1. poster-hero.jpg
- **Emplacement** : `/public/images/poster-hero.jpg`
- **Dimensions recommandées** : 1920 × 1080 pixels (Full HD)
- **Format** : JPG ou PNG
- **Poids** : < 500 Ko (optimisé)
- **Utilisation** : Image de fond de la section Hero
- **Style suggéré** : 
  - Ambiance sombre et mystérieuse
  - Esthétique années 80 / rétro
  - Thème horror/thriller
  - Couleurs froides (bleus, rouges)

**Suggestions de sources gratuites** :
- Unsplash : Recherchez "80s neon dark", "retro horror atmosphere"
- Pexels : "dark forest", "neon lights", "vintage horror"
- Pixabay : "stranger things inspired", "80s aesthetic"

---

### 2. character-eleven.png
- **Emplacement** : `/public/images/character-eleven.png`
- **Dimensions recommandées** : 500 × 600 pixels
- **Format** : PNG (avec transparence)
- **Poids** : < 200 Ko
- **Utilisation** : Image dans la section Lore
- **Style suggéré** :
  - Silhouette ou personnage sur fond transparent
  - Style minimaliste
  - Couleurs qui s'harmonisent avec la palette (cyan, rouge)

**Alternative** : Vous pouvez aussi utiliser une illustration du "Gate" (portail) ou tout autre élément visuel thématique.

---

## Images SVG Déjà Fournies ✅

### Logos des Partenaires (3 fichiers)
```
✓ partners-netflix.svg         - Logo stylisé Netflix
✓ partners-hawkins-lab.svg     - Logo fictif Hawkins Lab
✓ partners-surfer-boy-pizza.svg - Logo fictif Surfer Boy Pizza
```

Ces fichiers SVG sont **déjà créés et prêts à l'emploi**.

---

## Placeholders Actuels

Si vous ne fournissez pas les images JPG/PNG, le site utilise :

### Hero Section
- **Gradient CSS** avec overlay de brume rouge
- **Radial gradient** pour simuler une atmosphère
- Fonctionne parfaitement sans image de fond

### Lore Section
- **SVG animé** représentant "The Gate" avec :
  - Cercles concentriques animés
  - Effet de glow rouge
  - Animations CSS natives
  - Très performant et stylisé

### Episode Cards
- **SVG placeholders** pour chaque carte d'épisode
- Affichage du numéro d'épisode stylisé
- Design cohérent avec le thème

---

## Optimisation des Images

Si vous ajoutez vos propres images, pensez à les optimiser :

### Outils en ligne gratuits
1. **TinyPNG** : https://tinypng.com/ (compression JPG/PNG)
2. **Squoosh** : https://squoosh.app/ (by Google, très puissant)
3. **ImageOptim** : https://imageoptim.com/ (Mac only)

### Ligne de commande (optionnel)
```bash
# Installer imagemagick
brew install imagemagick  # macOS
sudo apt install imagemagick  # Linux

# Redimensionner et optimiser
convert input.jpg -resize 1920x1080^ -quality 85 poster-hero.jpg
```

---

## Format d'Image Moderne (WebP)

Pour des performances optimales, vous pouvez utiliser le format WebP :

```bash
# Convertir en WebP avec imagemagick
convert poster-hero.jpg -quality 85 poster-hero.webp
```

Puis dans le code, utilisez :
```html
<picture>
  <source srcset="poster-hero.webp" type="image/webp">
  <img src="poster-hero.jpg" alt="Hero">
</picture>
```

---

## Checklist Images

- [ ] poster-hero.jpg ajouté (ou utiliser le placeholder)
- [ ] character-eleven.png ajouté (ou utiliser le placeholder)
- [ ] Images optimisées (< 500 Ko pour hero)
- [ ] Images testées dans le site
- [ ] Rendu correct sur mobile et desktop

---

## Note Importante

**Le site est 100% fonctionnel sans ajouter d'images supplémentaires** grâce aux placeholders SVG et CSS. Les images sont optionnelles et servent uniquement à personnaliser l'expérience visuelle.

Les placeholders ont été conçus pour :
- ✅ Être visuellement cohérents avec le thème
- ✅ S'adapter parfaitement au responsive design
- ✅ Maintenir des performances optimales
- ✅ Respecter l'accessibilité (pas de texte dans images)

---

**Bon design ! 🎨**

