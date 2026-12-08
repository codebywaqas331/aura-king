# FR-KING AURA

## Development

Prefer working locally? You need Node.js and npm — [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating).

```sh
git clone <this-repository-url>
cd <repository-name>
npm i
npm run dev
```

## Built with

- TanStack Start
- TypeScript
- React
- Tailwind CSS

## Hostinger deployment

This application requires **Hostinger VPS / Cloud Startup with Node.js**, not ordinary shared hosting. Shared hosting cannot run the SSR server and `/api/public/*` routes.

### VPS requirements

- Ubuntu or Hostinger-supported Linux Node.js runtime
- Node.js 22 LTS
- npm
- MySQL database with the [database SQL](/database.sql) applied
- Environment variables configured in Hostinger's Node.js application panel

### Build and start

Upload the repository and run:

```sh
npm ci
npm run build
npm run start
```

Configure these Node.js application values:

- Build command: `npm run build`
- Hostinger command if fixed to `npm run dev`: the `dev` script now runs the production build and exits
- Output directory: `build`
- Startup command: `npm run start`
- Port: use the `PORT` value supplied by Hostinger
- Root: repository directory
- Environment variables: copy [.env.example](/.env.example) and replace every placeholder

The production server build is generated in `.output/`, with entry `.output/server/index.mjs`. The build script mirrors the generated output into `build/` for Hostinger's configured output directory. Set Hostinger's output directory to `build`; this setting is managed by Hostinger and is not stored in this repository.

Verify deployment:

```sh
curl https://your-domain/api/public/health
```

The expected response is JSON containing `"status":"online"`.
