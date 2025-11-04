# ✅ Liste de Vérification du Projet

Utilisez cette checklist pour vérifier que tout fonctionne correctement après l'installation.

## 🚀 Installation (2 minutes)

```bash
# Étape 1 : Installer les dépendances
npm install

# Étape 2 : Lancer le serveur
npm run dev
```

**Attendu** : Message "Local: http://localhost:4321/" dans le terminal

---

## 🧪 Tests Fonctionnels

### 1. Header / Navigation
- [ ] Le logo "STRANGER THINGS" est visible en haut à gauche avec effet flicker
- [ ] Les liens de navigation sont visibles (Home, Episodes, Lore, Partners, Watch)
- [ ] Le header reste fixe lors du scroll
- [ ] **Mobile** : Le menu hamburger apparaît et fonctionne (3 barres)
- [ ] **Mobile** : Cliquer sur hamburger ouvre le menu latéral avec glow rouge
- [ ] Cliquer sur un lien ferme le menu mobile et scroll vers la section

### 2. Hero Section
- [ ] Titre "Welcome to Hawkins" visible avec effet de couleur rouge
- [ ] Sous-titre visible avec la tagline complète
- [ ] Bouton "Enter the Upside Down" rouge avec glow
- [ ] Bouton change de couleur au hover (rouge → orange)
- [ ] Flèche de scroll animée en bas de page
- [ ] **Desktop** : Hauteur = 100vh (plein écran)
- [ ] **Mobile** : Hauteur = 70vh
- [ ] Effet grain/CRT visible (texture légère)
- [ ] Scanlines subtiles visibles

### 3. Stats Section
- [ ] 4 cartes de statistiques visibles
- [ ] Compteurs : "100K+ Viewers", "4 Seasons", "20+ Creatures", "12 Awards"
- [ ] Les chiffres sont en couleur cyan (#00FFF0)
- [ ] **Animation** : Les compteurs s'animent de 0 à leur valeur quand on scroll
- [ ] Effet stagger (animations décalées)
- [ ] Hover sur une carte : bordure cyan et légère élévation
- [ ] **Mobile** : 2 colonnes
- [ ] **Desktop** : 4 colonnes

### 4. Episodes Section
- [ ] Titre "Popular Episodes" en rouge avec glow
- [ ] 3 cartes d'épisodes visibles
- [ ] Chaque carte affiche : image placeholder SVG, tag (Pilot/Popular/Epic), saison, titre, description
- [ ] Hover sur une carte : bordure rouge glow et élévation 3D
- [ ] Lien "Watch Now" avec flèche
- [ ] Flèche se déplace au hover
- [ ] **Desktop** : 3 colonnes
- [ ] **Mobile < 640px** : Scroll horizontal avec snap
- [ ] **Mobile > 640px** : 1 colonne

### 5. Testimonials Section
- [ ] Titre "What Critics Say" visible
- [ ] 3 cartes de témoignages
- [ ] Chaque carte affiche : 5 étoiles dorées, citation, avatar (initiales), nom, rôle
- [ ] Guillemets stylisés en cyan en arrière-plan
- [ ] Hover : bordure cyan et glow subtil
- [ ] **Desktop** : 3 colonnes
- [ ] **Mobile** : 1 colonne

### 6. Lore Section
- [ ] Titre "Enter the Upside Down" en rouge avec glow
- [ ] Image SVG animée du "Gate" à gauche (cercles qui pulsent)
- [ ] Texte narratif à droite avec mots-clés en cyan (Upside Down, Mind Flayer, etc.)
- [ ] Citation highlight en amber avec bordure rouge
- [ ] Bouton "Watch Now on Netflix" (style secondaire cyan)
- [ ] Overlay de brume rouge visible (rgba avec opacité 0.2)
- [ ] Effet de glow autour de l'image
- [ ] **Desktop** : Image à gauche, texte à droite
- [ ] **Mobile** : Image en haut, texte en bas

### 7. Partners Section
- [ ] Titre "Partners & Collaborators" visible
- [ ] 3 logos : Netflix, Hawkins Lab, Surfer Boy Pizza
- [ ] Logos sur fond bleu foncé (#0B1C3B)
- [ ] Hover : logos s'illuminent, bordure cyan, légère élévation
- [ ] **Desktop** : 3 colonnes
- [ ] **Mobile** : 1 colonne

### 8. Footer
- [ ] Logo "STRANGER THINGS" avec effet flicker
- [ ] Tagline du footer visible
- [ ] Section Navigation avec liens (Home, Episodes, Lore, Partners)
- [ ] Section "Follow Us" avec 4 icônes sociales
- [ ] Icônes sociales : Netflix, Twitter, Instagram, YouTube
- [ ] Hover sur icône sociale : fond cyan, icône noire
- [ ] Copyright avec année actuelle (2025)
- [ ] Disclaimer : "Site non officiel..."
- [ ] **Desktop** : 3 colonnes (Brand, Nav, Social)
- [ ] **Mobile** : 1 colonne empilée

---

## 🎨 Vérifications Visuelles

### Couleurs
- [ ] Rouge principal : #D31E25 (logo, titres)
- [ ] Cyan accent : #00FFF0 (liens hover, stats)
- [ ] Amber : #FFB300 (étoiles, highlights)
- [ ] Texte primaire : #F5F5F5 (blanc cassé)
- [ ] Texte secondaire : #B3B3B3 (gris)

### Effets CSS
- [ ] Effet grain/CRT visible sur Hero
- [ ] Scanlines subtiles sur Hero
- [ ] Effet neon flicker sur logo header
- [ ] Glow rouge sur bouton principal
- [ ] Glow cyan sur bouton secondaire
- [ ] Brume rouge sur section Lore
- [ ] Animations au scroll (fade-in)

### Typographie
- [ ] Titres en Cinzel (ou fallback serif)
- [ ] Corps de texte en Inter
- [ ] Stats en Orbitron (chiffres)
- [ ] Letter-spacing large sur titres

---

## ♿ Vérifications d'Accessibilité

### Clavier
- [ ] Navigation possible avec Tab
- [ ] Tous les liens ont un focus-visible cyan
- [ ] Boutons activables avec Entrée/Espace
- [ ] Menu mobile fermable avec Escape (optionnel)

### Lecteur d'écran (optionnel)
- [ ] Tous les liens ont un aria-label approprié
- [ ] Images ont des alt descriptifs
- [ ] Navigation a role="navigation"
- [ ] Hamburger a aria-expanded="true/false"
- [ ] Sections ont des headings hiérarchiques (h1 → h2 → h3)

### Contraste
- [ ] Texte blanc sur fond sombre : contraste AA+
- [ ] Liens cyan sur fond sombre : lisibles
- [ ] Boutons rouges : texte blanc lisible

### Animations
- [ ] Si vous activez "Reduce motion" dans les préférences système :
  - [ ] Les animations flicker sont réduites
  - [ ] Les animations de scroll sont désactivées
  - [ ] Le site reste fonctionnel

---

## 📱 Vérifications Responsive

### Mobile (< 768px)
- [ ] Menu hamburger visible
- [ ] Hero à 70vh
- [ ] Stats en 2 colonnes
- [ ] Episodes en scroll horizontal OU 1 colonne
- [ ] Testimonials en 1 colonne
- [ ] Lore : image puis texte (empilé)
- [ ] Partners en 1 colonne
- [ ] Footer empilé verticalement
- [ ] Pas de scroll horizontal involontaire
- [ ] Touch targets >= 44px

### Tablette (768px - 1024px)
- [ ] Navigation horizontale visible
- [ ] Grids s'adaptent (2-3 colonnes selon sections)
- [ ] Images responsive

### Desktop (> 1024px)
- [ ] Max-width 1200px respecté
- [ ] Padding latéral approprié
- [ ] Hero plein écran (100vh)
- [ ] Toutes les grids à leur max (3-4 colonnes)

---

## ⚡ Vérifications de Performance

### Chargement
- [ ] Page se charge en < 3 secondes (dev mode)
- [ ] Polices Google Fonts se chargent progressivement
- [ ] Images se chargent avec lazy-loading
- [ ] Pas d'erreurs dans la console du navigateur

### Interactions
- [ ] Animations fluides (60 fps)
- [ ] Hover states réactifs
- [ ] Scroll fluide entre sections
- [ ] Pas de lag lors de l'ouverture du menu mobile

### Console
- [ ] Ouvrir DevTools (F12)
- [ ] Aucune erreur JavaScript rouge
- [ ] Aucun warning CSS majeur

---

## 🔧 Vérifications Techniques

### Fichiers
- [ ] Tous les fichiers .astro se compilent sans erreur
- [ ] Toutes les images SVG se chargent
- [ ] Les variables CSS sont correctement importées
- [ ] Le favicon apparaît dans l'onglet du navigateur

### Build de Production
```bash
npm run build
```
- [ ] Build réussit sans erreur
- [ ] Dossier /dist/ créé avec fichiers HTML/CSS/JS
- [ ] Taille totale raisonnable (< 500 Ko sans images)

### Preview de Production
```bash
npm run preview
```
- [ ] Le site de production fonctionne correctement
- [ ] Toutes les fonctionnalités identiques au mode dev

---

## 📊 Résultat Attendu

### Checklist de Succès
```
✅ Installation réussie (npm install)
✅ Serveur démarre (npm run dev)
✅ Toutes les 8 sections visibles
✅ Navigation fonctionne (desktop + mobile)
✅ Animations au scroll fonctionnent
✅ Responsive sur tous breakpoints
✅ Aucune erreur console
✅ Build de production réussit
✅ Accessibilité clavier OK
✅ Effets visuels (grain, glow, flicker) visibles
```

### Si tout est ✅
**🎉 Félicitations ! Le projet fonctionne parfaitement !**

### Si des ❌ apparaissent
1. Vérifiez la version de Node.js (>= 18)
2. Supprimez node_modules et réinstallez
3. Videz le cache du navigateur (Ctrl+Shift+R)
4. Consultez GUIDE.md pour le dépannage

---

## 🐛 Problèmes Courants et Solutions

### "Cannot find module 'astro'"
```bash
rm -rf node_modules package-lock.json
npm install
```

### "Port 4321 is already in use"
```bash
# Changez le port dans astro.config.mjs
server: { port: 3000 }
```

### Les polices ne se chargent pas
- Vérifiez votre connexion internet
- Les polices proviennent de Google Fonts CDN

### Les animations ne fonctionnent pas
- Vérifiez que JavaScript est activé
- Désactivez "Reduce motion" dans les préférences système

### Le menu mobile ne s'ouvre pas
- Ouvrez la console (F12) et cherchez des erreurs JS
- Vérifiez que le viewport est < 768px

---

## 📸 Captures d'Écran Suggérées

Pour vérifier visuellement, prenez des captures d'écran de :
1. Hero section (plein écran)
2. Menu mobile ouvert
3. Episode cards avec hover
4. Section Lore avec brume rouge
5. Footer complet

---

## ✅ Validation Finale

- [ ] Toutes les sections de cette checklist sont validées
- [ ] Le site fonctionne sur Chrome, Firefox, Safari, Edge
- [ ] Le site fonctionne sur mobile (responsive)
- [ ] Aucune erreur dans la console
- [ ] Le build de production réussit

**Date de vérification** : _______________

**Testé sur** : 
- [ ] Chrome
- [ ] Firefox  
- [ ] Safari
- [ ] Edge
- [ ] Mobile (quel device : _____________)

---

**🎬 Le projet est prêt pour la production !**

