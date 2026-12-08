#import "../utils.typ"

= Introduction

L'objectif de ce TP est de vous permettre d'expérimenter dans le Cloud les principaux composants que vous allez
être amené à utiliser dans votre vie professionnelle. Ces outils ne sont bien souvent rien de plus que les outils
que vous connaissez déjà (Docker, Kubernetes, Bases de données, serveurs web, ...), mais portés à une échelle nettement
plus grande et un "packaging" plus adapté pour les développeurs et leurs usages.

Vous allez donc pratiquer du Docker/Dockerfile et du Terraform pour déployer dans le Cloud un MCP (Model Context Protocol), permettant à un LLM de réaliser des tâches de manière autonome.

Ce TP est *noté*. Le rendu doit être une *archive zip* contenant :
- Un document de réponse à la question d'architecture Cloud
- Un document de réponses à toutes les questions posées dans le TP (blocs de couleur orange)
- Le code source de votre Terraform

Ce TP est en deux parties :
- Une première, sur *10 points*, réflexion sur la création d'une architecture logicielle dans le Cloud
- Une seconde, sur *10 points*, travail manuel de déploiement d'une architecture via Terraform

Deux templates de réponses vous sont fournis (`CONCEPTION.md` pour la partie 1, `TP_ANSWERS.md` pour la partie 2), à remplir. N'oubliez pas de préciser votre nom, prénom et nom d'utilisateur dans le fichier (nom d'utilisateur = première lettre prénom + nom, par exemple `pbreton` pour `Paul Breton`, uniquement des lettres minuscules). Vous avez parfaitement le droit d'ajouter des images ou des captures d'écran dans votre document de réponses pour illustrer vos réponses.

Le nom de l'archive doit être au format `tp_cloud_2026_<nom_utilisateur>.zip`.

Attention à ne pas inclure de fichiers inutiles dans votre archive (logs, binaires, répertoires temporaires, etc.). Notamment le répertoire temporaire Terraform et les éventuels résultats temporaires de compilation Rust. Vous pouvez utiliser la commande suivante depuis votre terminal pour créer l'archive :

```bash
zip -r tp_cloud_2026_<nom_utilisateur>.zip [répertoire]/ -x "*/.terraform/*" "*/target/*"
```
#pagebreak()