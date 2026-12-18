-- 1. Lister tous les clients.
SELECT
    *
FROM
    clients;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT
    *
FROM
    COMMANDES
WHERE
    total_amount > 100
ORDER BY
    total_amount DESC;

-- 3. Lister les clients qui ont une carte de fidélité.
SELECT
    clients.first_name,
    clients.last_name,
    cartes_fidelite.cart_name
FROM
    clients
    JOIN cartes_fidelite ON clients.id = cartes_fidelite.cart_holder;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
SELECT
    clients.id,
    clients.first_name,
    clients.last_name,
    COUNT(COMMANDES.id) AS nombre_commandes
FROM
    clients
    LEFT JOIN COMMANDES ON clients.id = COMMANDES.customer_id
GROUP BY
    clients.id,
    clients.first_name,
    clients.last_name;

-- 5. Calculer le montant total des commandes.
SELECT
    SUM(total_amount)
FROM
    COMMANDES;

-- 6. Trouver le montant de la commande la plus chère.
SELECT
    MAX(total_amount)
FROM
    COMMANDES;

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
SELECT
    clients.first_name,
    clients.last_name,
    COUNT(COMMANDES.id) AS total_commandes
FROM
    clients
    join COMMANDES ON clients.id = COMMANDES.customer_id
    ORDER BY
    total_commandes
    HAVING
    total_commandes < 2 
GROUP BY
    clients.first_name,
    clients.last_name;


-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO
    COMMANDES (date_, total_amount, customer_id)
VALUES
    (STR_TO_DATE ('2022-16-5', '%Y-%d-%m'), 300, 1),
    -- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE clients
SET
    total_amount = 150
WHERE
    id = 1
DELETE FROM COMMANDES
WHERE
    id = 1;