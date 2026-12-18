<?php

//php -S 0.0.0.0:8000 index.php

declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

usleep(random_int(600_000, 900_000));

function respond(int $status, array $payload): never
{
    http_response_code($status);
    echo json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function getBearerToken(): ?string
{
    $header = $_SERVER['HTTP_AUTHORIZATION']
        ?? $_SERVER['REDIRECT_HTTP_AUTHORIZATION']
        ?? null;

    if ($header === null && function_exists('getallheaders')) {
        $headers = array_change_key_case(getallheaders(), CASE_LOWER);
        $header = $headers['authorization'] ?? null;
    }

    if (is_string($header) && preg_match('/^Bearer\s+(.+)$/i', trim($header), $matches)) {
        return trim($matches[1]);
    }

    return null;
}

function requireAuth(): void
{
    if (getBearerToken() === null) {
        respond(401, ['message' => 'Сессия истекла. Пожалуйста, войдите снова.']);
    }
}

$method = strtoupper($_SERVER['REQUEST_METHOD'] ?? 'GET');
$path = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';
$path = preg_replace('#^/v1(?=/|$)#', '', $path) ?: '/';
$path = rtrim($path, '/') ?: '/';

if (isset($_GET['fail']) && $_GET['fail'] === '1') {
    respond(500, ['message' => 'Внутренняя ошибка сервера. Попробуйте позже.']);
}

if ($method === 'POST' && $path === '/auth/login') {
    $raw = file_get_contents('php://input') ?: '';
    $body = json_decode($raw, true);
    if (!is_array($body)) {
        $body = [];
    }

    $email = strtolower(trim((string) ($body['email'] ?? '')));
    $password = (string) ($body['password'] ?? '');

    if ($email === 'error@soundwave.media') {
        respond(500, ['message' => 'Внутренняя ошибка сервера. Попробуйте позже.']);
    }

    if ($email === 'artist@soundwave.media' && $password === '123456') {
        respond(200, [
            'token' => 'sw_demo_token_9f8a7b6c5d4e3f2a1b0c',
            'user' => [
                'id' => 'usr_artist_01',
                'name' => 'Алексей Волков',
                'artistName' => 'VOLKOV',
                'email' => 'artist@soundwave.media',
            ],
        ]);
    }

    respond(401, ['message' => 'Неверный email или пароль']);
}

if ($method === 'POST' && $path === '/auth/logout') {
    respond(200, ['status' => 'ok']);
}

if ($method === 'GET' && $path === '/dashboard') {
    requireAuth();

    respond(200, [
        'userName' => 'Алексей Волков',
        'releasesCount' => 34,
        'totalStreams' => 3782650,
        'balance' => 64438.75,
        'currency' => 'USD',
        'updates' => [
            [
                'id' => 'upd_01',
                'type' => 'approved',
                'title' => 'Релиз прошёл модерацию',
                'description' => 'Сингл «Ночной горизонт» одобрен и доставлен на Spotify, Apple Music и Яндекс Музыку.',
                'createdAt' => '2026-12-16T14:20:00Z',
            ],
            [
                'id' => 'upd_02',
                'type' => 'royalty',
                'title' => 'Начислены роялти за ноябрь',
                'description' => 'На баланс поступило $412,30 по отчётам стриминговых площадок.',
                'createdAt' => '2026-12-14T09:15:00Z',
            ],
            [
                'id' => 'upd_03',
                'type' => 'rejected',
                'title' => 'Обложка требует доработки',
                'description' => 'Релиз «Эхо мегаполиса» отклонён: на обложке обнаружен посторонний логотип.',
                'createdAt' => '2026-12-11T17:45:00Z',
            ],
            [
                'id' => 'upd_04',
                'type' => 'milestone',
                'title' => 'Новый рубеж прослушиваний',
                'description' => 'Альбом «Северный ветер» преодолел отметку в 500 000 прослушиваний.',
                'createdAt' => '2026-12-08T12:00:00Z',
            ],
            [
                'id' => 'upd_05',
                'type' => 'moderation',
                'title' => 'Релиз отправлен на проверку',
                'description' => 'EP «Зимние огни» принят в очередь модерации. Среднее время проверки — до 48 часов.',
                'createdAt' => '2026-12-05T19:30:00Z',
            ],
        ],
    ]);
}

if ($method === 'GET' && $path === '/releases') {
    requireAuth();

    respond(200, [
        'items' => [
            [
                'id' => 'rel_01',
                'title' => 'Ночной горизонт',
                'artistName' => 'VOLKOV',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_horizon/300/300',
                'releaseDate' => '2026-12-15T00:00:00Z',
                'status' => 'published',
            ],
            [
                'id' => 'rel_02',
                'title' => 'Зимние огни (EP)',
                'artistName' => 'VOLKOV & Mira',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_winter/300/300',
                'releaseDate' => '2026-12-24T00:00:00Z',
                'status' => 'moderation',
            ],
            [
                'id' => 'rel_03',
                'title' => 'Эхо мегаполиса',
                'artistName' => 'VOLKOV',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_metro/300/300',
                'releaseDate' => '2026-12-10T00:00:00Z',
                'status' => 'rejected',
            ],
            [
                'id' => 'rel_04',
                'title' => 'Северный ветер',
                'artistName' => 'VOLKOV',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_north/300/300',
                'releaseDate' => '2026-10-18T00:00:00Z',
                'status' => 'published',
            ],
            [
                'id' => 'rel_05',
                'title' => 'Неоновый пульс',
                'artistName' => 'VOLKOV feat. Kora',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_neon/300/300',
                'releaseDate' => '2027-01-09T00:00:00Z',
                'status' => 'moderation',
            ],
            [
                'id' => 'rel_06',
                'title' => 'Тишина перед рассветом',
                'artistName' => 'VOLKOV',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_dawn/300/300',
                'releaseDate' => '2026-08-22T00:00:00Z',
                'status' => 'published',
            ],
            [
                'id' => 'rel_07',
                'title' => 'Аналоговые сны (Remix)',
                'artistName' => 'VOLKOV x Nord',
                'coverUrl' => 'https://picsum.photos/seed/soundwave_analog/300/300',
                'releaseDate' => '2026-11-03T00:00:00Z',
                'status' => 'rejected',
            ],
        ],
    ]);
}

respond(404, ['message' => 'Запрашиваемый ресурс не найден.']);