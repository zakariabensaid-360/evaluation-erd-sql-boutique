-- Créer la base de données.
-- Créer la table des clients.
-- Créer la table des cartes de fidélité.
-- Créer la table des commandes.


CREATE TABLE clients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    address VARCHAR(255)
);



CREATE TABLE COMMANDES (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date_ DATE,
    total_amount DECIMAL(10, 2),
    customer_id INT,
    CONSTRAINT fk_customer_id FOREIGN KEY (customer_id) REFERENCES clients(id)
);

CREATE TABLE
    cartes_fidelite (
        id INT PRIMARY KEY AUTO_INCREMENT ,
        cart_name VARCHAR(255) UNIQUE,
        creation_date DATE,
        cart_holder INT,
        CONSTRAINT fk_cart_holder FOREIGN KEY (cart_holder) REFERENCES clients(id)
    );


