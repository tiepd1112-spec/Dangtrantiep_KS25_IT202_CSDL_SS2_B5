-- Kịch bản 1: Số dư âm
-- Ví có thể bị trừ quá số tiền hiện có
-- → Vi phạm quy tắc “không được âm tiền”
-- Kịch bản 2: 1 người có nhiều ví
-- Tạo 2–3 ví cho 1 khách hàng
-- → Sai nghiệp vụ
-- Kịch bản 3: Giao dịch số tiền âm / = 0
-- Nhập -100 hoặc 0
-- → Không hợp lệ

CREATE TABLE customers (
    customer_id INT,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id)
);
-- Bảng wallets
CREATE TABLE wallets (
    wallet_id INT,
    customer_id INT UNIQUE,
    balance DECIMAL(12,2) NOT NULL DEFAULT 0,

    CONSTRAINT pk_wallets PRIMARY KEY (wallet_id),
    CONSTRAINT fk_wallets_customer 
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT chk_wallets_balance 
        CHECK (balance >= 0)
);

CREATE TABLE transactions (
    transaction_id INT,
    wallet_id INT NOT NULL,
    
    type VARCHAR(20) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_transactions PRIMARY KEY (transaction_id),
    
    CONSTRAINT fk_transactions_wallet 
        FOREIGN KEY (wallet_id) REFERENCES wallets(wallet_id),

    CONSTRAINT chk_transactions_amount 
        CHECK (amount > 0),

    CONSTRAINT chk_transactions_type 
        CHECK (type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),

    CONSTRAINT chk_transactions_status 
        CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED'))
);