-- =============================================================================
-- Supabase Database Users Initialization Script
-- =============================================================================
-- Este script cria todos os usuários necessários para o funcionamento completo
-- do Supabase usando a senha definida na variável POSTGRES_PASSWORD
-- =============================================================================

-- Set password variable from environment
\set pgpass `echo "$POSTGRES_PASSWORD"`

-- =============================================================================
-- Create Required Users
-- =============================================================================

-- Create authenticator user (used by PostgREST)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'authenticator') THEN
        CREATE ROLE authenticator WITH
            LOGIN
            PASSWORD :'pgpass'
            NOSUPERUSER
            NOCREATEDB
            NOCREATEROLE
            INHERIT
            NOREPLICATION
            CONNECTION LIMIT -1;
    END IF;
END
$$;

-- Create supabase_auth_admin user (used by GoTrue authentication service)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_auth_admin') THEN
        CREATE ROLE supabase_auth_admin WITH
            LOGIN
            PASSWORD :'pgpass'
            NOSUPERUSER
            CREATEDB
            NOCREATEROLE
            INHERIT
            NOREPLICATION
            CONNECTION LIMIT -1;
    END IF;
END
$$;

-- Create supabase_storage_admin user (used by Storage API)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_storage_admin') THEN
        CREATE ROLE supabase_storage_admin WITH
            LOGIN
            PASSWORD :'pgpass'
            NOSUPERUSER
            CREATEDB
            NOCREATEROLE
            INHERIT
            NOREPLICATION
            CONNECTION LIMIT -1;
    END IF;
END
$$;

-- Create supabase_admin user (general Supabase admin)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_admin') THEN
        CREATE ROLE supabase_admin WITH
            LOGIN
            PASSWORD :'pgpass'
            NOSUPERUSER
            CREATEDB
            CREATEROLE
            INHERIT
            NOREPLICATION
            CONNECTION LIMIT -1;
    END IF;
END
$$;

-- Create supabase_functions_admin user (used by Edge Functions)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_functions_admin') THEN
        CREATE ROLE supabase_functions_admin WITH
            LOGIN
            PASSWORD :'pgpass'
            NOSUPERUSER
            CREATEDB
            NOCREATEROLE
            INHERIT
            NOREPLICATION
            CONNECTION LIMIT -1;
    END IF;
END
$$;

-- Create pgbouncer user (used by connection pooler)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'pgbouncer') THEN
        CREATE ROLE pgbouncer WITH
            LOGIN
            PASSWORD :'pgpass'
            NOSUPERUSER
            NOCREATEDB
            NOCREATEROLE
            INHERIT
            NOREPLICATION
            CONNECTION LIMIT -1;
    END IF;
END
$$;

-- =============================================================================
-- Update Existing Users (if they already exist with different passwords)
-- =============================================================================

-- Update passwords for all users to ensure consistency
ALTER USER authenticator WITH PASSWORD :'pgpass';
ALTER USER supabase_auth_admin WITH PASSWORD :'pgpass';
ALTER USER supabase_storage_admin WITH PASSWORD :'pgpass';
ALTER USER supabase_admin WITH PASSWORD :'pgpass';
ALTER USER supabase_functions_admin WITH PASSWORD :'pgpass';
ALTER USER pgbouncer WITH PASSWORD :'pgpass';

-- =============================================================================
-- Grant Necessary Permissions
-- =============================================================================

-- Grant permissions to supabase_admin
GRANT CREATE ON DATABASE postgres TO supabase_admin;
GRANT USAGE ON SCHEMA public TO supabase_admin;
GRANT ALL PRIVILEGES ON SCHEMA public TO supabase_admin;

-- Grant permissions to supabase_auth_admin
GRANT USAGE ON SCHEMA public TO supabase_auth_admin;
GRANT CREATE ON SCHEMA public TO supabase_auth_admin;

-- Grant permissions to supabase_storage_admin
GRANT USAGE ON SCHEMA public TO supabase_storage_admin;
GRANT CREATE ON SCHEMA public TO supabase_storage_admin;

-- Grant permissions to supabase_functions_admin
GRANT USAGE ON SCHEMA public TO supabase_functions_admin;
GRANT CREATE ON SCHEMA public TO supabase_functions_admin;

-- Grant permissions to authenticator (minimal permissions for PostgREST)
GRANT USAGE ON SCHEMA public TO authenticator;

-- =============================================================================
-- Create Required Schemas
-- =============================================================================

-- Create storage schema if it doesn't exist
CREATE SCHEMA IF NOT EXISTS storage;
GRANT USAGE ON SCHEMA storage TO supabase_storage_admin;
GRANT ALL PRIVILEGES ON SCHEMA storage TO supabase_storage_admin;

-- Create auth schema if it doesn't exist
CREATE SCHEMA IF NOT EXISTS auth;
GRANT USAGE ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL PRIVILEGES ON SCHEMA auth TO supabase_auth_admin;

-- =============================================================================
-- Log Completion
-- =============================================================================
\echo 'Supabase database users initialized successfully!'
\echo 'Created/updated users: authenticator, supabase_auth_admin, supabase_storage_admin, supabase_admin, supabase_functions_admin, pgbouncer'