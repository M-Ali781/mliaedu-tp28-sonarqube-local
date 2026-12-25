# TP 28 — SonarQube local et analyse d’un projet Maven

Ce laboratoire analyse un petit projet Java Spring Boot avec SonarQube Community Build. Il suit la compilation Maven, les tests, la couverture JaCoCo, puis l’interprétation du Quality Gate et des issues dans l’interface SonarQube.

## Prérequis

- Java 21 pour le serveur SonarQube Community Build 26.12
- Java 17 ou 21 pour le projet Maven
- Maven 3.2.5 ou plus récent

Docker Desktop n’étant pas disponible lors de cette exécution, le serveur utilise l’archive ZIP officielle SonarSource. Il écoute uniquement sur `localhost:9000`.

## 1. Démarrer SonarQube

Télécharger le ZIP Community Build depuis [SonarSource](https://www.sonarsource.com/products/sonarqube/downloads/), l’extraire dans un dossier local, puis démarrer le serveur sous Windows.

```powershell
Set-Location C:\sonarqube\bin\windows-x86-64
.\StartSonar.bat
```

Attendre que les journaux indiquent que la plateforme est prête, puis ouvrir `http://localhost:9000`. La première connexion utilise `admin` / `admin` et l’interface demande de définir un nouveau mot de passe. Le mot de passe reste dans l’interface locale et n’est pas enregistré dans ce dépôt.

## 2. Créer le projet SonarQube et un jeton

Dans l’interface locale, créer un projet avec la clé `tp28-sonarqube-local`. Générer un jeton personnel pour l’analyse Maven et le garder privé.

Dans une nouvelle session PowerShell, fournir le jeton à l’environnement courant. Ne pas le coller dans un fichier suivi par Git.

```powershell
$env:SONAR_TOKEN = Read-Host 'Jeton SonarQube'
```

## 3. Compiler, tester et analyser

Depuis ce dossier de projet, exécuter le script. Il lance `clean verify`, génère le rapport JaCoCo et appelle le scanner Maven Sonar.

```powershell
.\run-analysis.ps1
```

Le résultat apparaît sur `http://localhost:9000/dashboard?id=tp28-sonarqube-local`.

## 4. Lire les résultats

Sur la page **Overview**, relever l’état du Quality Gate, la couverture, les bugs, les vulnérabilités, les Security Hotspots et les code smells. Dans **Issues**, ouvrir les issues disponibles et noter leur type, leur sévérité, le fichier, la ligne et l’explication de la règle. Le projet d’exemple est volontairement petit. Une catégorie sans issue doit être indiquée comme telle, sans inventer de résultat.

Le Quality Gate dépend du profil de qualité et du serveur. Une analyse locale sur une base H2 ne constitue pas un rapport de conformité pour un déploiement de production.

## Captures d’exécution

### Compilation, tests et rapport JaCoCo

![Commande Maven clean verify réussie](screenshots/01-maven-tests.png)

### Démarrage du serveur SonarQube local

![Journaux du démarrage de SonarQube Community Build](screenshots/02-sonarqube-server-start.png)

### Vérification de disponibilité

![API système SonarQube UP](screenshots/03-sonarqube-health.png)

Le scanner et la page du Quality Gate seront documentés après l’initialisation du compte local et l’exécution de l’analyse.
