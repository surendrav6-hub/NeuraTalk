CREATE TABLE companies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,  -- Hashed with bcrypt
    role ENUM('user', 'admin', 'superadmin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE chathistory (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    user_id UUID REFERENCES users(id),
    message TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE documents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    user_id UUID REFERENCES users(id),
    content TEXT ENCRYPTED,  -- AES-256
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE apikeys (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    user_id UUID REFERENCES users(id),
    key_hash VARCHAR(255) NOT NULL,  -- Hashed API key
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE usage (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    user_id UUID REFERENCES users(id),
    api_call_type VARCHAR(50),
    tokens_used INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE billing (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    user_id UUID REFERENCES users(id),
    amount DECIMAL(10,2),
    status ENUM('paid', 'pending'),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ai_models (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    model_name VARCHAR(255),
    type ENUM('gpt', 'gemini', 'llama')
);

CREATE TABLE pipelines (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    status ENUM('pending', 'running', 'completed'),
    input_data TEXT,
    output_data TEXT
);

CREATE TABLE projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    companyid UUID REFERENCES companies(id),
    name VARCHAR(255),
    description TEXT
);

-- Indexes for performance
CREATE INDEX idx_users_companyid ON users(companyid);
-- ... (add for all tables)