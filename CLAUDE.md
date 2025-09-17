# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is the main Supabase monorepo containing the open-source Postgres development platform. It uses Turborepo for package management and includes multiple applications and shared packages.

## Architecture

### Main Applications (`apps/`)
- **studio** - Supabase Dashboard (requires Docker for local development)
- **www** - Main marketing website (supabase.com)
- **docs** - Documentation site with GraphQL API
- **design-system** - Component library documentation
- **cms** - Content management system
- **ui-library** - UI component showcase

### Shared Packages (`packages/`)
- **ui** - Common UI components used across apps
- **common** - Shared React components
- **shared-data** - Common data and constants
- **config** - Shared configuration files
- **api-types** - TypeScript types for APIs
- **ai-commands** - AI-related helper functions
- **pg-meta** - PostgreSQL metadata utilities

## Essential Commands

### Development
```bash
# Install dependencies (requires pnpm >=9, Node.js >=22)
pnpm install

# Start all applications in development mode
pnpm dev

# Start specific applications
pnpm dev:www          # Main website (localhost:3000)
pnpm dev:studio       # Studio dashboard (localhost:8082, requires Docker)
pnpm dev:docs         # Documentation (localhost:3001/docs)
pnpm dev:design-system # Design system docs
```

### Building & Testing
```bash
# Build all packages and applications
pnpm build

# Build specific applications
pnpm build:studio
pnpm build:docs
pnpm build:www

# Run linting and type checking
pnpm lint
pnpm typecheck

# Run tests
pnpm test:docs
pnpm test:ui
pnpm test:studio
pnpm test:studio:watch  # Watch mode for studio tests

# Format code
pnpm format
```

### Studio Development (Docker Required)
```bash
# Setup Docker environment
cd docker
cp .env.example .env
docker compose up

# Setup CLI and generate local environment
pnpm setup:cli

# Generate types from local Supabase
pnpm generate:types
```

### Documentation-Specific Commands
For docs testing, Supabase must be running:
```bash
# Check Supabase status
pnpm supabase status

# Start Supabase if not running
pnpm supabase start

# Reset database for clean test state
pnpm supabase db reset --local

# Run docs tests
pnpm run -F docs test:local:unwatch
```

## Key Development Notes

### Package Management
- Uses pnpm workspaces with Turborepo
- Install packages in specific workspaces: `cd apps/studio && pnpm add <package>`
- Shared dependencies are managed through the catalog in `pnpm-workspace.yaml`

### Documentation Architecture
The docs app (`apps/docs/`) includes a sophisticated GraphQL API at `/api/graphql` with:
- Modular query structure in `resources/` directory
- Each top-level query has its own folder with model, schema, resolver, and types
- Vector-based search functionality with embeddings
- Federated docs support for external repositories

### Testing Guidelines
- Studio tests: Follow guidelines in `apps/studio/tests/README.md`
- Docs tests: Require local Supabase instance and database reset
- Integration tests use the actual GraphQL route for testing

### Code Standards
- Follow existing patterns in each application
- Use shared UI components from `packages/ui` when possible
- Maintain consistent TypeScript interfaces across packages
- GraphQL queries use Result class for error handling (`apps/docs/features/helpers.fn.ts`)

### Environment Setup
- Studio requires Docker for local development
- Copy `.env.local.example` to `.env.local` for www app
- Use `pnpm setup:cli` to configure local Supabase environment

## Important Patterns

### GraphQL Development (Docs)
When creating new GraphQL queries:
1. Create folder structure in `resources/`
2. Define schema with GraphQL types
3. Create data model (agnostic to GraphQL)
4. Build resolver with proper error handling
5. Register in `rootSchema.ts`
6. Run `pnpm run -F docs codegen:graphql` to update types
7. Add integration tests

### Error Handling
- Use Result class for consistent error handling in docs
- Convert database errors with `convertPostgrestToApiError`
- GraphQL errors should use `GraphQLError` with appropriate privacy levels

### Performance Optimization
- Use `graphQLFields()` utility to optimize data fetching
- Implement proper caching strategies
- Use Turborepo's build optimization with proper `dependsOn` configuration