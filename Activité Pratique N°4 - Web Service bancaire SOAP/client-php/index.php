<?php
declare(strict_types=1);
function h(mixed $value): string { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); }
try {
    $address = getenv('BANQUE_SOAP_ADDRESS') ?: 'http://localhost:8080/BanqueWS';
    $client = new SoapClient($address . '?wsdl', ['exceptions' => true, 'cache_wsdl' => WSDL_CACHE_NONE]);
    $conversion = $client->conversion(['mt' => 100])->return;
    $compte = $client->getCompte()->return;
    $result = $client->getComptes()->return ?? [];
    $comptes = is_array($result) ? $result : [$result];
} catch (Throwable $e) {
    http_response_code(502);
    echo '<p>Erreur SOAP : ' . h($e->getMessage()) . '</p>';
    exit;
}
?>
<!DOCTYPE html>
<html lang="fr">
<head><meta charset="utf-8"><title>Client bancaire SOAP PHP</title>
<style>body{font-family:Arial;margin:32px}table{border-collapse:collapse}th,td{padding:10px;border:1px solid #aaa}</style>
</head>
<body>
<h1>Client bancaire SOAP PHP</h1>
<p>100 EUR = <?= h($conversion) ?> DH</p>
<p>Compte : <?= h($compte->code) ?>, solde <?= h($compte->solde) ?></p>
<table><tr><th>Code</th><th>Solde</th></tr>
<?php foreach ($comptes as $c): ?>
<tr><td><?= h($c->code) ?></td><td><?= h($c->solde) ?></td></tr>
<?php endforeach; ?>
</table></body></html>
