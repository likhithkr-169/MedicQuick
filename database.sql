-- ============================================================
-- MedicQuick - Online Pharmacy Database Schema
-- MySQL 8.0+
-- ============================================================

CREATE DATABASE IF NOT EXISTS medicquick CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE medicquick;

-- Dedicated application user
CREATE USER IF NOT EXISTS 'medicquick_app'@'localhost' IDENTIFIED BY 'MedicQuick@2026';
GRANT ALL PRIVILEGES ON medicquick.* TO 'medicquick_app'@'localhost';
FLUSH PRIVILEGES;

-- ============================================================
-- USERS TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100)  NOT NULL,
    email       VARCHAR(150)  NOT NULL UNIQUE,
    password    VARCHAR(255)  NOT NULL,
    phone       VARCHAR(15),
    address     TEXT,
    role        ENUM('USER','ADMIN') NOT NULL DEFAULT 'USER',
    active      TINYINT(1)    NOT NULL DEFAULT 1,
    created_at  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- MEDICINES TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS medicines (
    id                    INT AUTO_INCREMENT PRIMARY KEY,
    name                  VARCHAR(200)   NOT NULL,
    category              VARCHAR(100)   NOT NULL,
    description           TEXT,
    manufacturer          VARCHAR(200),
    price                 DECIMAL(10,2)  NOT NULL,
    stock                 INT            NOT NULL DEFAULT 0,
    image                 VARCHAR(255)   DEFAULT 'default-medicine.png',
    requires_prescription TINYINT(1)     NOT NULL DEFAULT 0,
    active                TINYINT(1)     NOT NULL DEFAULT 1,
    created_at            TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- CART TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS cart (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    medicine_id INT NOT NULL,
    quantity    INT NOT NULL DEFAULT 1,
    added_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_user     FOREIGN KEY (user_id)     REFERENCES users(id)     ON DELETE CASCADE,
    CONSTRAINT fk_cart_medicine FOREIGN KEY (medicine_id) REFERENCES medicines(id) ON DELETE CASCADE,
    CONSTRAINT uq_cart_item     UNIQUE (user_id, medicine_id)
) ENGINE=InnoDB;

-- ============================================================
-- ORDERS TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS orders (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    user_id          INT            NOT NULL,
    total_amount     DECIMAL(10,2)  NOT NULL,
    status           ENUM('PENDING','CONFIRMED','PROCESSING','SHIPPED','DELIVERED','CANCELLED')
                     NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT           NOT NULL,
    payment_method   VARCHAR(50)    NOT NULL DEFAULT 'COD',
    notes            TEXT,
    created_at       TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

-- ============================================================
-- ORDER ITEMS TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS order_items (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    order_id    INT            NOT NULL,
    medicine_id INT            NOT NULL,
    quantity    INT            NOT NULL,
    price       DECIMAL(10,2)  NOT NULL,
    CONSTRAINT fk_orderitem_order    FOREIGN KEY (order_id)    REFERENCES orders(id)    ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_medicine FOREIGN KEY (medicine_id) REFERENCES medicines(id)
) ENGINE=InnoDB;

-- ============================================================
-- PRESCRIPTIONS TABLE
-- ============================================================
CREATE TABLE IF NOT EXISTS prescriptions (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    user_id           INT          NOT NULL,
    order_id          INT,
    file_path         VARCHAR(500) NOT NULL,
    original_filename VARCHAR(255) NOT NULL,
    status            ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
    notes             TEXT,
    uploaded_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_prescription_user  FOREIGN KEY (user_id)  REFERENCES users(id),
    CONSTRAINT fk_prescription_order FOREIGN KEY (order_id) REFERENCES orders(id)
) ENGINE=InnoDB;

-- ============================================================
-- SEED DATA
-- ============================================================

-- Admin user  (password: Admin@123  → SHA-256 hex)
INSERT INTO users (name, email, password, phone, role) VALUES
('Admin', 'admin@medicquick.com',
 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3',
 '9000000000', 'ADMIN');

-- Regular test user (password: User@123 → SHA-256 hex)
INSERT INTO users (name, email, password, phone, address, role) VALUES
('John Doe', 'john@example.com',
 '0eade9aef08c2c30a9bcba2a13c9f35de89b4c0b87ec29b99a8938b5e25fe0d7',
 '9876543210', '123 Main Street, Mumbai 400001', 'USER');

-- Medicine categories and sample data
INSERT INTO medicines (name, category, description, manufacturer, price, stock, image, requires_prescription) VALUES
('Paracetamol 500mg',      'Pain Relief',    'Effective pain reliever and fever reducer. Suitable for adults and children over 12.',  'Sun Pharma',    25.00,  200, 'paracetamol.png',    0),
('Ibuprofen 400mg',        'Pain Relief',    'Anti-inflammatory drug for pain, fever and inflammation.',                               'Cipla',         45.00,  150, 'ibuprofen.png',      0),
('Amoxicillin 500mg',      'Antibiotics',    'Broad-spectrum antibiotic for bacterial infections. Requires prescription.',             'Abbott',        120.00,  80, 'amoxicillin.png',    1),
('Azithromycin 250mg',     'Antibiotics',    'Antibiotic used for various bacterial infections.',                                      'Lupin',         95.00,  90, 'azithromycin.png',   1),
('Omeprazole 20mg',        'Gastro',         'Proton pump inhibitor for acid reflux and gastric ulcers.',                             'Dr. Reddys',    55.00, 130, 'omeprazole.png',     0),
('Pantoprazole 40mg',      'Gastro',         'Used to treat acid reflux, erosive esophagitis and Zollinger-Ellison syndrome.',        'Torrent',       65.00, 110, 'pantoprazole.png',   0),
('Cetirizine 10mg',        'Allergy',        'Antihistamine for allergic rhinitis, urticaria and other allergy symptoms.',            'Mankind',       18.00, 250, 'cetirizine.png',     0),
('Loratadine 10mg',        'Allergy',        'Non-drowsy antihistamine for seasonal and perennial allergic rhinitis.',                'Glenmark',      22.00, 180, 'loratadine.png',     0),
('Metformin 500mg',        'Diabetes',       'First-line medication for type 2 diabetes management.',                                 'USV Pharma',    38.00, 120, 'metformin.png',      1),
('Glimepiride 2mg',        'Diabetes',       'Sulfonylurea used to treat type 2 diabetes.',                                           'Sanofi',        75.00,  70, 'glimepiride.png',    1),
('Amlodipine 5mg',         'Cardiovascular', 'Calcium channel blocker for high blood pressure and coronary artery disease.',         'Pfizer',        48.00, 100, 'amlodipine.png',     1),
('Atorvastatin 10mg',      'Cardiovascular', 'Statin for high cholesterol and prevention of cardiovascular disease.',                 'Ranbaxy',       85.00,  90, 'atorvastatin.png',   1),
('Vitamin D3 1000 IU',     'Vitamins',       'Essential vitamin for bone health, immune function and calcium absorption.',            'HealthKart',    180.00, 300, 'vitamind3.png',     0),
('Vitamin C 500mg',        'Vitamins',       'Antioxidant vitamin supporting immune health and collagen synthesis.',                  'Himalaya',      95.00, 350, 'vitaminc.png',      0),
('Multivitamin Tablets',   'Vitamins',       'Complete daily multivitamin with essential vitamins and minerals.',                     'Nature Made',   250.00, 200, 'multivitamin.png',  0),
('Cough Syrup 100ml',      'Cold & Cough',   'Effective relief from dry and productive cough.',                                      'Benadryl',      85.00, 160, 'coughsyrup.png',    0),
('Nasal Drops 10ml',       'Cold & Cough',   'Provides fast relief from nasal congestion.',                                          'Otrivin',       65.00, 140, 'nasaldrops.png',    0),
('Antiseptic Cream 30g',   'First Aid',      'Topical antiseptic cream for cuts, burns and skin infections.',                        'Dettol',        75.00, 190, 'antiseptic.png',    0),
('Bandage Roll 5m',        'First Aid',      'Sterile bandage for wound dressing and support.',                                      'Johnson',       35.00, 400, 'bandage.png',       0),
('Hand Sanitizer 500ml',   'Hygiene',        '70% alcohol-based hand sanitizer with moisturizer.',                                   'Lifebuoy',      120.00, 500, 'sanitizer.png',     0);

-- ============================================================
-- INDEXES
-- ============================================================
CREATE INDEX idx_medicines_category ON medicines(category);
CREATE INDEX idx_medicines_name     ON medicines(name);
CREATE INDEX idx_orders_user        ON orders(user_id);
CREATE INDEX idx_orders_status      ON orders(status);
CREATE INDEX idx_cart_user          ON cart(user_id);
CREATE INDEX idx_prescriptions_user ON prescriptions(user_id);
