# Démonstration (10 minutes)

## Application web autonome

Sous Windows, depuis la racine du dépôt :

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File demo/start.ps1
```

Garder le terminal ouvert et ouvrir [Prism dans le navigateur](http://127.0.0.1:8000/). Choisir **BLIP Base** et **Pleine** pour l'inférence sur CPU. Le premier essai peut télécharger environ 1 Go de poids. Pour préparer la soutenance, effectuer une première génération à l'avance avec [la photo de Rocco](rocco.jpg).

La photo de Rocco est dans le domaine public, publiée par Mikebaldwin sur [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Yellow_Lab_Rocco.jpg).

## Lancement sur Google Colab

Ouvrir [`notebooks/05_demo.ipynb`](../notebooks/05_demo.ipynb), sélectionner un GPU T4 puis exécuter toutes les cellules. Le tableau de bord apparaît sous la cellule de vérification. Sélectionner **BLIP Base / 4 bits** pour reproduire la configuration recommandée.

Le [clip de démonstration](Prism_demo.mp4) montre le chargement de l'image et la génération d'une légende.

## Préparation

Lancer le serveur sur un GPU, précharger BLIP avec une image et créer un quick run terminé. Garder une image avec personnes et une image avec plusieurs objets pour montrer les limites.

## Scénario

1. **0:00–1:00 — problème.** Produire des légendes coûte cher ; la quantification économise de la mémoire mais peut dégrader le sens.
2. **1:00–2:00 — architecture.** Montrer le schéma README, le worker mono-GPU et SQLite.
3. **2:00–4:00 — image unique.** Charger une image, comparer BLIP/GIT et lire latence/VRAM.
4. **4:00–6:00 — expérience.** Créer une matrice 2 × 3 sur 10 images ; expliquer les paramètres figés.
5. **6:00–8:00 — résultats.** Ouvrir un run de 500 images, comparer BLEU/ROUGE/latence/VRAM et montrer deux erreurs qualitatives.
6. **8:00–9:00 — robustesse.** Montrer l’API, l’export CSV et les tests.
7. **9:00–10:00 — limites.** Biais, hallucinations, revue humaine et extension CLIPScore/human evaluation.

