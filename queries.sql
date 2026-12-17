USE kari;
SELECT
    v.id,
    v.immatriculation,
    v.marque,
    v.modele,
    v.prix_jour_centimes,
    ROUND(v.prix_jour_centimes / 100, 2) AS prix_jour_dh
FROM vehicule AS v
WHERE v.id NOT IN (
    SELECT r.vehicule_id
    FROM reservation AS r
    WHERE r.statut IN ('confirmee', 'en_cours')
      AND CURDATE() BETWEEN r.date_debut AND r.date_fin
)
ORDER BY v.id;
SELECT
    r.id AS reservation_id,
    c.nom,
    c.prenom,
    v.marque,
    v.modele,
    v.immatriculation,
    r.date_debut,
    r.date_fin,
    r.statut,
    r.prix_jour_centimes
FROM reservation AS r
INNER JOIN client AS c ON r.client_id = c.id
INNER JOIN vehicule AS v ON r.vehicule_id = v.id
WHERE c.id = 1
ORDER BY r.date_debut DESC;

SELECT
    DATE_FORMAT(p.date_paiement, '%Y-%m') AS mois,
    COUNT(*) AS nb_paiements,
    SUM(p.montant_centimes) AS ca_centimes,
    ROUND(SUM(p.montant_centimes) / 100, 2) AS ca_dh
FROM paiement AS p
GROUP BY DATE_FORMAT(p.date_paiement, '%Y-%m')
ORDER BY mois;

SELECT
    c.id,
    c.nom,
    c.prenom,
    c.telephone,
    c.ville
FROM client AS c
LEFT JOIN reservation AS r ON c.id = r.client_id
WHERE r.id IS NULL
ORDER BY c.nom, c.prenom;

SELECT
    v.id,
    v.immatriculation,
    v.marque,
    v.modele,
    v.prix_jour_centimes,
    ROUND(v.prix_jour_centimes / 100, 2) AS prix_jour_dh
FROM vehicule AS v
WHERE v.prix_jour_centimes > (
    SELECT AVG(prix_jour_centimes)
    FROM vehicule
)
ORDER BY v.prix_jour_centimes DESC;