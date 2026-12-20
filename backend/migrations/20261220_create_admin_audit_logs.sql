CREATE TABLE admin_audit_logs (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  actor_user_id INT NOT NULL,
  actor_role VARCHAR(32) NOT NULL,
  action VARCHAR(40) NOT NULL,
  target_type ENUM('USER', 'EMPLOYEE') NOT NULL,
  target_id VARCHAR(40) NOT NULL,
  occurred_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  before_data JSON NULL,
  after_data JSON NULL,
  PRIMARY KEY (id),
  KEY idx_admin_audit_target_time (target_type, target_id, occurred_at),
  KEY idx_admin_audit_actor_time (actor_user_id, occurred_at),
  KEY idx_admin_audit_action_time (action, occurred_at),
  CONSTRAINT fk_admin_audit_actor_user
    FOREIGN KEY (actor_user_id)
    REFERENCES users (id)
    ON UPDATE RESTRICT
    ON DELETE RESTRICT
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;