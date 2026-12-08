# Welcome to your Lovable project

This project was built with [Lovable](https://lovable.dev).

## Build with Lovable

Open your project in the [Lovable editor](https://lovable.dev) and keep building.

- **Ship faster**: describe what you want to build and Lovable handles the code.
- **Stay in sync**: connect the project to GitHub and every change made in Lovable is committed straight to your repository.
- **Full ownership**: this code is yours. Push to your repository and your changes sync back into Lovable, ready for your next prompt.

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
- Supabase project with the [database SQL](/database.sql) applied
- Environment variables configured in Hostinger's Node.js application panel

### Build and start

Upload the repository and run:

```sh
npm ci
npm run build:hostinger
npm run start
```

Configure these Node.js application values:

- Startup command: `npm run start`
- Port: use the `PORT` value supplied by Hostinger
- Root: repository directory
- Environment variables: copy [.env.example](/.env.example) and replace every placeholder

The production build is generated in `.output/`. The server entry is `.output/server/index.mjs`.

Verify deployment:

```sh
curl https://your-domain/api/public/health
```

The expected response is JSON containing `"status":"online"`.
