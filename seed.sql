-- Insérer au moins 4 clients.
INSERT INTO
    clients (first_name, last_name, email, address)
VALUES
    (
        "zakaria",
        "bensaid",
        "zakaria@gmail.com",
        "nador"
    ),
    ("amine", "coach", "amine@gmail.com", "safi"),
    (
        "youcode",
        "test",
        "youcode@gmail.com",
        "beniansar"
    ),
    ("ismail", "idk", "ismail@gmail.com", "sahara");

-- Insérer au moins 3 cartes de fidélité.
INSERT INTO cartes_fidelite (cart_name, creation_date, cart_holder) 
VALUES 
    ('a cart name 1', STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 1),
    ('a cart name 2', STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 2),
    ('a cart name 3', STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 1);


-- Insérer au moins 6 commandes.
INSERT INTO
    COMMANDES (date_, total_amount, customer_id)
VALUES
    (STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 250, 1),
    (STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 50, 2),
    (STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 400, 3),
    (STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 25, 4),
    (STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 225, 2),
    (STR_TO_DATE('2022-16-12', '%Y-%d-%m'), 375, 1);