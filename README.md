# 🏗️ QR Forge Database Schema (Declarative)

This repository contains the database schema and migrations for **QR Forge**. 

Instead of managing schema changes through manual, imperative SQL migrations, this project uses Supabase's **Declarative Schema** workflow. The database schema files in this repository serve as the single source of truth.

---

## 📂 Project Organization

```text
├── supabase/
│   ├── config.toml         # Supabase CLI configuration (contains schema_paths)
│   ├── schemas/            # Declarative schema files (Single Source of Truth)
│   │   ├── 01_extensions.sql
│   │   ├── 02_types.sql
│   │   ├── 03_tables.sql
│   │   ├── 04_storage.sql
│   │   └── 05_triggers.sql
│   └── migrations/         # Auto-generated migrations (version-tracked history)
└── README.md               # Setup and workflow documentation
```

---

## 🚀 Getting Started

### 1. Prerequisites
- **Docker Desktop** (Must be running)
- **Supabase CLI** (v1.130.0+ recommended)
  Install it globally via npm or pnpm:
  ```bash
  npm install -g supabase
  # or
  pnpm add -g supabase
  ```

### 2. Initialize and Start Local Database
Run the following commands inside this repository to launch the Supabase containers:

```bash
# Start the local database instance
supabase start
```

Once started, this command will print out your local connection details, API keys, and Studio URL:
- **Supabase Studio:** [http://127.0.0.1:54323](http://127.0.0.1:54323)
- **API URL:** `http://127.0.0.1:54321`

*Note: Copy the `anon key` and `service_role key` into the `.env.local` file of your application frontend (`qr-forge-2`).*

---

## 🔄 The Declarative Schema Workflow

To make changes to the database structure, follow these steps:

### Step 1: Edit Declarative Schemas
Modify the SQL files in `supabase/schemas/` to reflect your desired target state.
- Keep structural files organized (e.g. modify `03_tables.sql` to add a new column or table).
- Append new columns to the end of your `CREATE TABLE` statements to ensure clean diff generation.

### Step 2: Generate Migrations
Run the `db diff` command to let the Supabase CLI compare your local database against the declarative schema files and generate the required migrations automatically:

```bash
# Recommended: Stop the local environment first for a clean comparison
supabase stop

# Generate the migration
supabase db diff -f add_my_new_feature
```

This will create a new migration script under `supabase/migrations/<timestamp>_add_my_new_feature.sql`.

### Step 3: Apply & Validate Locally
Start Supabase again to apply the newly created migration:

```bash
supabase start
```
Verify that the database state is correct in your local Supabase Studio.

### Step 4: Commit Your Changes
Commit both the modified schema definition under `supabase/schemas/` and the generated migration file under `supabase/migrations/`:

```bash
git add supabase/schemas/ supabase/migrations/
git commit -m "schema: add new feature table and relations"
```

---

## 🌐 Deploying to Production / Remote Environments

To apply migrations to your remote Supabase instance:

1. **Link your project:**
   ```bash
   supabase link --project-ref <your-project-ref>
   ```
2. **Push migrations:**
   ```bash
   supabase db push
   ```
