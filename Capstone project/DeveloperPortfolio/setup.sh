#!/bin/bash
# One-command personaliser. Run ONCE inside the cloned DeveloperPortfolio folder:
#   chmod +x setup.sh && ./setup.sh
set -e
cd "$(dirname "$0")"
read -rp "Full name: " NAME
read -rp "Roll number: " ROLL
read -rp "GitHub username: " GHU
read -rp "LinkedIn id (the part after linkedin.com/in/): " LI
read -rp "University name: " UNI
read -rp "Batch (e.g. 2026-2030): " BATCH
read -rp "Email: " MAIL

FILES=$(grep -rlE "YOUR NAME|YOUR_ROLL|YOUR_USERNAME|YOUR_LINKEDIN|YOUR UNIVERSITY|YOUR_BATCH|you@example.com" . --exclude-dir=.git --exclude=setup.sh --exclude=*.pdf --exclude=*.tar.gz || true)
for f in $FILES; do
  sed -i -e "s|YOUR NAME|$NAME|g" -e "s|YOUR_ROLL|$ROLL|g" -e "s|YOUR_USERNAME|$GHU|g" \
         -e "s|YOUR_LINKEDIN|$LI|g" -e "s|YOUR UNIVERSITY|$UNI|g" -e "s|YOUR_BATCH|$BATCH|g" \
         -e "s|you@example.com|$MAIL|g" "$f"
done
chmod +x ShellScripts/*.sh Linux/*.sh API/*.sh API/*.py Portfolio/*.py

echo "== Q1: Linux =="; ./Linux/generate_profile.sh
echo "== Q2: Shell scripts =="
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt && cat ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$(pwd)"   # take screenshot -> Screenshots/backup_demo.png
echo "== Q3: API =="; ./API/fetch_api.sh "$GHU"
echo "== Q4: Resume =="; (cd Portfolio && pip install reportlab --quiet --break-system-packages 2>/dev/null; python3 make_resume.py)
git config user.name "$NAME"; git config user.email "$MAIL"
git add -A && git commit -m "chore: personalise portfolio and generate real outputs" || true
echo
echo "NEXT: add 3 screenshots, then git remote add origin https://github.com/$GHU/DeveloperPortfolio.git && git push -u origin main"
echo "Then enable Settings -> Pages -> main / (root)."
