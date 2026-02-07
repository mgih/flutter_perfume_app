\## Flutter Perfume App



Une application Flutter pour afficher une liste de parfums et leurs détails.  

Elle permet de naviguer entre la liste des parfums et la page détail d’un parfum avec les informations suivantes : nom, marque, prix, description, famille, notes, saison, catégorie et image.



---



\## 🖼️ Fonctionnalités



\- Affichage d’une \*\*liste de parfums\*\* avec images locales.

\- Page détail pour chaque parfum avec toutes les informations.

\- Gestion des \*\*images manquantes\*\* avec un message `"Image non trouvée"`.

\- Catégories de parfums : Homme, Femme, Mixte.

\- Affichage du prix, du prix barré (si applicable), et taille du parfum.

\- Bouton “Ajouter au panier” (démo).



---



\## 🛠️ Technologies utilisées



\- \*\*Flutter\*\* – framework pour développer des applications mobiles multiplateformes.

\- \*\*Dart\*\* – langage de programmation utilisé par Flutter.

\- \*\*cupertino\_icons\*\* – icônes iOS pour Flutter.

\- \*\*go\_router\*\* – gestionnaire de navigation.

\- \*\*Assets locaux\*\* – images stockées dans le dossier `assets/images`.



---



\## 📂 Structure du projet



```text

flutter\_perfume\_app/

├─ assets/

│  └─ images/        # Images locales des parfums

├─ lib/

│  ├─ main.dart

│  ├─ model/perfume.dart

│  ├─ screens/perfume\_list\_page.dart

│  └─ screens/details\_screen.dart

├─ pubspec.yaml

├─ .gitignore

└─ README.md



\## ⚙️ Installation



\*\*Cloner le projet :\*\*





git clone https://github.com/mgh/Flutter\_perfume\_app.git

cd Flutter\_perfume\_app



Installer les dépendances :



flutter pub get





Lancer l’application :



flutter run









---



