-- FIED PRO SENEGAL — données de départ : 10 cours et 10 évaluations.
-- Les supports PDF/vidéo additionnels sont ajoutés depuis l'espace administrateur.
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('ethique-enqueteur','Rôle, posture et éthique de l''enquêteur','Comprendre les responsabilités de l''enquêteur, adopter une posture professionnelle et obtenir un consentement libre et éclairé.',150,'Fondamental','["Décrire les responsabilités avant, pendant et après l''entretien.","Présenter l''enquête sans influencer le répondant.","Obtenir un consentement libre et respecter le droit de refus.","Appliquer les règles de confidentialité et de neutralité."]'::jsonb,'[{"title":"Le métier et les responsabilités","content":"L''enquêteur est le représentant de l''opération de collecte auprès du ménage. Il doit respecter les consignes, maîtriser son questionnaire, protéger le matériel et signaler immédiatement toute difficulté au superviseur. Il ne doit ni inventer une réponse ni compléter une information à la place du répondant.","practice":"Présentez en deux minutes votre rôle à un ménage, sans promettre d''avantage ni minimiser la durée de l''entretien.","checklist":["Connaître l''objectif général de l''enquête.","Vérifier son ordre de mission et son identification.","Connaître le canal de remontée des incidents."]},{"title":"Consentement et participation volontaire","content":"Avant toute question, expliquer l''objet de l''étude, le type d''informations demandé, la durée approximative et l''usage prévu des réponses. Le répondant doit pouvoir poser des questions, refuser de participer ou interrompre l''entretien sans pression. Un accord ne doit jamais être présumé.","practice":"Jouez une scène où un répondant hésite : reformulez l''information, répondez clairement et acceptez sa décision.","checklist":["Expliquer avant de commencer.","Vérifier que le répondant a compris.","Consigner le consentement selon le protocole."]},{"title":"Neutralité, respect et confidentialité","content":"Lire les questions sans jugement, éviter les réactions qui valorisent ou dévalorisent une réponse et ne pas suggérer de choix. Les informations recueillies ne doivent pas être discutées dans les lieux publics, partagées avec des personnes non autorisées ou utilisées à des fins personnelles.","practice":"Repérez les formulations orientées dans trois questions et reformulez votre attitude, sans modifier le libellé du questionnaire.","checklist":["Respecter toutes les personnes interrogées.","Ne pas commenter les réponses.","Ne jamais divulguer les données collectées."]}]'::jsonb,1,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('echantillonnage-menages','Échantillonnage et sélection des ménages','Maîtriser les notions de population, unité statistique, tirage, itinéraire et règles de remplacement.',180,'Fondamental','["Distinguer population cible, unité et base de sondage.","Appliquer une procédure de sélection sans choix personnel.","Reconnaître les erreurs de couverture et de substitution.","Documenter les non-réponses et les cas particuliers."]'::jsonb,'[{"title":"Notions essentielles de sondage","content":"La population cible regroupe les unités auxquelles l''étude veut se référer. La base de sondage est le support permettant de sélectionner les unités. L''échantillon est constitué selon une méthode définie ; il ne doit pas être modifié au gré des préférences de l''enquêteur.","practice":"À partir d''un exemple de quartier, identifiez la population cible, l''unité d''observation et la liste de sélection.","checklist":["Repérer l''unité statistique.","Comprendre le plan de sondage fourni.","Ne pas ajouter d''unité de son propre chef."]},{"title":"Repérage et sélection sur le terrain","content":"Utiliser les identifiants, cartes, listes et consignes de localisation. Vérifier que le lieu visité correspond à l''unité sélectionnée. En cas de doute, demander confirmation au superviseur au lieu de sélectionner un voisin ou un ménage plus disponible.","practice":"Simulez le repérage d''un ménage à partir d''un identifiant et d''une description de localisation.","checklist":["Vérifier l''identifiant du ménage.","Suivre la méthode de sélection communiquée.","Documenter toute difficulté de localisation."]},{"title":"Non-réponse et règles de remplacement","content":"Une absence, un refus ou un logement introuvable doit être enregistré selon les modalités de l''enquête. Le remplacement n''est autorisé que si le protocole le prévoit explicitement et selon la procédure officielle. Une substitution spontanée peut introduire un biais.","practice":"Classez cinq situations de terrain en absence, refus, logement non éligible ou problème de repérage.","checklist":["Utiliser le bon code de résultat.","Effectuer les revisites prévues.","Ne jamais remplacer sans autorisation."]}]'::jsonb,2,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('questionnaire-filtres','Maîtrise du questionnaire et des filtres','Lire fidèlement les questions, comprendre les modalités, suivre les sauts et éviter les incohérences de cheminement.',180,'Fondamental','["Identifier question, variable, modalité et unité de mesure.","Respecter les filtres et sauts automatiques.","Gérer les réponses multiples et les valeurs manquantes.","Repérer les incohérences de saisie."]'::jsonb,'[{"title":"Structure d''un questionnaire","content":"Un questionnaire comprend des sections, des questions, des modalités et parfois des instructions destinées à l''enquêteur. Chaque variable doit être renseignée selon son libellé, son univers et son unité. Il faut connaître les consignes de lecture et les cas où une question ne s''applique pas.","practice":"Sur un extrait de questionnaire, identifiez le libellé, le type de réponse, l''unité et l''univers de chaque question.","checklist":["Lire le libellé complet.","Repérer l''unité et la période de référence.","Distinguer réponse et instruction enquêteur."]},{"title":"Filtres, sauts et non-applicabilité","content":"Les filtres déterminent les questions à poser selon les réponses précédentes. Un saut doit être suivi exactement. Une question non applicable ne doit pas être remplie artificiellement par zéro ou par une réponse supposée.","practice":"Dessinez le cheminement de trois questions conditionnelles à partir de réponses différentes.","checklist":["Vérifier la condition avant de poursuivre.","Ne pas contourner un saut.","Distinguer zéro, vide et non applicable."]},{"title":"Unités et cohérence des réponses","content":"Les montants, quantités, durées et superficies doivent respecter l''unité demandée. Lorsqu''une unité locale est utilisée, appliquer la procédure de conversion prévue et conserver la traçabilité. Si une réponse semble incohérente, poser une relance neutre.","practice":"Convertissez une réponse exprimée dans une unité locale en suivant une table de conversion fictive fournie.","checklist":["Confirmer l''unité avec le répondant.","Éviter les conversions improvisées.","Vérifier les ordres de grandeur."]}]'::jsonb,3,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('conduite-entretien','Techniques d''entretien et communication','Créer un climat de confiance, poser les questions avec neutralité et utiliser les relances sans influencer les réponses.',150,'Intermédiaire','["Ouvrir et clôturer un entretien de manière professionnelle.","Pratiquer l''écoute active et les relances neutres.","Gérer les interruptions et les situations délicates.","Maintenir le rythme sans précipiter le répondant."]'::jsonb,'[{"title":"Ouverture et mise en confiance","content":"Choisir un moment approprié, se présenter, vérifier la disponibilité du répondant et expliquer le déroulement. Une attitude calme, une tenue adaptée et un langage accessible facilitent l''échange sans créer de promesse ou de familiarité excessive.","practice":"Réalisez une introduction courte et respectueuse devant un collègue jouant le rôle du répondant.","checklist":["Saluer et se présenter.","Vérifier la disponibilité.","Présenter les règles de participation."]},{"title":"Écoute et relances neutres","content":"Laisser le répondant terminer, éviter de suggérer une réponse et reprendre les termes utilisés pour clarifier. Une relance neutre peut inviter à préciser une période, une quantité ou un exemple sans orienter vers une modalité.","practice":"Transformez des relances orientées en relances neutres et ouvertes.","checklist":["Ne pas interrompre inutilement.","Ne pas approuver une modalité plutôt qu''une autre.","Demander une précision factuelle."]},{"title":"Difficultés et clôture","content":"En cas de fatigue, tension ou indisponibilité, garder une attitude posée et suivre le protocole de pause ou de revisite. À la fin, vérifier les points essentiels, remercier le répondant et expliquer la suite sans divulguer d''informations non autorisées.","practice":"Simulez la clôture d''un entretien interrompu et proposez une reprise selon les consignes.","checklist":["Respecter le rythme du répondant.","Ne pas forcer une réponse.","Remercier et clôturer correctement."]}]'::jsonb,4,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('collecte-numerique','Collecte numérique avec KoboToolbox et ODK','Utiliser une application mobile de collecte, gérer les formulaires, sauvegarder les interviews et synchroniser les données.',210,'Intermédiaire','["Préparer un appareil et un formulaire numérique.","Renseigner correctement les champs et listes.","Utiliser les contrôles, contraintes et sauts.","Enregistrer, sauvegarder et synchroniser les formulaires."]'::jsonb,'[{"title":"Préparation de l''appareil et du formulaire","content":"Vérifier la batterie, l''espace de stockage, la date, l''heure et la version du formulaire. Télécharger le formulaire officiel depuis le canal prévu. Ne pas modifier la structure, le libellé ou les paramètres sans instruction.","practice":"Réalisez une vérification avant mission avec une tablette de démonstration.","checklist":["Charger et protéger l''appareil.","Télécharger le bon formulaire.","Vérifier la version et les paramètres."]},{"title":"Saisie et contrôles intégrés","content":"Les champs obligatoires, contraintes numériques, listes et questions conditionnelles guident la saisie. Un message de validation doit être compris et traité à partir de la réponse réelle. L''enquêteur ne doit pas contourner un contrôle pour terminer rapidement.","practice":"Complétez un formulaire test et corrigez les erreurs signalées par l''application.","checklist":["Lire les messages de validation.","Respecter les filtres.","Vérifier les valeurs avant l''enregistrement."]},{"title":"Enregistrement et synchronisation","content":"Enregistrer le formulaire selon le mode de fonctionnement, vérifier sa présence dans les brouillons ou formulaires finalisés, puis synchroniser lorsque la connexion est disponible. Ne pas supprimer un formulaire ni partager l''appareil sans suivre les consignes de sécurité.","practice":"Faites une collecte simulée hors ligne, puis synchronisez-la sur un réseau autorisé.","checklist":["Vérifier l''enregistrement local.","Synchroniser sur le serveur autorisé.","Contrôler que l''envoi est confirmé."]}]'::jsonb,5,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('preparation-mission','Préparation et organisation d''une mission de terrain','Planifier les déplacements, préparer les documents, organiser les contacts et anticiper les contraintes locales.',120,'Fondamental','["Préparer le matériel et les documents avant le départ.","Lire le plan de travail et les objectifs journaliers.","Organiser les déplacements et les rendez-vous.","Anticiper les risques et prévenir le superviseur."]'::jsonb,'[{"title":"Lecture du plan de travail","content":"Le plan journalier précise les unités à visiter, les objectifs, l''équipe, la zone et les horaires. Il doit être compris avant le départ. Les modifications sont transmises et validées selon la chaîne de supervision.","practice":"À partir d''un planning fictif, organisez l''ordre des visites et signalez les contraintes.","checklist":["Vérifier la liste des unités.","Confirmer les lieux de rendez-vous.","Connaître les objectifs de la journée."]},{"title":"Matériel et logistique","content":"Préparer tablette, chargeur, batterie externe, identification, documents, moyens de communication et équipement adapté à la zone. Les documents et appareils doivent être protégés et transportés de manière sûre.","practice":"Construisez une liste de contrôle de départ pour une journée de collecte.","checklist":["Vérifier le matériel numérique.","Préparer les documents autorisés.","Prévoir les besoins de déplacement."]},{"title":"Gestion des aléas","content":"Pluie, accès difficile, indisponibilité, réseau faible ou situation de sécurité peuvent modifier le déroulement. L''enquêteur informe rapidement le superviseur, applique les consignes et ne prend pas de risque pour atteindre un objectif.","practice":"Décrivez la conduite à tenir face à une route impraticable et à un répondant absent.","checklist":["Prioriser la sécurité.","Informer l''équipe rapidement.","Tracer les changements de planning."]}]'::jsonb,6,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('controle-qualite','Contrôle qualité et cohérence des données','Détecter les erreurs, vérifier les unités et les valeurs, traiter les alertes et assurer une collecte complète.',180,'Intermédiaire','["Distinguer erreur, valeur atypique et non-réponse.","Contrôler les champs obligatoires et les plages plausibles.","Vérifier les relations entre variables.","Corriger uniquement après confirmation auprès de la source."]'::jsonb,'[{"title":"Complétude et validité","content":"Une interview complète comporte les sections attendues et les champs requis. La validité concerne le respect du type, de l''unité et des modalités. Un champ vide n''est pas toujours une erreur : il peut être non applicable selon le cheminement.","practice":"Examinez un formulaire fictif et classez les anomalies en manquants, formats incorrects et filtres non respectés.","checklist":["Vérifier les sections obligatoires.","Contrôler les formats et unités.","Respecter les non-applicabilités."]},{"title":"Cohérence et valeurs atypiques","content":"La cohérence s''apprécie entre plusieurs réponses, les périodes de référence et les unités. Une valeur élevée ou faible peut être vraie. Il faut vérifier avec une relance neutre et ne jamais corriger automatiquement sur la seule base d''une intuition.","practice":"Repérez les incohérences dans un tableau d''exemple et formulez les questions de clarification.","checklist":["Comparer les variables liées.","Vérifier la période de référence.","Confirmer avant toute correction."]},{"title":"Relecture avant transmission","content":"Avant de finaliser, relire les réponses sensibles, les montants, les effectifs et les dates. Vérifier que les observations sont compréhensibles et que l''interview n''est pas restée au statut brouillon par erreur.","practice":"Appliquez une grille de contrôle à un questionnaire terminé.","checklist":["Relire les points sensibles.","Vérifier le statut du formulaire.","Signaler les anomalies non résolues."]}]'::jsonb,7,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('supervision-equipe','Supervision, coordination et remontée d''information','Comprendre le rôle du superviseur, rendre compte de l''activité et accompagner les équipes sans altérer les réponses.',150,'Intermédiaire','["Distinguer les responsabilités de l''agent et du superviseur.","Produire un compte rendu quotidien factuel.","Signaler les incidents et difficultés en temps utile.","Recevoir et appliquer les observations de contrôle."]'::jsonb,'[{"title":"Organisation de l''équipe","content":"La supervision coordonne les itinéraires, répartit les tâches, suit la progression et facilite la résolution des problèmes. L''enquêteur respecte les consignes, signale les blocages et sollicite un arbitrage lorsque le protocole ne couvre pas une situation.","practice":"Construisez un bref point de situation à partir d''un planning d''équipe fictif.","checklist":["Connaître le responsable direct.","Respecter le circuit de communication.","Signaler une difficulté sans attendre."]},{"title":"Compte rendu et indicateurs","content":"Un compte rendu utile indique les unités visitées, interviews réalisées, refus, absences, problèmes techniques et actions prévues. Les chiffres doivent correspondre aux formulaires enregistrés et être transmis dans le format demandé.","practice":"Rédigez un rapport journalier synthétique à partir d''un tableau d''activité.","checklist":["Rapporter des faits vérifiables.","Distinguer réalisé et prévu.","Respecter les délais de transmission."]},{"title":"Contrôle et accompagnement","content":"Les retours du superviseur servent à corriger les pratiques et à améliorer la qualité. Les corrections de données doivent être documentées et fondées sur une vérification avec la source ou sur les règles de traitement autorisées.","practice":"Répondez à une observation de contrôle en indiquant l''action corrective et sa justification.","checklist":["Accueillir les observations.","Documenter les corrections.","Ne pas modifier une réponse sans preuve."]}]'::jsonb,8,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('confidentialite-securite','Confidentialité, données personnelles et sécurité','Protéger les personnes, les informations collectées, les appareils et les documents tout au long de l''opération.',150,'Fondamental','["Limiter l''accès aux données au besoin professionnel.","Protéger les fichiers et équipements.","Éviter les divulgations et les usages secondaires.","Réagir correctement en cas de perte ou d''incident."]'::jsonb,'[{"title":"Minimisation et confidentialité","content":"Collecter uniquement les informations prévues et nécessaires. Ne pas demander de détails supplémentaires par curiosité. Les noms, téléphones, adresses et autres informations identifiantes doivent être traités selon les consignes de l''opération.","practice":"Analysez plusieurs situations et identifiez les informations qui ne doivent pas être partagées.","checklist":["Respecter le questionnaire autorisé.","Limiter la diffusion des informations.","Ne pas conserver de copie personnelle."]},{"title":"Sécurité des appareils et documents","content":"Utiliser un code de verrouillage, garder l''appareil sous surveillance et éviter les réseaux ou équipements non autorisés. Les listes et supports papier doivent être rangés et remis selon les procédures de l''équipe.","practice":"Préparez une procédure personnelle de protection de tablette pendant les déplacements.","checklist":["Verrouiller l''appareil.","Éviter le partage de comptes.","Protéger les documents de mission."]},{"title":"Incident et réaction","content":"En cas de perte, vol, envoi erroné ou accès non autorisé, prévenir immédiatement le responsable désigné. Ne pas dissimuler l''incident et ne pas tenter de supprimer les traces. Suivre les consignes de sécurisation et de signalement.","practice":"Simulez un signalement bref après la perte d''une tablette contenant des formulaires.","checklist":["Alerter rapidement.","Décrire les faits sans spéculation.","Suivre les mesures de sécurisation."]}]'::jsonb,9,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_courses(slug,title,summary,duration_minutes,level,objectives,lessons,position,is_published)
values('cloture-mission','Synchronisation, clôture et rapport de fin de mission','Finaliser les interviews, synchroniser les données, vérifier les transmissions et restituer le matériel.',120,'Intermédiaire','["Finaliser les formulaires et synchroniser les données.","Vérifier les envois et les statuts de transmission.","Produire un bilan de fin de journée ou de mission.","Restituer le matériel et signaler les incidents."]'::jsonb,'[{"title":"Finalisation des interviews","content":"Vérifier qu''aucun formulaire n''est resté en brouillon par inadvertance, que les statuts sont cohérents et que les commentaires nécessaires sont renseignés selon le protocole.","practice":"Contrôlez la liste de formulaires d''une journée et identifiez ce qui doit être finalisé.","checklist":["Contrôler les formulaires finalisés.","Repérer les brouillons résiduels.","Ne pas inventer les champs manquants."]},{"title":"Synchronisation et traçabilité","content":"La synchronisation doit être confirmée par le statut de l''application ou du serveur. En cas d''échec, noter le message et suivre la procédure de reprise. Ne pas multiplier les exports vers des supports personnels.","practice":"Rédigez un message de signalement après un échec de synchronisation.","checklist":["Confirmer la réception serveur.","Tracer les erreurs de synchronisation.","Utiliser les canaux de transfert autorisés."]},{"title":"Bilan, restitution et amélioration","content":"Le bilan résume les activités réalisées, les écarts au plan, les incidents et les suites à donner. Le matériel est restitué selon l''inventaire et les enseignements utiles sont partagés avec le superviseur.","practice":"Préparez un mini-bilan de fin de mission avec réalisations, difficultés et recommandations.","checklist":["Transmettre le bilan factuel.","Restituer les équipements.","Signaler les points à améliorer."]}]'::jsonb,10,true)
on conflict(slug) do update set title=excluded.title,summary=excluded.summary,duration_minutes=excluded.duration_minutes,
level=excluded.level,objectives=excluded.objectives,lessons=excluded.lessons,position=excluded.position,is_published=true;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-ethique-enqueteur','Évaluation 1 — Éthique et posture',70,true from public.fied_courses where slug='ethique-enqueteur'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-ethique-enqueteur-q1','Avant une interview, que doit faire l''enquêteur en premier ?','["Poser directement les questions","Présenter l''étude et demander le consentement","Demander les revenus du ménage","Promettre une aide"]'::jsonb,1 from public.fied_tests where slug='test-ethique-enqueteur'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Le répondant doit être informé et consentir avant le début de l''entretien.' from public.fied_test_questions where question_key='test-ethique-enqueteur-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-ethique-enqueteur-q2','Un répondant refuse de participer. Quelle conduite adopter ?','["Insister jusqu''à obtenir un accord","Menacer de signaler le refus","Respecter le refus et appliquer le protocole","Remplir le questionnaire soi-même"]'::jsonb,2 from public.fied_tests where slug='test-ethique-enqueteur'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'La participation est volontaire ; le refus est documenté selon le protocole.' from public.fied_test_questions where question_key='test-ethique-enqueteur-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-ethique-enqueteur-q3','La neutralité consiste principalement à :','["Suggérer la réponse la plus probable","Lire la question sans orienter le répondant","Réagir positivement à certaines réponses","Corriger les opinions du répondant"]'::jsonb,3 from public.fied_tests where slug='test-ethique-enqueteur'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'L''enquêteur ne doit pas influencer les réponses.' from public.fied_test_questions where question_key='test-ethique-enqueteur-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-ethique-enqueteur-q4','Peut-on partager une réponse nominative avec un voisin ?','["Oui, si le voisin est curieux","Oui, si la réponse paraît banale","Non, les informations restent confidentielles","Oui, après l''entretien"]'::jsonb,4 from public.fied_tests where slug='test-ethique-enqueteur'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Les informations recueillies ne sont communiquées qu''aux personnes autorisées.' from public.fied_test_questions where question_key='test-ethique-enqueteur-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-ethique-enqueteur-q5','Si une question met le répondant mal à l''aise, l''enquêteur doit :','["Se moquer pour détendre l''atmosphère","Expliquer calmement et respecter les consignes","Répondre à sa place","Sauter la question sans suivre le protocole"]'::jsonb,5 from public.fied_tests where slug='test-ethique-enqueteur'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Il faut adopter une posture respectueuse et suivre les instructions de l''enquête.' from public.fied_test_questions where question_key='test-ethique-enqueteur-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-echantillonnage','Évaluation 2 — Échantillonnage',70,true from public.fied_courses where slug='echantillonnage-menages'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-echantillonnage-q1','L''échantillon est :','["L''ensemble des habitants du pays","Le groupe d''unités sélectionnées selon le plan de sondage","La liste des ménages volontaires","Les personnes faciles à rencontrer"]'::jsonb,1 from public.fied_tests where slug='test-echantillonnage'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'L''échantillon est défini par la procédure de sélection.' from public.fied_test_questions where question_key='test-echantillonnage-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-echantillonnage-q2','Un ménage sélectionné est introuvable. Que faire ?','["Choisir le voisin","Remplacer par le ménage le plus proche","Suivre la procédure de repérage et informer le superviseur","Supprimer l''unité"]'::jsonb,2 from public.fied_tests where slug='test-echantillonnage'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Les difficultés de repérage doivent être documentées et traitées selon les consignes.' from public.fied_test_questions where question_key='test-echantillonnage-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-echantillonnage-q3','Une substitution spontanée peut :','["Améliorer automatiquement la qualité","Créer un biais de sélection","Supprimer les non-réponses","Être obligatoire"]'::jsonb,3 from public.fied_tests where slug='test-echantillonnage'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Choisir un autre ménage modifie le processus de sélection.' from public.fied_test_questions where question_key='test-echantillonnage-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-echantillonnage-q4','La base de sondage sert à :','["Calculer les salaires","Identifier les unités pouvant être sélectionnées","Enregistrer les réponses ouvertes","Remplacer le questionnaire"]'::jsonb,4 from public.fied_tests where slug='test-echantillonnage'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La base de sondage est le support de sélection des unités.' from public.fied_test_questions where question_key='test-echantillonnage-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-echantillonnage-q5','Un refus doit être :','["Codé selon les modalités prévues","Remplacé immédiatement","Transformé en interview complète","Ignoré dans le rapport"]'::jsonb,5 from public.fied_tests where slug='test-echantillonnage'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Le refus fait partie des résultats de terrain à tracer.' from public.fied_test_questions where question_key='test-echantillonnage-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-questionnaire','Évaluation 3 — Questionnaire et filtres',70,true from public.fied_courses where slug='questionnaire-filtres'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-questionnaire-q1','Un filtre sert à :','["Décorer le questionnaire","Déterminer quelles questions poser selon les réponses précédentes","Raccourcir toutes les interviews","Remplacer le consentement"]'::jsonb,1 from public.fied_tests where slug='test-questionnaire'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Les filtres définissent l''univers des questions à poser.' from public.fied_test_questions where question_key='test-questionnaire-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-questionnaire-q2','Une question non applicable doit être :','["Remplie avec zéro dans tous les cas","Remplie au hasard","Traitée selon le code ou le saut prévu","Supprimée du questionnaire"]'::jsonb,2 from public.fied_tests where slug='test-questionnaire'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Non applicable et zéro sont des informations différentes.' from public.fied_test_questions where question_key='test-questionnaire-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-questionnaire-q3','Avant de saisir un montant, il faut vérifier :','["La couleur du téléphone","L''unité et la période de référence","Le nom du superviseur","Le nombre d''agents"]'::jsonb,3 from public.fied_tests where slug='test-questionnaire'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'L''unité et la période déterminent le sens de la réponse.' from public.fied_test_questions where question_key='test-questionnaire-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-questionnaire-q4','Une réponse semble très élevée. L''enquêteur doit :','["La remplacer par une valeur moyenne","La supprimer","Faire une relance neutre pour confirmer","Choisir la valeur proposée par l''application"]'::jsonb,4 from public.fied_tests where slug='test-questionnaire'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Une valeur atypique peut être réelle ; elle doit être vérifiée.' from public.fied_test_questions where question_key='test-questionnaire-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-questionnaire-q5','Les libellés des questions doivent être :','["Reformulés librement","Lus conformément aux consignes du questionnaire","Résumés au hasard","Traduits sans validation"]'::jsonb,5 from public.fied_tests where slug='test-questionnaire'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La formulation doit rester fidèle au questionnaire validé.' from public.fied_test_questions where question_key='test-questionnaire-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-entretien','Évaluation 4 — Techniques d''entretien',70,true from public.fied_courses where slug='conduite-entretien'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-entretien-q1','L''écoute active consiste à :','["Interrompre rapidement","Écouter et clarifier sans orienter","Proposer les réponses","Répondre à la place du répondant"]'::jsonb,1 from public.fied_tests where slug='test-entretien'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'L''écoute active laisse au répondant le temps de s''exprimer.' from public.fied_test_questions where question_key='test-entretien-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-entretien-q2','Une relance neutre est :','["Vous avez donc dépensé 10 000, n''est-ce pas ?","Pourquoi n''avez-vous pas mieux géré ?","Pouvez-vous préciser la période concernée ?","Tout le monde répond pareil"]'::jsonb,2 from public.fied_tests where slug='test-entretien'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'La relance neutre demande une précision sans suggérer une réponse.' from public.fied_test_questions where question_key='test-entretien-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-entretien-q3','Face à un répondant indisponible, il convient de :','["Le contraindre à répondre","Appliquer la procédure de revisite","Remplir à sa place","Ignorer le cas"]'::jsonb,3 from public.fied_tests where slug='test-entretien'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'L''indisponibilité se gère avec les règles de revisite.' from public.fied_test_questions where question_key='test-entretien-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-entretien-q4','Pour créer un climat de confiance, l''enquêteur doit :','["Promettre un avantage","Se présenter clairement et respecter la personne","Cacher l''objet de l''enquête","Poser les questions sensibles d''abord"]'::jsonb,4 from public.fied_tests where slug='test-entretien'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La présentation claire et le respect facilitent l''entretien.' from public.fied_test_questions where question_key='test-entretien-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-entretien-q5','En fin d''entretien, il faut :','["Partir sans prévenir","Remercier et clôturer selon les consignes","Partager les réponses avec le quartier","Modifier les réponses non appréciées"]'::jsonb,5 from public.fied_tests where slug='test-entretien'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Une clôture respectueuse fait partie du protocole.' from public.fied_test_questions where question_key='test-entretien-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-collecte-numerique','Évaluation 5 — Collecte numérique',70,true from public.fied_courses where slug='collecte-numerique'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-collecte-numerique-q1','Avant de partir en collecte, il faut :','["Désinstaller le formulaire","Vérifier l''appareil et télécharger le formulaire validé","Partager son mot de passe","Désactiver tous les contrôles"]'::jsonb,1 from public.fied_tests where slug='test-collecte-numerique'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La préparation de l''appareil limite les incidents techniques.' from public.fied_test_questions where question_key='test-collecte-numerique-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-collecte-numerique-q2','Un message de contrainte indique :','["Une erreur à examiner selon la règle affichée","Que l''application est inutile","Qu''il faut inventer une réponse","Qu''il faut supprimer le questionnaire"]'::jsonb,2 from public.fied_tests where slug='test-collecte-numerique'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Les contraintes font partie du contrôle de saisie.' from public.fied_test_questions where question_key='test-collecte-numerique-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-collecte-numerique-q3','En zone sans connexion, il faut :','["Abandonner chaque interview","Saisir hors ligne si le protocole le permet et synchroniser ensuite","Envoyer les réponses sur un compte personnel","Modifier la date du téléphone"]'::jsonb,3 from public.fied_tests where slug='test-collecte-numerique'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La collecte hors ligne est possible si elle est prévue par l''application et le protocole.' from public.fied_test_questions where question_key='test-collecte-numerique-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-collecte-numerique-q4','Après la synchronisation, l''enquêteur doit :','["Vérifier que l''envoi est confirmé","Effacer immédiatement tous les fichiers","Modifier les réponses","Éteindre l''appareil sans contrôle"]'::jsonb,4 from public.fied_tests where slug='test-collecte-numerique'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'La confirmation permet de s''assurer que les formulaires ont été transmis.' from public.fied_test_questions where question_key='test-collecte-numerique-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-collecte-numerique-q5','Faut-il contourner un contrôle intégré pour aller plus vite ?','["Oui, toujours","Oui, si le répondant attend","Non, il faut comprendre et traiter l''alerte","Seulement sur les questions numériques"]'::jsonb,5 from public.fied_tests where slug='test-collecte-numerique'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Les contrôles protègent la qualité des données.' from public.fied_test_questions where question_key='test-collecte-numerique-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-preparation-mission','Évaluation 6 — Organisation de mission',70,true from public.fied_courses where slug='preparation-mission'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-preparation-mission-q1','Le plan de travail journalier précise notamment :','["Les unités à visiter et les objectifs","Les réponses à saisir","Les notes personnelles","Les résultats attendus des ménages"]'::jsonb,1 from public.fied_tests where slug='test-preparation-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Le plan organise les visites et les tâches.' from public.fied_test_questions where question_key='test-preparation-mission-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-preparation-mission-q2','Quel matériel vérifier avant le départ ?','["Uniquement son téléphone personnel","Tablette, chargeur, identification et documents autorisés","Seulement les stylos du superviseur","Aucun matériel si la zone est proche"]'::jsonb,2 from public.fied_tests where slug='test-preparation-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Le matériel doit être prêt et fonctionnel.' from public.fied_test_questions where question_key='test-preparation-mission-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-preparation-mission-q3','En cas de route impraticable, il faut :','["Prendre un risque pour respecter l''horaire","Informer le superviseur et suivre les consignes de sécurité","Changer seul l''échantillon","Ne prévenir personne"]'::jsonb,3 from public.fied_tests where slug='test-preparation-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La sécurité prime et les changements doivent être communiqués.' from public.fied_test_questions where question_key='test-preparation-mission-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-preparation-mission-q4','Une modification d''itinéraire doit être :','["Décidée seul et non signalée","Validée et documentée selon la chaîne de supervision","Cachée dans le rapport","Utilisée pour remplacer un ménage"]'::jsonb,4 from public.fied_tests where slug='test-preparation-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Les modifications du plan doivent être tracées.' from public.fied_test_questions where question_key='test-preparation-mission-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-preparation-mission-q5','La liste des ménages sert à :','["Choisir les personnes préférées","Guider le repérage des unités sélectionnées","Calculer les indemnités","Remplacer les formulaires"]'::jsonb,5 from public.fied_tests where slug='test-preparation-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La liste est un outil de repérage et de contrôle de la sélection.' from public.fied_test_questions where question_key='test-preparation-mission-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-controle-qualite','Évaluation 7 — Qualité des données',70,true from public.fied_courses where slug='controle-qualite'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-controle-qualite-q1','La complétude signifie :','["Que toutes les réponses sont identiques","Que les champs attendus sont renseignés selon les règles","Que les interviews sont courtes","Que les valeurs sont toujours élevées"]'::jsonb,1 from public.fied_tests where slug='test-controle-qualite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La complétude concerne les champs attendus, en tenant compte des non-applicabilités.' from public.fied_test_questions where question_key='test-controle-qualite-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-controle-qualite-q2','Une valeur atypique doit être :','["Automatiquement remplacée","Supprimée","Vérifiée auprès de la source avec une relance neutre","Acceptée sans aucun contrôle"]'::jsonb,2 from public.fied_tests where slug='test-controle-qualite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Une valeur atypique peut être correcte et doit être confirmée.' from public.fied_test_questions where question_key='test-controle-qualite-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-controle-qualite-q3','Une cohérence entre variables consiste à :','["Comparer des réponses liées selon les règles de l''enquête","Comparer les enquêteurs entre eux","Supprimer les valeurs faibles","Remplir les données manquantes"]'::jsonb,3 from public.fied_tests where slug='test-controle-qualite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Les contrôles de cohérence portent sur les relations entre variables.' from public.fied_test_questions where question_key='test-controle-qualite-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-controle-qualite-q4','Avant transmission, il faut :','["Relire les points sensibles et vérifier le statut du formulaire","Effacer les commentaires","Envoyer sans contrôler","Modifier les valeurs pour les rendre homogènes"]'::jsonb,4 from public.fied_tests where slug='test-controle-qualite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'La revue finale évite les oublis et les erreurs de transmission.' from public.fied_test_questions where question_key='test-controle-qualite-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-controle-qualite-q5','Une correction de réponse doit être fondée sur :','["Une intuition","La valeur du voisin","Une vérification documentée et autorisée","La moyenne de l''échantillon"]'::jsonb,5 from public.fied_tests where slug='test-controle-qualite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Toute correction doit avoir un fondement vérifiable.' from public.fied_test_questions where question_key='test-controle-qualite-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-supervision','Évaluation 8 — Supervision et coordination',70,true from public.fied_courses where slug='supervision-equipe'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-supervision-q1','Le rôle principal du superviseur est de :','["Remplacer les réponses des agents","Coordonner, suivre et accompagner l''équipe","Choisir les réponses à la place des ménages","Modifier l''échantillon librement"]'::jsonb,1 from public.fied_tests where slug='test-supervision'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La supervision organise le travail et soutient la qualité.' from public.fied_test_questions where question_key='test-supervision-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-supervision-q2','Un rapport quotidien doit contenir :','["Des faits vérifiables sur les activités et les difficultés","Des suppositions non vérifiées","Uniquement les réussites","Les informations personnelles des répondants"]'::jsonb,2 from public.fied_tests where slug='test-supervision'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Le compte rendu doit être factuel et utile au suivi.' from public.fied_test_questions where question_key='test-supervision-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-supervision-q3','Un problème technique doit être :','["Caché jusqu''à la fin de l''enquête","Signalé rapidement par le canal prévu","Résolu en supprimant les données","Partagé sur les réseaux sociaux"]'::jsonb,3 from public.fied_tests where slug='test-supervision'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Le signalement rapide permet de limiter les pertes.' from public.fied_test_questions where question_key='test-supervision-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-supervision-q4','Une observation de contrôle doit conduire à :','["Une correction documentée si elle est justifiée","Une modification automatique","Une dispute avec le superviseur","La suppression du formulaire"]'::jsonb,4 from public.fied_tests where slug='test-supervision'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Les observations servent à améliorer les pratiques et doivent être traitées.' from public.fied_test_questions where question_key='test-supervision-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-supervision-q5','Les indicateurs de réalisation doivent correspondre :','["Aux formulaires réellement réalisés et enregistrés","Aux objectifs théoriques","Aux estimations de l''agent","Au nombre de personnes rencontrées dans la rue"]'::jsonb,5 from public.fied_tests where slug='test-supervision'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Les chiffres du rapport doivent être cohérents avec les enregistrements.' from public.fied_test_questions where question_key='test-supervision-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-confidentialite','Évaluation 9 — Confidentialité et sécurité',70,true from public.fied_courses where slug='confidentialite-securite'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-confidentialite-q1','La minimisation des données consiste à :','["Collecter toute information personnelle disponible","Collecter uniquement les informations prévues et nécessaires","Demander les mots de passe du ménage","Garder une copie personnelle"]'::jsonb,1 from public.fied_tests where slug='test-confidentialite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Il faut limiter la collecte au besoin défini par l''enquête.' from public.fied_test_questions where question_key='test-confidentialite-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-confidentialite-q2','Un appareil de collecte doit être :','["Partagé sans restriction","Protégé par un verrouillage et gardé sous surveillance","Prêté à un voisin","Utilisé avec un compte commun public"]'::jsonb,2 from public.fied_tests where slug='test-confidentialite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La protection de l''appareil protège les données.' from public.fied_test_questions where question_key='test-confidentialite-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-confidentialite-q3','En cas de perte de tablette, il faut :','["Attendre la fin de la mission","Prévenir immédiatement le responsable désigné","Ne rien dire si elle est éteinte","Publier les informations en ligne"]'::jsonb,3 from public.fied_tests where slug='test-confidentialite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'Un incident de sécurité doit être signalé rapidement.' from public.fied_test_questions where question_key='test-confidentialite-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-confidentialite-q4','Peut-on utiliser les données d''enquête à des fins personnelles ?','["Oui, sans demander","Oui, si les données sont intéressantes","Non, elles ne sont utilisées que dans le cadre autorisé","Oui, après la mission"]'::jsonb,4 from public.fied_tests where slug='test-confidentialite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Les données sont protégées et ne peuvent être réutilisées à titre personnel.' from public.fied_test_questions where question_key='test-confidentialite-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-confidentialite-q5','Un fichier contenant des informations nominatives doit être :','["Envoyé sur une messagerie personnelle","Partagé dans un groupe informel","Conservé et transmis selon les canaux autorisés","Copié sur une clé inconnue"]'::jsonb,5 from public.fied_tests where slug='test-confidentialite'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,2,'Les informations doivent suivre les règles de sécurité de l''opération.' from public.fied_test_questions where question_key='test-confidentialite-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_tests(course_id,slug,title,pass_mark,is_published)
select id,'test-cloture-mission','Évaluation 10 — Clôture et synchronisation',70,true from public.fied_courses where slug='cloture-mission'
on conflict(slug) do update set title=excluded.title,pass_mark=excluded.pass_mark,is_published=true;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-cloture-mission-q1','Avant de quitter le terrain, il faut :','["Vérifier les formulaires et leur statut","Supprimer tous les brouillons sans contrôle","Changer les réponses incomplètes","Éteindre immédiatement la tablette"]'::jsonb,1 from public.fied_tests where slug='test-cloture-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'La vérification finale aide à repérer les formulaires non finalisés.' from public.fied_test_questions where question_key='test-cloture-mission-q1'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-cloture-mission-q2','Une synchronisation réussie doit être :','["Supposée si le réseau fonctionne","Confirmée dans l''application ou sur le serveur","Remplacée par une photo de l''écran","Évitée"]'::jsonb,2 from public.fied_tests where slug='test-cloture-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La confirmation de transmission est nécessaire.' from public.fied_test_questions where question_key='test-cloture-mission-q2'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-cloture-mission-q3','En cas d''échec de synchronisation, il faut :','["Noter le message et suivre la procédure de reprise","Supprimer les fichiers locaux","Envoyer les données à un tiers","Réinitialiser immédiatement l''appareil"]'::jsonb,3 from public.fied_tests where slug='test-cloture-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Il faut préserver les données et appliquer la procédure prévue.' from public.fied_test_questions where question_key='test-cloture-mission-q3'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-cloture-mission-q4','Un bilan de fin de mission doit mentionner :','["Les réalisations, les difficultés et les suites prévues","Uniquement le nom du chef","Les opinions personnelles sur les ménages","Des résultats inventés pour atteindre l''objectif"]'::jsonb,4 from public.fied_tests where slug='test-cloture-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,0,'Un bilan utile est factuel et orienté vers les suites.' from public.fied_test_questions where question_key='test-cloture-mission-q4'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
insert into public.fied_test_questions(test_id,question_key,prompt,choices,position)
select id,'test-cloture-mission-q5','À la fin de l''opération, le matériel doit être :','["Conservé à domicile","Restitué selon l''inventaire et les consignes","Prêté à un proche","Vendu après suppression des données"]'::jsonb,5 from public.fied_tests where slug='test-cloture-mission'
on conflict(question_key) do update set prompt=excluded.prompt,choices=excluded.choices,position=excluded.position;
insert into public.fied_test_answer_keys(question_id,correct_option,rationale)
select id,1,'La restitution suit l''inventaire et les procédures.' from public.fied_test_questions where question_key='test-cloture-mission-q5'
on conflict(question_id) do update set correct_option=excluded.correct_option,rationale=excluded.rationale;
