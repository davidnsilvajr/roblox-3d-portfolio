# Deploy no GitHub + Dokploy (Portfólio 3D Interativo)

Esta pasta (`portfolio/`) está **100% autocontida** e pronta para subir no seu GitHub e fazer deploy na sua VPS com **Dokploy**.

## O que vai para o GitHub / Docker
- `index.html` — Portfólio dark-mode com **`<model-viewer>` 3D interativo** (o cliente gira 360°, dá zoom e abre em tela cheia cada modelo!) + tabela de preços em USD + links da sua loja Gumroad.
- `glb/` — Os **8 modelos 3D em `.glb` (glTF Binary)** otimizados para WebGL.
- `renders/` — Os **8 posters/renders 1600×900** (carregam instantaneamente antes do WebGL).
- `Dockerfile` + `nginx.conf` — Servidor `nginx:alpine` já configurado com o MIME type **`model/gltf-binary glb`** e cache/CORS.

*(O `.gitignore` já ignora `blend/` e `fbx/` para o repositório ficar leve; guarde esses arquivos localmente para enviar aos clientes quando fecharem um job!)*

---

## Passo a Passo (GitHub → Dokploy)

### 1. Subir a pasta `portfolio/` para um repositório no GitHub
```powershell
cd "C:\Users\David Jr\Desktop\Roblox Master\roblox-items\roblox-items\portfolio"
git init
git add .
git commit -m "feat: interactive 3D Roblox portfolio"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/SEU_REPO_PORTFOLIO.git
git push -u origin main
```

### 2. Criar a aplicação no Dokploy (VPS)
1. No painel do **Dokploy**, clique em **Create Project → Add Service → Application**.
2. Em **Provider**, selecione **GitHub** e escolha seu repositório + branch `main`.
3. Em **Build Type**, selecione **Dockerfile** (Build Path: `./`, Dockerfile Path: `Dockerfile`).
4. Clique em **Deploy**.
5. Em **Domains**, adicione seu domínio/subdomínio (ex.: `portfolio.seudominio.com`), porta **`80`** e ative **HTTPS (Let's Encrypt)**.

Pronto! Seu portfólio 3D interativo estará no ar para colar no **Roblox Talent Hub, HiddenDevs, RoDevs, Fiverr e TikTok**!
