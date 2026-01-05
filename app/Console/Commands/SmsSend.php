<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;

class SmsSend extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'sms:send {to : Recipient number (88017...)} {message : Message body} {--now : Send synchronously instead of queueing} {--type=text : Message type (text|unicode)} {--json : Output raw JSON}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Send a single SMS (queued by default) using configured SMS driver';

    public function handle()
    {
        $to = $this->argument('to');
        $message = $this->argument('message');
        $type = $this->option('type') ?: 'text';

        $this->info('Preparing SMS to: ' . $to);

        try {
            if ($this->option('now')) {
                $this->info('Sending synchronously via SmsService...');
                $result = app('sms')->send($to, $message, ['type' => $type]);
                if ($this->option('json')) {
                    $this->line(json_encode($result, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE));
                } else {
                    $this->info('Result: ' . (is_scalar($result) ? $result : json_encode($result)));
                }
                return 0;
            }

            \App\Jobs\SendSmsJob::dispatch($to, $message, ['type' => $type]);
            $this->info('Dispatched SendSmsJob (queued) to send message to ' . $to);
            return 0;
        } catch (\Throwable $e) {
            $this->error('Failed to send SMS: ' . $e->getMessage());
            return 1;
        }
    }
}
