# List recipes
default:
    @just --list

# Run the local server with drafts (http://localhost:1313)
serve:
    hugo server --buildDrafts

# Build the site into public/
build:
    hugo --gc --minify --panicOnWarning

# Create a new post: just new-post "My Post Title"
new-post title:
    #!/usr/bin/env bash
    set -euo pipefail
    slug=$(echo "{{title}}" | tr '[:upper:]' '[:lower:]' | sed -e 's/[^[:alnum:]]/-/g' -e 's/--*/-/g' -e 's/^-//' -e 's/-$//')
    file="_posts/$(date +%Y-%m-%d)-${slug}.md"
    printf -- '---\ntitle: "%s"\ndraft: true\n---\n\n' "{{title}}" > "$file"
    echo "Created $file"

# Wrap markdown at 72 characters
format:
    npx --yes prettier --write "_posts/*.markdown" "_posts/*.md" "content/**/*.md" --no-error-on-unmatched-pattern

# Check markdown formatting
lint:
    npx --yes prettier --check "_posts/*.markdown" "_posts/*.md" "content/**/*.md" --no-error-on-unmatched-pattern
