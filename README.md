# Plateforme de test A/B sur Azure

Projet scolaire DevOps : deux versions d'une même page (Spring Boot et Django), départagées par un reverse proxy Nginx, conteneurisées et déployées sur Azure.
(Originalement fait sur GitLab ESI)

## Architecture

```mermaid
flowchart LR
    U[Visiteur] -->|/test| N[Nginx]
    N -->|version A| S[Spring Boot :8080]
    N -->|version B| D[Django :8000]
```

Au premier passage, la version est tirée au sort (50/50). Un cookie `ab_variant` la conserve ensuite.

## Technologies

Java 21,
Spring Boot, Python 3.13,
Django, Gunicorn, Nginx,
Docker, Docker Compose,
GitLab CI/CD, Terraform,
Azure (App Service, Container Registry).

## Lancer en local

```bash
docker compose -f dockercompose.yml up --build
```

Ouvrir ensuite http://localhost/test. Pour voir l'autre version, supprimer le cookie ou utiliser une fenêtre privée.

## Tests

```bash
cd djangoapp && pip install -r requirements.txt && python manage.py test
cd spring-bootapp && mvn test
```

## Déploiement

Le pipeline `.gitlab-ci.yml` (conçu pour GitLab, il ne s'exécute pas sur GitHub) compile, teste, publie les images dans Azure Container Registry puis applique Terraform. La publication et le déploiement ne se font que sur la branche principale.

Lors du déroulement du projet, les applications étaient deployées sur Microsoft Azure via Terraform et des variables dans `terraform/variables.tf` ansi que les variables `ACR_NAME` et `ARM_`. Dans ce repository les variables sont changé pour ne pas deployer sur Microsoft Azure. Dans ce cas ci tout ce fait en local. Avant de déployer, remplacer `tfstatechangeme` (`terraform/providers.tf`) et `abtestingacrchangeme` (`terraform/variables.tf`) par des noms uniques, et définir les variables CI `ACR_NAME` et `ARM_*`.

## Limites et pistes d'amélioration

- Les compteurs de vues sont en mémoire et repartent à zéro au redémarrage.
- Aucune collecte centralisée des résultats du test A/B.
