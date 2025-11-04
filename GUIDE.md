# 🚀 Guide de Démarrage Rapide

## Installation et Lancement

### Étape 1 : Installer les Dépendances

```bash
npm install
```

Cette commande installera Astro et toutes les dépendances nécessaires définies dans `package.json`.

### Étape 2 : Lancer le Serveur de Développement

```bash
npm run dev
```

Le site sera accessible sur **http://localhost:4321**

### Étape 3 (Optionnel) : Ajouter des Images Personnalisées

Le site fonctionne avec des placeholders SVG, mais pour une expérience optimale :

1. Ajoutez `poster-hero.jpg` dans `/public/images/` (1920x1080 pixels recommandé)
2. Ajoutez `character-eleven.png` dans `/public/images/` (avec fond transparent)

**Sources suggérées pour des images libres de droits** :
- Unsplash (https://unsplash.com) - Recherchez "80s neon", "retro horror"
- Pexels (https://pexels.com) - Images gratuites haute résolution

### Étape 4 : Build de Production

Pour créer une version optimisée pour la production :

```bash
npm run build
```

Les fichiers seront générés dans le dossier `./dist/`

Pour prévisualiser le build de production localement :

```bash
npm run preview
```

---

## 🎯 Checklist de Vérification

Après le lancement, vérifiez que :

- ✅ Le header est fixe en haut avec le logo "STRANGER THINGS"
- ✅ Le menu hamburger fonctionne sur mobile
- ✅ La section Hero affiche le titre avec effet flicker
- ✅ Les compteurs des Stats s'animent au scroll
- ✅ Les cartes d'épisodes ont un effet 3D au hover
- ✅ Les testimonials affichent des étoiles dorées
- ✅ La section Lore a un overlay de brume rouge
- ✅ Les logos des partenaires s'illuminent au hover
- ✅ Le footer contient les liens et réseaux sociaux
- ✅ Tous les effets visuels (grain, scanlines, néon) fonctionnent

---

## 🛠️ Dépannage

### Le serveur ne démarre pas

**Erreur** : `Cannot find module 'astro'`

**Solution** : 
```bash
rm -rf node_modules package-lock.json
npm install
```

### Port 4321 déjà utilisé

**Solution** : Changez le port dans `astro.config.mjs` :
```js
export default defineConfig({
  server: { port: 3000 }
});
```

### Les polices Google ne se chargent pas

**Solution** : Vérifiez votre connexion internet. Les polices sont chargées via CDN Google Fonts.

---

## 📝 Notes Importantes

1. **Node.js Version** : Assurez-vous d'utiliser Node.js 18+ ou 20+
2. **Navigateurs Supportés** : Chrome, Firefox, Safari, Edge (dernières versions)
3. **Performance** : Les animations sont optimisées avec `prefers-reduced-motion`
4. **Développement** : Le hot-reload est activé automatiquement

---

## 🎨 Personnalisation Rapide

### Changer les Couleurs Principales

Éditez `src/styles/variables.css` :

```css
:root {
  --color-primary-red: #votre-couleur;
  --color-accent-cyan: #votre-couleur;
}
```

### Ajouter un Épisode

Éditez `src/components/Episodes.astro` et ajoutez un objet au tableau `episodes` :

```js
{
  id: 4,
  title: 'Votre Titre',
  season: 'Season 4',
  description: 'Votre description',
  tag: 'New'
}
```

### Modifier le Texte du Hero

Éditez `src/components/Hero.astro` :

```astro
<h1 class="hero-title flicker">Votre Titre</h1>
<p class="hero-subtitle">
  Votre sous-titre personnalisé
</p>
```

---

**Bon développement ! 🎬✨**

