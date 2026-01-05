<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class SmsService
{
    protected $config;

    public function __construct()
    {
        $this->config = config('sms');
    }

    /**
     * Send an SMS message.
     *
     * @param string $to E.164 phone number or provider-expected format
     * @param string $message
     * @param array $options Optional driver-specific options
     * @return array|bool Returns response array on success or false on failure
     */
    public function send(string $to, string $message, array $options = [])
    {
        $driver = $this->config['driver'] ?? 'twilio';

        try {
            if ($driver === 'elitbuzz') {
                return $this->sendViaElitbuzz($to, $message, $options);
            }

            if ($driver === 'twilio') {
                return $this->sendViaTwilio($to, $message, $options);
            }

            if ($driver === 'http') {
                return $this->sendViaHttpGateway($to, $message, $options);
            }

            Log::warning("SmsService: Unknown driver [{$driver}] configured.");
            return false;
        } catch (\Exception $e) {
            Log::error('SmsService send error: ' . $e->getMessage(), ['exception' => $e]);
            return false;
        }
    }

    /**
     * Send via Elitbuzz (their HTTP API)
     * Accepts a single number or many numbers separated with '+' (e.g. 88017...+88018...)
     */
    protected function sendViaElitbuzz(string $to, string $message, array $options = [])
    {
        $cfg = $this->config['elitbuzz'] ?? [];
        $apiKey = $cfg['api_key'] ?? null;
        $sender = $cfg['senderid'] ?? null;
        $base = rtrim($cfg['base_url'] ?? 'https://msg.elitbuzz-bd.com', '/');
        $chunk = (int) ($cfg['chunk'] ?? 100);

        if (! $apiKey) {
            Log::warning('SmsService: Elitbuzz API key not configured.');
            return false;
        }

        // Accept arrays or plus-delimited numbers
        $numbers = [];
        if (is_array($to)) {
            $numbers = $to;
        } else {
            // split on + and also accept commas
            $numbers = preg_split('/[+,]/', $to, -1, PREG_SPLIT_NO_EMPTY);
        }

        // Trim and normalize numbers (simple) - remove spaces
        $numbers = array_map(function ($n) { return trim($n); }, $numbers);

        // Chunk numbers per provider limit
        $chunks = array_chunk($numbers, max(1, $chunk));
        $results = [];

        foreach ($chunks as $c) {
            $contacts = implode('+', $c);
            // Build URL
            $url = $base . '/smsapi';
            $params = [
                'api_key' => $apiKey,
                'type' => $options['type'] ?? 'text',
                'contacts' => $contacts,
                'senderid' => $sender ?? ($options['senderid'] ?? ''),
                'msg' => $message,
            ];

            // If label provided
            if (! empty($options['label'])) {
                $params['label'] = $options['label'];
            }

            // Send GET request (their API doc shows GET with query string)
            $response = Http::get($url, $params);

            if ($response->successful()) {
                $results[] = $response->json() ?: $response->body();
            } else {
                Log::error('SmsService Elitbuzz error: ' . $response->body(), ['status' => $response->status(), 'params' => $params]);
                $results[] = ['error' => $response->body(), 'status' => $response->status()];
            }
        }

        return $results;
    }

    /**
     * Get Elitbuzz credit balance
     */
    public function elitbuzzBalance()
    {
        $cfg = $this->config['elitbuzz'] ?? [];
        $apiKey = $cfg['api_key'] ?? null;
        $base = rtrim($cfg['base_url'] ?? 'https://msg.elitbuzz-bd.com', '/');
        if (! $apiKey) {
            Log::warning('SmsService: Elitbuzz API key not configured.');
            return false;
        }

        $url = $base . '/miscapi/' . $apiKey . '/getBalance';
        $response = Http::get($url);

        if ($response->successful()) {
            return $response->json() ?: $response->body();
        }

        Log::error('SmsService Elitbuzz balance error: ' . $response->body());
        return false;
    }

    /**
     * Get DLR list (all)
     */
    public function elitbuzzGetDlrAll()
    {
        $cfg = $this->config['elitbuzz'] ?? [];
        $apiKey = $cfg['api_key'] ?? null;
        $base = rtrim($cfg['base_url'] ?? 'https://msg.elitbuzz-bd.com', '/');
        if (! $apiKey) {
            Log::warning('SmsService: Elitbuzz API key not configured.');
            return false;
        }

        $url = $base . '/miscapi/' . $apiKey . '/getDLR/getAll';
        $response = Http::get($url);

        if ($response->successful()) {
            return $response->json() ?: $response->body();
        }

        Log::error('SmsService Elitbuzz DLR(all) error: ' . $response->body());
        return false;
    }

    /**
     * Get DLR for a specific SMS shoot id
     */
    public function elitbuzzGetDlrByShootId($shootId)
    {
        $cfg = $this->config['elitbuzz'] ?? [];
        $apiKey = $cfg['api_key'] ?? null;
        $base = rtrim($cfg['base_url'] ?? 'https://msg.elitbuzz-bd.com', '/');
        if (! $apiKey) {
            Log::warning('SmsService: Elitbuzz API key not configured.');
            return false;
        }

        $url = $base . '/miscapi/' . $apiKey . '/getDLR/' . $shootId;
        $response = Http::get($url);

        if ($response->successful()) {
            return $response->json() ?: $response->body();
        }

        Log::error('SmsService Elitbuzz DLR(shoot) error: ' . $response->body());
        return false;
    }

    /**
     * Get unread replies (inbox)
     */
    public function elitbuzzGetUnreadReplies()
    {
        $cfg = $this->config['elitbuzz'] ?? [];
        $apiKey = $cfg['api_key'] ?? null;
        $base = rtrim($cfg['base_url'] ?? 'https://msg.elitbuzz-bd.com', '/');
        if (! $apiKey) {
            Log::warning('SmsService: Elitbuzz API key not configured.');
            return false;
        }

        $url = $base . '/miscapi/' . $apiKey . '/getUnreadReplies';
        $response = Http::get($url);

        if ($response->successful()) {
            return $response->json() ?: $response->body();
        }

        Log::error('SmsService Elitbuzz unread replies error: ' . $response->body());
        return false;
    }

    protected function sendViaTwilio(string $to, string $message, array $options = [])
    {
        $sid = $this->config['twilio']['sid'] ?? null;
        $token = $this->config['twilio']['token'] ?? null;
        $from = $this->config['twilio']['from'] ?? null;

        if (! $sid || ! $token || ! $from) {
            Log::warning('SmsService: Twilio credentials not configured.');
            return false;
        }

        $url = "https://api.twilio.com/2010-04-01/Accounts/{$sid}/Messages.json";

        $response = Http::withBasicAuth($sid, $token)
            ->asForm()
            ->post($url, [
                'From' => $from,
                'To' => $to,
                'Body' => $message,
            ]);

        if ($response->successful()) {
            return $response->json();
        }

        Log::error('SmsService Twilio error: ' . $response->body());
        return false;
    }

    protected function sendViaHttpGateway(string $to, string $message, array $options = [])
    {
        $http = $this->config['http'] ?? [];
        $url = $http['url'] ?? null;
        $method = strtoupper($http['method'] ?? 'GET');

        if (! $url) {
            Log::warning('SmsService: HTTP gateway URL not configured.');
            return false;
        }

        // Prepare params: replace {to} and {message}
        $params = $http['params'] ?? [];
        $payload = [];
        foreach ($params as $k => $v) {
            $val = str_replace(['{to}', '{message}'], [$to, $message], $v);
            $payload[$k] = $val;
        }

        $client = Http::withOptions([]);

        if (! empty($http['auth']['username']) || ! empty($http['auth']['password'])) {
            $client = $client->withBasicAuth($http['auth']['username'] ?? '', $http['auth']['password'] ?? '');
        }

        if ($method === 'GET') {
            $response = $client->get($url, $payload);
        } else {
            $response = $client->post($url, $payload);
        }

        if ($response->successful()) {
            return $response->json() ?: $response->body();
        }

        Log::error('SmsService HTTP gateway error: ' . $response->body());
        return false;
    }
}
