#!/usr/bin/env bash
# Setup Superpowers Skills for Qoder
# This script creates symlinks from skills/ to .qoder/skills/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
QODER_SKILLS_DIR="${SCRIPT_DIR}/skills"
SOURCE_SKILLS_DIR="${PROJECT_ROOT}/skills"

echo "🚀 Setting up Superpowers Skills for Qoder..."
echo "Source: ${SOURCE_SKILLS_DIR}"
echo "Target: ${QODER_SKILLS_DIR}"
echo ""

# Create .qoder/skills directory if it doesn't exist
mkdir -p "${QODER_SKILLS_DIR}"

# Counter for created symlinks
count=0

# Iterate through all skill directories
for skill_dir in "${SOURCE_SKILLS_DIR}"/*; do
    if [ -d "${skill_dir}" ]; then
        skill_name=$(basename "${skill_dir}")
        skill_file="${skill_dir}/SKILL.md"
        
        # Check if SKILL.md exists
        if [ -f "${skill_file}" ]; then
            target_dir="${QODER_SKILLS_DIR}/${skill_name}"
            
            # Remove existing symlink or directory
            if [ -L "${target_dir}" ] || [ -d "${target_dir}" ]; then
                rm -rf "${target_dir}"
            fi
            
            # Create symlink
            ln -s "${skill_dir}" "${target_dir}"
            echo "✓ Linked: ${skill_name}"
            ((count++))
        fi
    fi
done

echo ""
echo "✅ Successfully linked ${count} skills!"
echo ""
echo "📝 Next steps:"
echo "  1. Restart Qoder IDE"
echo "  2. Type '/' in chat to see available skills"
echo "  3. Use skills like: /brainstorming, /test-driven-development, etc."
echo ""
echo "💡 Skills can be triggered automatically when you describe your needs,"
echo "   or manually using /skill-name format."
