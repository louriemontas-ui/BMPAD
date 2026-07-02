<?php
// install.php - Installation rapide
require_once __DIR__ . '/public/includes/db.php';

$message = '';
$error = '';

// Vérifier si des utilisateurs existent
$count = $pdo->query("SELECT COUNT(*) FROM users")->fetchColumn();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username'] ?? 'admin');
    $password = trim($_POST['password'] ?? '');
    $email = trim($_POST['email'] ?? 'admin@bmpad.bj');
    
    if (strlen($password) < 6) {
        $error = "Le mot de passe doit faire au moins 6 caractères.";
    } else {
        $hash = password_hash($password, PASSWORD_BCRYPT);
        
        if ($count > 0) {
            $stmt = $pdo->prepare("UPDATE users SET password_hash = ?, email = ? WHERE username = ?");
            $stmt->execute([$hash, $email, $username]);
        } else {
            $stmt = $pdo->prepare("INSERT INTO users (username, password_hash, email, full_name, role) VALUES (?, ?, ?, ?, 'admin')");
            $stmt->execute([$username, $hash, $email, 'Administrateur BMPAD']);
        }
        
        $message = "✅ Compte admin configuré avec succès !<br>
                    <strong>Identifiant :</strong> $username<br>
                    <strong>Mot de passe :</strong> $password<br>
                    <a href='admin/login.php'>👉 Se connecter</a>";
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Installation BMPAD</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header bg-success text-white text-center py-3 rounded-top-4">
                        <h3 class="mb-0">⚙️ Configuration Admin BMPAD</h3>
                    </div>
                    <div class="card-body p-4">
                        <?php if ($message): ?>
                            <div class="alert alert-success"><?php echo $message; ?></div>
                        <?php endif; ?>
                        <?php if ($error): ?>
                            <div class="alert alert-danger"><?php echo $error; ?></div>
                        <?php endif; ?>
                        
                        <form method="post">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Identifiant</label>
                                <input type="text" name="username" class="form-control" value="admin" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Nouveau mot de passe</label>
                                <input type="text" name="password" class="form-control" placeholder="Minimum 6 caractères" required>
                                <small class="text-muted">Choisissez un mot de passe simple pour commencer</small>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Email</label>
                                <input type="email" name="email" class="form-control" value="admin@bmpad.bj">
                            </div>
                            <button type="submit" class="btn btn-success w-100 py-2 fw-bold">
                                🔐 Enregistrer le compte admin
                            </button>
                        </form>
                    </div>
                    <div class="card-footer bg-light text-center py-3 rounded-bottom-4">
                        <small class="text-muted">⚠️ Supprimez ce fichier après configuration</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>