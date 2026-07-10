# Architecture — oldwest-web

## Overview

Next.js application serving as the primary OldWest user interface. Uses a Backend-for-Frontend (BFF) pattern for API aggregation.

## System Diagram

```mermaid
graph TB
    subgraph Client
        B[Browser]
        M[Mobile WebView]
    end

    subgraph oldwest-web
        NX[Next.js App Router]
        BFF[API Routes / BFF]
        WS[WebSocket Client]
    end

    subgraph Backend
        API[oldwest-api]
        SEARCH[oldwest-search]
        MEDIA[oldwest-media]
    end

    subgraph External
        EB[EtherBranch]
        GH[GitHub OAuth]
    end

    B --> NX
    M --> NX
    NX --> BFF
    BFF --> API
    BFF --> SEARCH
    NX --> WS
    WS --> API
    NX --> EB
    NX --> GH
```

## Key Modules

### Authentication

- GitHub OAuth for developer identity
- OldWest session (JWT in httpOnly cookie)
- EtherBranch OAuth for wallet linking
- Session refresh via API

### Communities

Reddit-inspired community structure:
- Communities (suboldwests)
- Posts (text, link, media)
- Comments (threaded)
- Voting (up/down)
- Moderation tools

### Real-time Chat

Discord-inspired:
- Channels and DMs
- WebSocket via oldwest-api
- Typing indicators, read receipts
- Voice/video (v1.0+)

### Contributor Profiles

- GitHub activity sync
- Reputation and badges
- Reward history (EtherBranch receipts)
- Contribution graph

## Performance Targets

| Metric | Target |
|--------|--------|
| LCP | < 2.5s |
| FID | < 100ms |
| CLS | < 0.1 |
| TTI | < 3.5s |

## Security

- CSP headers enforced
- CSRF protection on mutations
- XSS sanitization (DOMPurify)
- Rate limiting via API gateway

## Deployment

- **Development:** `npm run dev`
- **Staging:** Kubernetes via oldwest-helm
- **Production:** Multi-region CDN + Kubernetes

See [oldwest-kubernetes](https://github.com/oldwest/oldwest-kubernetes).
