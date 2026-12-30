> [!NOTE]
> **Send changes as a pull request on GitHub.** We review and merge on Flokicoin's own git server, and a member brings
> your pull request there for you, with your name on it. How it works: [CONTRIBUTING.md](CONTRIBUTING.md).
> To clone it: `git clone https://github.com/flokiorg/flokiorg-web`

**Flokicoin.org**

Online resources for the Flokicoin community.

**Requirements**
- Node.js 18+
- Yarn 4 (preferred) or npm

**Install**
```bash
git clone https://github.com/flokiorg/flokiorg-web
cd flokiorg-web
yarn install 
```

**Develop**
```bash
yarn dev
```
Open http://localhost:3000

**Build (static export)**
```bash
yarn build
```
Output: `out/` (configured via `next.config.js`).

The Dockerfile builds under `/build` and exports `out/` to `/assets` in a scratch
image. A tagged release supplies these plain files to Cloudflare; the deployment
is declared in `org-flokicoin` at `deploy/flokiorg-web/`.

**Preview static build**
```bash
yarn serve
```

**Lint**
```bash
yarn lint
```

**Translations**
- Edit `src/constants/translations/en.json` then mirror keys/links in `cn.json` and `ru.json`.

**Contributing**
- PRs welcome. Please keep changes small and focused.

**License**
- MIT
