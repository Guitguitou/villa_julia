# Seeds Villa Julia — données issues de la convocation AG du 25/06/2026
# (exercice N clos : 01/04/2025 → 31/03/2026 ; budget prévisionnel N+1 : 2026/2027)
#
# ⚠️ Le contenu "démo" (budget, échéances, actions, questions, votes) est remis à
# zéro à chaque exécution pour rester le reflet fidèle de la convocation.
# Les comptes utilisateurs et les documents uploadés ne sont pas touchés.

puts "→ Création des catégories..."
categories = {
  "Eau"              => "#1c7d94",
  "Électricité"      => "#eda428",
  "Ménage"           => "#74803f",
  "Maintenance"      => "#d1683a",
  "Chauffage"        => "#c25a34",
  "Ascenseur"        => "#b5852a",
  "Jardinage"        => "#5f7d3f",
  "Assurances"       => "#3f6b94",
  "Parties communes" => "#a84f2b",
  "Administratif"    => "#6b5c4f"
}
categories.each do |name, color|
  Category.find_or_create_by!(name: name) { |c| c.color = color }
end
cat = ->(name) { Category.find_by(name: name) }

puts "→ Création des membres..."
president = User.find_or_create_by!(email: "guillaume@villajulia.fr") do |u|
  u.name = "Guillaume Imary"
  u.lot_number = "18"
  u.password = "villajulia2026"
  u.password_confirmation = "villajulia2026"
end
# Admin unique : droits conseil syndical + suppression. Forcé même si le compte existe déjà.
president.update!(role: :admin)

tresoriere = User.find_or_create_by!(email: "sophie@villajulia.fr") do |u|
  u.name = "Sophie Martin"
  u.role = :conseil_syndical
  u.lot_number = "5"
  u.password = "villajulia2026"
  u.password_confirmation = "villajulia2026"
end

copro1 = User.find_or_create_by!(email: "jean@villajulia.fr") do |u|
  u.name = "Jean Dupont"
  u.role = :coproprietaire
  u.lot_number = "20"
  u.password = "villajulia2026"
  u.password_confirmation = "villajulia2026"
end

copro2 = User.find_or_create_by!(email: "marie@villajulia.fr") do |u|
  u.name = "Marie Rossi"
  u.role = :coproprietaire
  u.lot_number = "8"
  u.password = "villajulia2026"
  u.password_confirmation = "villajulia2026"
end

# --- Remise à zéro du contenu démo -------------------------------------------
puts "→ Réinitialisation du contenu démo (budget, échéances, actions, votes)..."
VoteCast.delete_all
VoteOption.delete_all
Vote.delete_all
Answer.delete_all
Question.delete_all
Deadline.delete_all
ActionItem.delete_all
BudgetLine.delete_all

# --- Budget ------------------------------------------------------------------
# Source : Annexe 2 « Compte de gestion général » de la convocation.
# Colonnes utilisées : "Budget voté" et "Réalisé" pour N ; "Budget prévisionnel" pour N+1.

puts "→ Budget 2025 (exercice clos 01/04/2025 → 31/03/2026, réalisé)..."
# [libellé, catégorie, prévu (budget voté), réel (réalisé)]
budget_2025 = [
  ["Eau",                                  "Eau",              8850.00, 11214.50],
  ["Électricité",                          "Électricité",      4500.00,  3580.70],
  ["Fournitures",                          "Parties communes",    0.00,   180.00],
  ["Nettoyage des locaux (EGNIS)",         "Ménage",          10500.00, 10318.44],
  ["Contrats de maintenance",              "Maintenance",     10100.00, 21651.33],
  ["Entretien et petites réparations",     "Parties communes", 4510.00,  1710.70],
  ["Primes d'assurances (MRI)",            "Assurances",       5200.00,  5803.70],
  ["Rémunération du syndic",               "Administratif",    6900.00,  6900.00],
  ["Frais postaux",                        "Administratif",       0.00,   300.37],
  ["Prestations particulières",            "Administratif",     200.00,   571.14],
  ["Autres honoraires syndic",             "Administratif",       0.00,  1189.20],
  ["Rémunérations de tiers intervenants",  "Administratif",     140.00,   159.88],
  ["Autres charges financières et agios",  "Administratif",       0.00,    78.00],
  ["Constat d'huissier — désordres (travaux)", "Parties communes", 900.00, 1380.00]
]
budget_2025.each do |label, category, prevu, reel|
  BudgetLine.create!(label: label, exercice: 2025, line_type: :depense,
                     montant_prevu: prevu, montant_reel: reel, category: cat.(category))
end
BudgetLine.create!(label: "Provisions sur charges — appels de fonds copropriétaires",
                   exercice: 2025, line_type: :recette,
                   montant_prevu: 51000.00, montant_reel: 73570.99)

puts "→ Budget prévisionnel 2026 (exercice N+1 01/04/2026 → 31/03/2027)..."
# [libellé, catégorie, prévu (budget prévisionnel)]
budget_2026 = [
  ["Eau",                                 "Eau",              12850.00],
  ["Électricité",                         "Électricité",       5000.00],
  ["Fournitures",                         "Parties communes",   500.00],
  ["Nettoyage des locaux (EGNIS)",        "Ménage",           10500.00],
  ["Contrats de maintenance",             "Maintenance",      25790.00],
  ["Entretien et petites réparations",    "Parties communes",  3410.00],
  ["Primes d'assurances (MRI)",           "Assurances",        6000.00],
  ["Rémunération du syndic",              "Administratif",     6900.00],
  ["Frais postaux",                       "Administratif",      250.00],
  ["Prestations particulières",           "Administratif",      200.00],
  ["Rémunérations de tiers intervenants", "Administratif",      100.00],
  ["Autres charges financières et agios", "Administratif",      110.00]
]
budget_2026.each do |label, category, prevu|
  BudgetLine.create!(label: label, exercice: 2026, line_type: :depense,
                     montant_prevu: prevu, montant_reel: 0, category: cat.(category))
end
BudgetLine.create!(label: "Provisions sur charges — appels de fonds copropriétaires",
                   exercice: 2026, line_type: :recette,
                   montant_prevu: 73570.00, montant_reel: 0)

# --- Actions -----------------------------------------------------------------
puts "→ Création d'actions..."
ActionItem.create!(
  title: "Mettre en concurrence le contrat chaudières (P3)",
  description: "Résolution 19 : IZI Confort assure la maintenance des chaudières individuelles jusqu'au 31/12/2026 (préavis 1 mois). Le conseil syndical met en concurrence un contrat P3 pour les 32 logements, nouveau contrat au 01/01/2027.",
  status: :en_cours, priority: :haute,
  category: cat.("Chauffage"), assigned_to: president, created_by: president,
  due_date: Date.new(2026, 11, 30))

ActionItem.create!(
  title: "Installer les pics anti-goélands",
  description: "Résolution 20 : devis à revoir en septembre et à ratifier à la prochaine AG.",
  status: :a_faire, priority: :normale,
  category: cat.("Parties communes"), created_by: president,
  due_date: Date.new(2026, 9, 30))

ActionItem.create!(
  title: "Suivi des déclarations de sinistre Dommages-Ouvrage",
  description: "Résolution 17 : infiltrations terrasse (appt 33 Imary, indemnité 1 329 €), climatiseurs en tropézienne, sous-sol, parking 40, pompes de relevage, appt Berto. Plusieurs refus d'assurance DO → budget huissier envisagé.",
  status: :en_cours, priority: :haute,
  category: cat.("Parties communes"), assigned_to: tresoriere, created_by: president)

ActionItem.create!(
  title: "Remettre en service les caméras + caméra local poubelles",
  description: "Résolution 22 : remise en fonctionnement du système caméras (déplacer l'installation dans le local fibre) et ajout d'une 3e caméra au niveau du local poubelles.",
  status: :a_faire, priority: :normale,
  category: cat.("Parties communes"), created_by: president)

ActionItem.create!(
  title: "RDV SNADEC — pompes de relevage",
  description: "Dysfonctionnement des pompes de relevage lors des fortes pluies (sous-sol). RDV à prévoir avec la SNADEC.",
  status: :a_faire, priority: :haute,
  category: cat.("Parties communes"), created_by: tresoriere,
  due_date: Date.new(2026, 7, 31))

ActionItem.create!(
  title: "RDV BLE — interphone bloqué",
  description: "Interface interphone bloquée pour le changement de nom ; la société B.L.E n'a pas trouvé l'accès (code ?). RDV à prévoir.",
  status: :a_faire, priority: :basse,
  category: cat.("Parties communes"), created_by: president)

# --- Échéances ---------------------------------------------------------------
puts "→ Création d'échéances..."
Deadline.create!(title: "Résiliation contrat chaudières IZI Confort (préavis 1 mois)",
                 date: Date.new(2026, 11, 30), deadline_type: :contrat,
                 category: cat.("Chauffage"), created_by: president)

Deadline.create!(title: "Fin du contrat chaudières IZI Confort — bascule nouveau P3",
                 date: Date.new(2026, 12, 31), deadline_type: :contrat,
                 category: cat.("Chauffage"), created_by: president)

Deadline.create!(title: "Renouvellement assurance multirisque immeuble (MRI)",
                 date: Date.new(2027, 3, 1), deadline_type: :assurance,
                 category: cat.("Assurances"), recurring: true, created_by: president)

Deadline.create!(title: "Appel fonds de roulement — 3e quart (2 508,33 €)",
                 date: Date.new(2026, 10, 1), deadline_type: :autre,
                 category: cat.("Administratif"), created_by: tresoriere)

Deadline.create!(title: "Prochaine assemblée générale annuelle",
                 date: Date.new(2027, 6, 25), deadline_type: :assemblee_generale,
                 recurring: true, created_by: president)

# --- Questions ---------------------------------------------------------------
puts "→ Création de questions..."
q1 = Question.create!(
  title: "Pourquoi les charges d'eau ont-elles autant augmenté ?",
  body: "Le réalisé eau ressort à 11 214 € pour un budget voté de 8 850 €. Peut-on avoir le détail ?",
  asked_by: copro1, status: :repondue)
q1.answers.create!(
  body: "L'écart vient d'une régularisation Veolia et de la consommation d'eau froide privative (relève des compteurs 2503 m³). Le nouveau budget 2026 intègre 12 850 € pour l'eau.",
  answered_by: tresoriere)

Question.create!(
  title: "Où en est l'installation des bornes de recharge (ZEPLUG) ?",
  body: "La résolution 23 valide la convention ZEPLUG (droit à la prise, sans frais pour la copro). Quand débute le déploiement ?",
  asked_by: copro2, status: :ouverte)

# --- Vote --------------------------------------------------------------------
puts "→ Création d'un vote..."
v = Vote.create!(
  title: "Choix du prestataire pour le contrat chaudières P3 (2027)",
  description: "Suite à la mise en concurrence décidée en AG (résolution 19), le conseil syndical a recueilli plusieurs propositions pour l'entretien des 32 chaudières individuelles. Merci d'indiquer votre préférence.",
  status: :ouvert, created_by: president)
v.vote_options.create!(label: "IZI Confort (prestataire actuel, renégocié)")
v.vote_options.create!(label: "Tubage Azur")
v.vote_options.create!(label: "Nouveau prestataire à consulter")

puts "✓ Seeds terminés."
puts ""
puts "Comptes de test (mot de passe : villajulia2026) :"
puts " - guillaume@villajulia.fr (conseil syndical)"
puts " - sophie@villajulia.fr (conseil syndical)"
puts " - jean@villajulia.fr (copropriétaire)"
puts " - marie@villajulia.fr (copropriétaire)"
