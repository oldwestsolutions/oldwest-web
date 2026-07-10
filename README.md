# OldWest Web

The OldWest web application — a community-owned platform combining communities, real-time chat, Q&A, streaming, and open collaboration.

## Stack

| Layer | Technology |
|-------|-----------|
| Framework | Next.js 15 (App Router) |
| Language | TypeScript |
| UI | @oldwest/ui + @oldwest/design-system |
| State | TanStack Query + Zustand |
| Real-time | WebSocket (Socket.io) |
| Auth | OldWest session + GitHub OAuth |
| Wallet | EtherBranch (delegated) |

## Quick Start

```bash
git clone https://github.com/oldwest/oldwest-web.git
cd oldwest-web
npm install
cp .env.example .env.local
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

## Environment Variables

```bash
# API
NEXT_PUBLIC_API_URL=http://localhost:4000
NEXT_PUBLIC_WS_URL=ws://localhost:4000

# Auth
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=development-secret
GITHUB_ID=
GITHUB_SECRET=

# EtherBranch
NEXT_PUBLIC_ETHERBRANCH_URL=https://etherbranch.io
ETHERBRANCH_CLIENT_ID=
ETHERBRANCH_CLIENT_SECRET=
```

## Project Structure

```
oldwest-web/
├── app/                    # Next.js App Router pages
│   ├── (auth)/             # Login, register, wallet linking
│   ├── (platform)/         # Main platform routes
│   │   ├── communities/    # Community pages
│   │   ├── chat/           # Real-time chat
│   │   ├── qa/             # Q&A (Stack Overflow style)
│   │   └── profile/        # Contributor profiles
│   └── api/                # API routes (BFF)
├── components/             # App-specific components
├── lib/                    # Utilities, API client
├── hooks/                  # React hooks
├── stores/                 # Zustand stores
├── public/                 # Static assets
└── tests/                  # E2E and integration tests
```

## Architecture

See [docs/architecture.md](docs/architecture.md) for system design.

## Development

```bash
npm run dev          # Start dev server
npm run build        # Production build
npm run test         # Unit tests
npm run test:e2e     # Playwright E2E
npm run lint         # ESLint
npm run typecheck    # TypeScript check
```

## Docker

```bash
docker compose up
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Rewards available via EtherBranch for accepted contributions.
