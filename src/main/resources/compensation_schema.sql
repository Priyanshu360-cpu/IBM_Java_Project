CREATE TABLE compensation (
    compensation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    amount DOUBLE NOT NULL,
    description VARCHAR(255),
    type VARCHAR(50) NOT NULL,
    date DATE NOT NULL,
    user_id BIGINT NOT NULL,
    
    CONSTRAINT fk_compensation_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);
