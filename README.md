# 🎬 STRANGER THINGS - Landing Page

Une page d'atterrissage inspirée de Stranger Things avec une esthétique rétro-horreur des années 80, des effets néon et une ambiance immersive du Upside Down.

## ✨ Fonctionnalités

- **Design System Complet** : Palette de couleurs thématique avec variables CSS
- **Composants Modulaires** : Architecture Astro avec composants réutilisables
- **Effets Visuels** : Animations CRT/VHS, grain, scanlines, et effets néon flicker
- **Responsive Design** : Optimisé pour mobile, tablette et desktop
- **Accessibilité** : Conforme ARIA, contraste des couleurs AA+, support clavier
- **Performance** : Lazy loading d'images, Intersection Observer pour animations
- **Animations Interactives** : Compteurs animés, cartes 3D flottantes, transitions fluides

## 🎨 Design System

### Palette de Couleurs (HEX)
- **Primary Red**: `#D31E25` - Logo et titres
- **Glow Red**: `#FF003C` - Boutons et effets lumineux
- **Accent Cyan**: `#00FFF0` - Accents et hover states
- **Dark Blue**: `#0B1C3B` - Arrière-plans
- **Accent Amber**: `#FFB300` - Étoiles et highlights
- **Accent Orange**: `#FF6E40` - États hover

### Typographie
- **Titres** : Cinzel (Google Fonts)
- **Corps** : Inter (Google Fonts)
- **Accent** : Orbitron (Google Fonts)

## 📁 Structure du Projet

```
strangers-things/
├── astro.config.mjs
├── package.json
├── tsconfig.json
├── README.md
├── public/
│   ├── favicon.svg
│   └── images/
│       ├── poster-hero.jpg (à ajouter)
│       ├── character-eleven.png (à ajouter)
│       ├── partners-netflix.svg
│       ├── partners-hawkins-lab.svg
│       └── partners-surfer-boy-pizza.svg
└── src/
    ├── styles/
    │   ├── variables.css
    │   └── global.css
    ├── layouts/
    │   └── default.astro
    ├── components/
    │   ├── Header.astro
    │   ├── Hero.astro
    │   ├── Stats.astro
    │   ├── Episodes.astro
    │   ├── Testimonials.astro
    │   ├── Lore.astro
    │   ├── Partners.astro
    │   └── Footer.astro
    └── pages/
        └── index.astro
```

## 🚀 Installation et Démarrage

### Prérequis
- Node.js 18+ ou 20+
- npm ou pnpm

### Installation

1. **Installer les dépendances** :
```bash
npm install
```

2. **Ajouter vos images** (optionnel) :
   - Placez `poster-hero.jpg` dans `/public/images/` (1920x1080 recommandé)
   - Placez `character-eleven.png` dans `/public/images/` (avec fond transparent)
   - Le site fonctionne avec des placeholders SVG si les images ne sont pas disponibles

3. **Lancer le serveur de développement** :
```bash
npm run dev
```

Le site sera accessible sur `http://localhost:4321`

### Commandes Disponibles

| Commande | Action |
|----------|--------|
| `npm run dev` | Démarre le serveur de développement sur `localhost:4321` |
| `npm run build` | Construit le site de production dans `./dist/` |
| `npm run preview` | Prévisualise le build de production localement |

## 📱 Responsive Breakpoints

- **Mobile** : < 768px
- **Tablette** : 768px - 1024px
- **Desktop** : > 1024px

### Comportements Responsives

- **Hero** : 100vh desktop → 70vh mobile, texte centré sur mobile
- **Navigation** : Menu horizontal → hamburger avec menu latéral
- **Cartes d'épisodes** : 3 colonnes → 1 colonne ou scroll horizontal
- **Stats** : 4 colonnes → 2 colonnes
- **Section Lore** : Côte à côte → empilé verticalement
- **Partners** : Grid flexible → 1 colonne

## ♿ Accessibilité

- Balises sémantiques HTML5
- Attributs ARIA appropriés
- Contraste des couleurs AA+ sur fonds sombres
- Outlines `focus-visible` sur éléments interactifs
- Support `prefers-reduced-motion`
- Images avec attributs `alt` descriptifs
- Navigation au clavier complète

## 🎭 Sections de la Page

1. **Header** : Navigation fixe avec logo et menu
2. **Hero** : Section plein écran avec CTA principal
3. **Stats** : Compteurs animés avec chiffres clés
4. **Episodes** : Cartes d'épisodes populaires avec hover effects
5. **Testimonials** : Avis de critiques avec étoiles
6. **Lore** : Section narrative avec visuel du "Gate"
7. **Partners** : Logos des partenaires/collaborateurs
8. **Footer** : Liens de navigation et réseaux sociaux

## 🎨 Effets CSS Personnalisés

- **Grain Effect** : Texture CRT/VHS avec `grain-effect`
- **Scanlines** : Lignes de balayage TV avec `scanlines`
- **Neon Flicker** : Animation de néon clignotant avec `neon-flicker`
- **Red Mist** : Overlay de brume rouge avec `red-mist`
- **Glow Effects** : Ombres lumineuses rouges et cyan

## 🔧 Personnalisation

### Modifier les Couleurs
Éditez `/src/styles/variables.css` pour ajuster la palette de couleurs.

### Ajouter du Contenu
- **Épisodes** : Modifiez le tableau `episodes` dans `/src/components/Episodes.astro`
- **Testimonials** : Modifiez le tableau `testimonials` dans `/src/components/Testimonials.astro`
- **Partners** : Modifiez le tableau `partners` dans `/src/components/Partners.astro`

### Changer les Polices
Modifiez les liens Google Fonts dans `/src/layouts/default.astro` et les variables dans `/src/styles/variables.css`.

## 📄 Licence

Ce projet est un site de démonstration créé à des fins éducatives. Stranger Things est une propriété de Netflix. Ce site n'est pas officiel et n'est pas affilié à Netflix.

## 🙏 Crédits

- **Design** : Inspiré par l'esthétique Stranger Things
- **Typographie** : Google Fonts (Cinzel, Inter, Orbitron)
- **Framework** : Astro.js
- **Icônes** : SVG personnalisés

---

**Fait avec ❤️ et beaucoup de nostalgie des années 80**

