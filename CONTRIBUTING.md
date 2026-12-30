# Contributing

## Local setup

Use the commands in [README.md](README.md). Copy environment templates and replace placeholder values locally.

## Validation

Before opening a pull request, run:

```bash
npm run lint
npm run build
npm run test
```

For database changes, also run:

```bash
cd backend
npx prisma format
npx prisma validate
npx prisma migrate deploy
```

## Secrets

Never commit passwords, JWTs, database credentials, private keys, or `.env` files. Use `<TEST_PASSWORD>`, `<TEST_API_TOKEN>`, and GitHub Actions secrets as placeholders.

## Pull requests

Complete the pull request template, include reproducible QA evidence, and state whether a migration or manual deployment step is required.
