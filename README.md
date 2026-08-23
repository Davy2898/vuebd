# VueBD

Vue 3 + Vite pharmacy application with Supabase authentication. It can run locally with Node.js or as a production-ready Docker container.

## Prerequisites

- Node.js 22.18+ (only for running outside Docker)
- [Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/) with the **Linux containers** engine running (for Docker)
- A Supabase project

## Configure Supabase

Create a `.env` file in the repository root. Do not commit it.

```env
VITE_SUPABASE_URL=https://your-project-ref.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-public-key
VITE_APP_URL=http://localhost:8080
```

`VITE_*` values are bundled into a frontend application at build time. Only put public Supabase values here; never add a service-role key or any other secret.

## Run without Docker

```sh
npm install
npm run dev
```

Vite prints the local URL (normally `http://localhost:5173`).

## Run with Docker

From the repository root, after creating `.env`:

```powershell
# Build and start in the background
 docker compose up --build -d

# Follow container logs (optional)
 docker compose logs -f
```

Open [http://localhost:8080](http://localhost:8080). Stop it with:

```powershell
docker compose down
```

The image uses a multi-stage build: Node builds the Vite bundle, then Nginx serves only the generated static files. Vue Router fallback is configured so direct links continue to work.

### Build/run without Compose

Pass frontend settings as build arguments (Vite needs them while building):

```powershell
docker build `
  --build-arg VITE_SUPABASE_URL="https://your-project-ref.supabase.co" `
  --build-arg VITE_SUPABASE_ANON_KEY="your-anon-public-key" `
  --build-arg VITE_APP_URL="http://localhost:8080" `
  -t vuebd .
docker run --rm -p 8080:80 vuebd
```

## Fix the `dockerDesktopLinuxEngine/_ping` 500 error on Windows

That error happens **before Docker reads this project or the Dockerfile**. The Docker command line cannot reach Docker Desktop's Linux engine, so changing application code will not fix it.

1. Fully quit Docker Desktop (right-click its tray icon → **Quit Docker Desktop**), then open it again and wait until it says **Engine running**.
2. Open PowerShell and verify the engine is reachable:

   ```powershell
   docker version
   docker context ls
   docker context use desktop-linux
   docker info
   ```

   Both **Client** and **Server** sections must appear in `docker version`. If `desktop-linux` is not listed, select **Linux containers** from Docker Desktop's tray menu, then restart Docker Desktop.
3. If Docker Desktop still fails, run PowerShell **as Administrator**:

   ```powershell
   wsl --status
   wsl --update
   wsl --shutdown
   ```

   Restart Docker Desktop after those commands. Ensure Windows features **Windows Subsystem for Linux** and **Virtual Machine Platform** are enabled, and update Docker Desktop to the current release.
4. If `docker info` continues to return the same 500 error, Docker Desktop's internal Linux VM is unhealthy. In Docker Desktop, use **Troubleshoot → Restart Docker Desktop**. As a last resort, use **Troubleshoot → Reset to factory defaults** (this removes local Docker images, containers, and volumes).

Once `docker info` works, return to this project directory and run `docker compose up --build -d`.

## Production build without Docker

```sh
npm run build
```

The generated files are written to `dist/`.
