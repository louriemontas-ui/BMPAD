<?php
/**
 * ============================================
 * BMPAD - Réinitialisation du mot de passe admin
 * ⚠️ À SUPPRIMER APRÈS UTILISATION !!!
 * ============================================
 */

// 1. PROTECTION : Exécution locale uniquement
if ($_SERVER['REMOTE_ADDR'] !== '127.0.0.1' && $_SERVER['REMOTE_ADDR'] !== '::1') {
    die("⛔ Accès refusé. Ce script ne peut être exécuté qu'en local.");
}

// 2. BDD (chemin selon votre structure)
require_once __DIR__ . '/includes/db.php';

// 3. CONFIGURATION
$new_username = 'admin';
$new_password = 'Admin2026!';

// 4. GÉNÉRATION DU HASH
$hash = password_hash($new_password, PASSWORD_BCRYPT);

?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Réinitialisation BMPAD</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header bg-success text-white text-center py-3 rounded-top-4">
                        <h3 class="mb-0">🔐 Réinitialisation Admin BMPAD</h3>
                    </div>
                    <div class="card-body p-4">
                        
                        <?php
                        // 5. VÉRIFICATION UTILISATEUR
                        $stmt = $pdo->prepare("SELECT id FROM users WHERE username = ?");
                        $stmt->execute([$new_username]);
                        $user = $stmt->fetch();

                        if ($user) {
                            $stmt = $pdo->prepare("UPDATE users SET password_hash = ? WHERE username = ?");
                            $stmt->execute([$hash, $new_username]);
                            echo '<div class="alert alert-success"><i class="bi bi-check-circle"></i> ✅ Mot de passe mis à jour avec succès !</div>';
                        } else {
                            $stmt = $pdo->prepare("INSERT INTO users (username, password_hash, email, full_name, role) VALUES (?, ?, ?, ?, ?)");
                            $stmt->execute([$new_username, $hash, 'admin@bmpad.bj', 'Administrateur BMPAD', 'super_admin']);
                            echo '<div class="alert alert-success"><i class="bi bi-check-circle"></i> ✅ Utilisateur créé avec succès !</div>';
                        }
                        ?>

                        <div class="bg-light rounded-3 p-3 mb-3">
                            <p class="fw-bold mb-1">📋 Identifiants :</p>
                            <p class="mb-1">👤 <strong>Login :</strong> <?= $new_username ?></p>
                            <p class="mb-0">🔑 <strong>Mot de passe :</strong> <?= $new_password ?></p>
                        </div>

                        <div class="d-grid gap-2">
                            <a href="admin/login.php" class="btn btn-success btn-lg">
                                <i class="bi bi-box-arrow-in-right"></i> Se connecter
                            </a>
                            <a href="index.php" class="btn btn-outline-secondary">
                                <i class="bi bi-house"></i> Retour au site
                            </a>
                        </div>

                        <div class="alert alert-danger mt-3 mb-0">
                            <strong>⚠️ IMPORTANT :</strong> Supprimez ce fichier (<code>reset.php</code>) immédiatement après utilisation !
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>