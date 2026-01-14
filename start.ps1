# 🚀 DÉMARRAGE RAPIDE - 30 SECONDES

Write-Host ""
Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "   🎯 PROJET DEVOPS - DÉMARRAGE RAPIDE" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "Bienvenue dans votre projet DevOps!" -ForegroundColor White
Write-Host ""
Write-Host "Ce projet contient:" -ForegroundColor Yellow
Write-Host "  ✅ Une API REST Flask fonctionnelle" -ForegroundColor Green
Write-Host "  ✅ Tests automatisés (pytest)" -ForegroundColor Green
Write-Host "  ✅ Configuration Docker complète" -ForegroundColor Green
Write-Host "  ✅ Configuration Kubernetes complète" -ForegroundColor Green
Write-Host "  ✅ Pipeline CI/CD GitHub Actions" -ForegroundColor Green
Write-Host "  ✅ Documentation exhaustive" -ForegroundColor Green
Write-Host ""
Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "📝 TROIS OPTIONS POUR CONTINUER:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  1️⃣  MENU INTERACTIF (Recommandé)" -ForegroundColor White
Write-Host "      Tapez: .\menu.ps1" -ForegroundColor Cyan
Write-Host "      → Menu avec toutes les options disponibles" -ForegroundColor Gray
Write-Host ""
Write-Host "  2️⃣  LIRE LA DOCUMENTATION" -ForegroundColor White
Write-Host "      Ouvrez: START_ICI.md ou INSTRUCTIONS_GITHUB.md" -ForegroundColor Cyan
Write-Host "      → Guide détaillé étape par étape" -ForegroundColor Gray
Write-Host ""
Write-Host "  3️⃣  TEST RAPIDE (2 minutes)" -ForegroundColor White
Write-Host "      Tapez les commandes suivantes:" -ForegroundColor Cyan
Write-Host ""
Write-Host "      .\venv\Scripts\Activate.ps1" -ForegroundColor Yellow
Write-Host "      pytest test_app.py -v" -ForegroundColor Yellow
Write-Host ""
Write-Host "      → Teste l'application immédiatement" -ForegroundColor Gray
Write-Host ""
Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "💡 CONSEIL: Commencez par le menu interactif!" -ForegroundColor Green
Write-Host "   Il vous guidera à travers toutes les étapes." -ForegroundColor White
Write-Host ""
Write-Host "📚 Tous les fichiers sont documentés et commentés." -ForegroundColor Yellow
Write-Host ""
Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Proposer de lancer le menu
Write-Host "Voulez-vous lancer le menu interactif maintenant? (O/N): " -NoNewline -ForegroundColor Yellow
$response = Read-Host

if ($response -eq "O" -or $response -eq "o" -or $response -eq "oui" -or $response -eq "") {
    Write-Host ""
    Write-Host "🚀 Lancement du menu..." -ForegroundColor Green
    Start-Sleep -Seconds 1
    .\menu.ps1
} else {
    Write-Host ""
    Write-Host "👍 D'accord! Vous pouvez lancer le menu plus tard avec:" -ForegroundColor Cyan
    Write-Host "   .\menu.ps1" -ForegroundColor White
    Write-Host ""
    Write-Host "Bonne continuation! 🚀" -ForegroundColor Green
    Write-Host ""
}
