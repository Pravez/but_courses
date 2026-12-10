#import "../utils.typ"

= Conception d'une architecture Cloud

#utils.encart(title: "Usage des LLMs", type: "warning")[Vous allez être amenés à utiliser un LLM dans cette partie. Il vous est formellement interdit de l'utiliser en dehors des moments où l'énoncé vous indique de le faire.]


L'objectif de cette partie n'est pas de vous faire manipuler, mais d'imaginer une architecture Cloud. Pour vous mettre un peu en situation : vous êtes Lead Developper dans une entreprise de renommée internationale. Un client très intéressant vient de publier un appel d'offre. Vous apprécieriez beaucoup travailler avec ce client (entre autres parce qu'il vous promet de prendre une équipe de 20 développeurs à temps plein, il faut bien vivre). À l'aide d'explications techniques, d'estimations de coûts, et de schémas d'architecture, vous allez concevoir une réponse à son appel d'offre, dans l'espoir de le remporter. À la clé : 10 points ? (_best I can do_  ¯\\\_(ツ)\_/¯).

== Énoncé de l'appel d'offre

=== Contexte

Cownergy est une entreprise Française d'élevage de bovins. Elle couvre 40% des cheptels de France et réunit toute une galaxie d'entreprises agricoles indépendantes. Son système d'information est vieillissant, et la concurrence s'arme de plus en plus de nouvelles technologies.

Il y a 3 ans, elle a notamment fait développer une application mobile permettant aux éleveurs de gérer leur cheptel, suivre les bovins, leurs maladies, leur périodes de reproduction, ... . Cette application ne se base que sur une donnée manuellement renseignée par les éleveurs. L'application a suscité initialement beaucoup d'enthousiasme, mais n'a pas réussi à percer. Entrer des données, passer du temps à tout gérer manuellement est coûteux pour les utilisateurs, et peu adoptent la discipline de tout inventorier.

#figure(
  image("../images/cownergy.png", width: 40%),
  caption: [Illustration de l'application mobile de Cownergy]
)


Cownergy souhaite donc continuer sa modernisation grâce à l'IA et notamment l'IA Générative. Pour ce faire, elle a développé avec des acteurs indépendants des micropuces positionnées sur les colliers des bovins. Ces micropuces captent en continu des métriques sur les bovins (nombre de pas, temps passé assis ou couché, fréquence cardiaque moyenne par minute, chaleur corporelle moyenne par minute), dans l'objectif de collecter automatiquement un maximum de données. D'ailleurs, l'entreprise a développé un modèle de Machine Learning prédisant les périodes de chaleurs grâce à ces données.

Cownergy a déjà mis en place l'infrastructure de collecte de la donnée des micropuces. La donnée est stockée en brut dans d'énormes fichiers CSV, actualisés chaque jour. Pour la récupérer, il suffit d'appeler le endpoint spécifique :  `https://data.cownergy.fr/raw?start_time=[datetime]&end_time=[datetime]` (Par exemple, `GET https://data.cownergy.fr/raw?start_time=2026-12-01T00:00:00&end_time=2026-12-03T00:00:00` vous donne tous les enregistrements entre le 1er et le 3 décembre 2026 à minuit). Pour l'instant, seuls 3 cheptels sont concernés, totalisant 1500 têtes (500 par cheptel). La granularité des captations est à la minute : chaque jour, 2 160 000 enregistrements de métriques sont ajoutés.

Cownergy compte réutiliser l'application existante, pour l'étendre. Elle a déjà une équipe de développeurs en interne, prêts et à votre disposition pour vous aider à l'améliorer.

#figure(
  image("../images/cownergy_2.png", width: 80%),
  caption: [Détails d'une vache laitière]
)

=== Expression du besoin

L'idée est "simple" : valoriser la donnée. Cownergy a besoin que vous conceviez une architecture, sur Scaleway (spécifiquement, étrange non ?), lui permettant de construire son avenir. Elle souhaite notamment que vous mettiez à disposition plusieurs endpoints permettant aux agriculteurs de récupérer la donnée :
- De leur cheptel et de leurs vaches, unitairement et de manière agrégée (métriques de base)
- Des périodes de chaleurs prédites par l'algorithme de Machine Learning, dont Cownergy vous fait part. Celui-ci prend en entrée une suite de mesures de chaleurs sur une journée, et renvoie vrai ou faux.

En plus de cela, comme Cownergy veut vraiment être à la pointe de la technologie, elle souhaiterait mettre à disposition de ses utilisateurs un LLM branché sur la donnée des cheptels. Rien de très extraordinaire ; juste une IA qui répondrait rapidement aux questionnements matinaux des éleveurs : "combien ai-je de vaches en chaleurs aujourd'hui ?", "mes bêtes sont-elles statiques récemment ?", ... . L'application mobile dispose déjà d'une interface chatbot, il suffit que vous lui fournissiez le endpoint à requêter pour questionner le LLM.

=== Critères de choix

Cownergy demande avant tout une solution qui marche. Elle vous laisse une totale liberté sur son implémentation, mais souhaite simplement obtenir des réponses rapides et raviver l'intérêt de ses utilisateurs. Évidemment, elle sera sensible aux estimations de coûts d'infrastructure, qui influenceront directement ses décisions.

== Guide

Afin de répondre à l'appel d'offre, vous êtes invités à suivre le cheminement suivant, reproduit dans le document Markdown de réponse (`CONCEPION.md`).

=== Exploration

En premier lieu, identifiez les principales briques fonctionnelles de votre architecture et leurs intérêts (les besoins auxquels elles répondent). Pour élargir vos idées et votre connaissance, explorez Scaleway et ses services. Tout y est disponible pour répondre au besoin de Cownergy. N'hésitez pas à demander à votre superviseur de TP des indications ou des informations sur les usages de chaque service (ou de l'aide pour démarrer, tout simplement !).

Une fois l'identification faite, faites une simple liste à points contenant les briques fonctionnelles et le (ou les) service(s) Scaleway que vous comptez utiliser. Vous pouvez parfaitement, si vous le souhaitez, argumenter sur tel ou tel choix.

=== Schématisation

Afin de mieux illustrer à Cownergy votre architecture, vous décidez de schématiser les principaux composants dans un diagramme dédié. Il n'est pas nécessaire de respecter l'UML à tout prix (c'est un peu dépassé entre nous). Dans votre document de réponses, fournissez le code d'un diagramme Mermaid.js correspondant à votre infrastructure (type `flowchart`). Faites-y notamment paraître les flux, les briques, les acteurs.

#utils.encart(title: "mermaid.js", type: "info")[Vous pouvez utiliser le site https://mermaid.live/ pour générer votre diagramme. Les prévisualiseurs Markdown gèrent le langage nativement.]

N'hésitez pas à fournir des explications plus précises sur vos choix, vos partis-pris, vos suppositions.

=== Amélioration

Vous êtes des étudiants à la pointe de la technologie vous aussi. Vous vous savez performants, mais vous savez également qu'un LLM vous serait d'une grande aide. En cinq parties distinctes :

1. Choisissez un modèle LLM qui vous semble intéressant pour cette tâche (modèle +  niveau de raisonnement). Justifiez votre choix (définissez les points-clés structurels de votre requête, consultez les benchmarks : Mistral Small n'est peut être pas le plus adapté, autant que Fable 5.2).
#utils.encart(title: "usage d'un LLM", type: "info")[En plus d'abonnements personnels (vous êtes étudiants, profitez-en), vous pouvez utiliser les modèles fournis par Scaleway dans son offre #link("https://console.scaleway.com/generative-api/models", "Generative APIs"). Le bouton "Try" en bout de chaque modèle vous offre une interface de discussion.]

2. Composez votre prompt : que souhaitez-vous demander au LLM ? Soyez précis, "que penses-tu de cette architecture" est trop générique. Plus un LLM dispose de contexte (sur le besoin, l'architecture que vous avez imaginée), plus votre demande est bien formulée, meilleure sera la réponse. Indiquez-lui notamment vos doutes ou zones d'ombres, problématiques incertaines, tout autant que les aspects de votre architecture qui vous importent. Précisez ce que vous attendez de lui.

3. Lancez votre demande, et démarrez votre discussion. Il peut y avoir plusieurs échanges si la première réponse du LLM n'est pas suffisamment claire. Une fois fait, copiez-collez l'intégralité de votre discussion dans votre document de réponse.

4. Analysez et critiquez la (ou les) réponse(s) du modèle : qu'en retenez-vous ? Vous avez parfaitement le droit d'être en désaccord ou de faire valoir une position forte sur un choix technologique.

5. Indiquez finalement ce que vous désirez ajuster dans votre architecture finale, après revue par le LLM.

=== Estimation de coûts

Votre architecture est maintenant posée, c'est le moment de calculer son coût mensuel !
Pour chaque brique principale, utilisez l'interface Scaleway (et la #link("https://www.scaleway.com/en/pricing/", "documentation officielle")) pour déterminer la dépense associée. Évidemment, vous pouvez réajuster votre architecture en fonction des coûts si ceux-ci vous paraissent trop élevés ou insuffisants (ça arrive, c'est rare mais ça arrive). Si vous le faites, précisez dans le paragraphe d'estimation des coûts vos réajustements (ou refaites tout l'exercice, pour plus de fun).

Il ne vous est pas recommandé, mais vous pouvez si besoin vous aider d'un LLM pour la logique de ces calculs. *Attention cependant*, les LLMs sont très mauvais pour réutiliser des nombres précis venant d'une source extérieure : vérifiez bien tous les calculs.

Pour rappel :
- il y a 744 heures dans un mois.
- il y a 1440 minutes dans une journée.

#pagebreak()