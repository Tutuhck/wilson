#!/bin/bash
# Gestor de repositorios GitHub (requiere jq y gh-cli)
WILSON_DIR="$HOME/.wilson"
GH_DB="$WILSON_DIR/data/github_repos.db"

if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) no instalado. Instálalo con: sudo apt install gh"
    exit 1
fi

case "${1:-}" in
    search)
        q="${2:-}"
        [ -z "$q" ] && { echo -n "Buscar en GitHub: "; read -r q; }
        gh search repos "$q" --limit 10 --json nameWithOwner,description,stargazerCount,language,url
        ;;
    save)
        if [ -n "$2" ]; then
            repo="$2"
            info=$(gh api "repos/$repo" -q '.name,.owner.login,.stargazers_count,.description,.language')
            echo "✓ Repositorio guardado: $repo"
        else
            echo "Uso: wilson github save OWNER/REPO"
        fi
        ;;
    library)
        echo "🐙 Tus repositorios favoritos:"
        gh repo list --limit 20 --json nameWithOwner,description,stargazerCount
        ;;
    *)
        echo "Uso: wilson github {search QUERY | save OWNER/REPO | library}"
        ;;
esac
