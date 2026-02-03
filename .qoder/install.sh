#!/usr/bin/env bash
# Quick Install Script for Superpowers in Qoder
# This script can be run from any project to install Superpowers

set -euo pipefail

echo "🚀 Superpowers Quick Install for Qoder"
echo "========================================"
echo ""

# Detect installation type
if [ -f "$(dirname "$0")/setup-skills.sh" ]; then
    # We're in the superpowers repo
    INSTALL_TYPE="local"
    SUPERPOWERS_DIR="$(cd "$(dirname "$0")/.." && pwd)"
    echo "📦 Installing from local Superpowers repository"
else
    # We're in a different project
    INSTALL_TYPE="global"
    SUPERPOWERS_DIR="$HOME/.qoder/superpowers"
    echo "🌍 Installing from global location: ${SUPERPOWERS_DIR}"
fi

echo ""

# Check if Superpowers is already cloned
if [ "$INSTALL_TYPE" = "global" ]; then
    if [ ! -d "$SUPERPOWERS_DIR" ]; then
        echo "📥 Cloning Superpowers repository..."
        git clone https://github.com/obra/superpowers.git "$SUPERPOWERS_DIR"
        echo "✅ Repository cloned successfully"
    else
        echo "✅ Superpowers repository already exists"
        echo "   Run 'cd ~/.qoder/superpowers && git pull' to update"
    fi
    echo ""
fi

# Ask user for installation scope
echo "📍 Installation scope:"
echo "  1) Project-level (current project only)"
echo "  2) User-level (all projects)"
echo ""
read -p "Choose [1 or 2]: " scope_choice

case "$scope_choice" in
    1)
        SKILLS_DIR=".qoder/skills"
        RULES_DIR=".qoder/rules"
        SCOPE="project"
        echo ""
        echo "📂 Installing to current project"
        ;;
    2)
        SKILLS_DIR="$HOME/.qoder/skills"
        RULES_DIR="$HOME/.qoder/rules"
        SCOPE="user"
        echo ""
        echo "🏠 Installing to user directory (all projects)"
        ;;
    *)
        echo "❌ Invalid choice. Exiting."
        exit 1
        ;;
esac

echo ""

# Create directories
mkdir -p "$SKILLS_DIR"
mkdir -p "$RULES_DIR"

# Link skills
echo "🔗 Creating skill symlinks..."
skill_count=0
for skill_dir in "$SUPERPOWERS_DIR/skills"/*; do
    if [ -d "$skill_dir" ]; then
        skill_name=$(basename "$skill_dir")
        skill_file="$skill_dir/SKILL.md"
        
        if [ -f "$skill_file" ]; then
            target_dir="$SKILLS_DIR/$skill_name"
            
            # Remove existing link/directory
            if [ -L "$target_dir" ] || [ -d "$target_dir" ]; then
                rm -rf "$target_dir"
            fi
            
            # Create symlink
            ln -s "$skill_dir" "$target_dir"
            echo "  ✓ $skill_name"
            ((skill_count++))
        fi
    fi
done

echo ""
echo "✅ Linked $skill_count skills"

# Copy rules (if user-level or if rules don't exist)
echo ""
echo "📋 Setting up rules..."
rules_file="$RULES_DIR/superpowers-core.md"

if [ -f "$SUPERPOWERS_DIR/.qoder/rules/superpowers-core.md" ]; then
    if [ ! -f "$rules_file" ] || [ "$SCOPE" = "user" ]; then
        cp "$SUPERPOWERS_DIR/.qoder/rules/superpowers-core.md" "$rules_file"
        echo "✅ Rules file installed"
    else
        echo "ℹ️  Rules file already exists (not overwriting)"
    fi
fi

echo ""
echo "════════════════════════════════════════"
echo "✨ Installation Complete!"
echo "════════════════════════════════════════"
echo ""
echo "📝 Next Steps:"
echo ""
echo "  1. Restart Qoder IDE"
echo "  2. In Qoder Settings → Rules, set 'superpowers-core' as 'Always Apply'"
echo "  3. Type '/' in chat to see all available skills"
echo ""
echo "🎯 Example Usage:"
echo ""
echo "  Automatic: 'I want to add a login feature'"
echo "  Manual:    '/brainstorming'"
echo ""
echo "💡 Tips:"
echo ""
echo "  • Skills trigger automatically based on context"
echo "  • Use / to see all available skills"
echo "  • Start creative work with /brainstorming"
echo "  • Fix bugs with /systematic-debugging"
echo "  • Write code with /test-driven-development"
echo ""
echo "📚 Documentation: https://github.com/obra/superpowers"
echo ""
