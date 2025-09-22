<?php
session_start();
require __DIR__ . '/../db.php';
try { $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION); } catch(Throwable $e){}

function e($v){ return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }

// már be van jelentkezve? dobjuk vissza az app gyökerébe (RELATÍV útvonal!)
if (!empty($_SESSION['user'])) {
  header('Location: ../index.php'); // <-- NINCS kezdő perjel
  exit;
}

$err = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
  $u = trim($_POST['username'] ?? '');
  $p = (string)($_POST['password'] ?? '');

  if ($u === '' || $p === '') {
    $err = 'Add meg a felhasználónevet és jelszót.';
  } else {
    $st = $pdo->prepare("SELECT * FROM users WHERE username = :u LIMIT 1");
    $st->execute([':u' => $u]);
    $user = $st->fetch(PDO::FETCH_ASSOC);

    if ($user && password_verify($p, $user['password_hash'])) {
      // opcionális rehash
      if (password_needs_rehash($user['password_hash'], PASSWORD_DEFAULT)) {
        $new = password_hash($p, PASSWORD_DEFAULT);
        $up = $pdo->prepare("UPDATE users SET password_hash=:h WHERE id=:id");
        $up->execute([':h'=>$new, ':id'=>$user['id']]);
      }

      // session
      $_SESSION['user'] = [
        'id'       => (int)$user['id'],
        'username' => $user['username'],
        'role'     => $user['role'],
      ];

      // opcionális: ha jött next param, menjünk oda (de csak saját útvonalra)
      $next = $_GET['next'] ?? '../index.php';
      if (!preg_match('~^\.\./|^/nyomtato/|^/[^/]*index\.php~', $next)) {
        $next = '../index.php';
      }

      $_SESSION['flash'] = ['msg' => 'Sikeres bejelentkezés.', 'type' => 'success'];
      header('Location: ' . $next); // <-- RELATÍV vagy app-gyökeres URL
      exit;
    } else {
      $err = 'Hibás felhasználónév vagy jelszó.';
    }
  }
}

require __DIR__ . '/../header.php';
?>
<div class="container page-container my-5" style="max-width:480px;">
  <div class="card shadow-sm">
    <div class="card-body p-4">
      <h1 class="h4 mb-3">Bejelentkezés</h1>

      <?php if ($err): ?>
        <div class="alert alert-danger"><?= e($err) ?></div>
      <?php endif; ?>

      <form method="post" novalidate>
        <div class="mb-3">
          <label class="form-label">Felhasználónév</label>
          <input type="text" class="form-control" name="username" autofocus required>
        </div>
        <div class="mb-3">
          <label class="form-label">Jelszó</label>
          <input type="password" class="form-control" name="password" required>
        </div>
        <button class="btn btn-primary w-100">
          <i class="bi bi-box-arrow-in-right me-1"></i> Belépés
        </button>
      </form>
    </div>
  </div>
</div>
<?php require __DIR__ . '/../footer.php'; ?>
