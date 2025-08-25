# Default recipe to display help
default:
    @just --list

# Check project status
status:
    @echo "🔍 Project Status:"
    @echo "Branch: $(git branch --show-current)"
    @echo "Last commit: $(git log -1 --oneline)"
    @echo "Site files: $(find site -name '*.html' | wc -l) HTML files"
    @echo "Content files: $(find contents -name '*.typ' | wc -l) Typst files"

# Clean build artifacts
clean:
    @echo "🧹 Cleaning build artifacts..."
    rm -rf site/.search_index
    rm -f site/search-index.json

# Build the site (placeholder - adjust based on your build tool)
build:
    @echo "🔨 Building site..."
    @echo "Note: Update this command based on your static site generator"
    @ls -la site/

# Serve the site locally for development
serve:
    @echo "🚀 Starting local development server..."
    cd site && python3 -m http.server 8000

# Deploy dry run - validate configuration
deploy-check:
    @echo "🔍 Validating deployment configuration..."
    bunx wrangler deploy --dry-run

# Deploy to Cloudflare Workers
deploy:
    @echo "🚀 Deploying to Cloudflare Workers..."
    bunx wrangler deploy

# Deploy with preview
deploy-preview:
    @echo "🔍 Creating preview deployment..."
    bunx wrangler deploy --env preview

# Watch for changes and rebuild (requires a build tool)
watch:
    @echo "👀 Watching for changes..."
    @echo "Note: Implement file watching based on your build tool"
    
# Git shortcuts
git-status:
    @git status --short

git-add-all:
    @git add .
    @git status --short

# Install dependencies
install:
    @echo "📦 Installing dependencies..."
    @if command -v bun >/dev/null 2>&1; then \
        bun install; \
    elif command -v npm >/dev/null 2>&1; then \
        npm install; \
    else \
        echo "No package manager found (bun/npm)"; \
    fi

# Setup project for first time
setup:
    @echo "🎯 Setting up project..."
    just install
    just check-tools
    @echo "✅ Setup complete!"

# Check tools and dependencies
check-tools:
    @echo "🔧 Checking required tools..."
    @command -v git >/dev/null 2>&1 && echo "✅ git" || echo "❌ git not found"
    @command -v just >/dev/null 2>&1 && echo "✅ just" || echo "❌ just not found"
    @command -v bunx >/dev/null 2>&1 && echo "✅ bun/bunx" || echo "❌ bun/bunx not found"
    @command -v wrangler >/dev/null 2>&1 && echo "✅ wrangler" || echo "❌ wrangler not found (will use bunx)"
    @command -v python3 >/dev/null 2>&1 && echo "✅ python3" || echo "❌ python3 not found"

# Show project info
info:
    @echo "📊 Project Information:"
    @echo "Name: india-hacker"
    @echo "Type: Static site"
    @echo "Deploy: Cloudflare Workers"
    @echo "Content: Typst files in contents/"
    @echo "Output: HTML files in site/"
    @echo ""
    @echo "Available commands:"
    @just --list
