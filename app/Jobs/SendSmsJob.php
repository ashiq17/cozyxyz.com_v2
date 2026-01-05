<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Log;

class SendSmsJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $to;
    public $message;
    public $options;

    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct(string $to, string $message, array $options = [])
    {
        $this->to = $to;
        $this->message = $message;
        $this->options = $options;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle()
    {
        try {
            $sms = app('sms');
            $response = $sms->send($this->to, $this->message, $this->options);
            Log::info('SendSmsJob dispatched', ['to' => $this->to, 'response' => $response]);
        } catch (\Throwable $e) {
            Log::error('SendSmsJob failed: ' . $e->getMessage(), ['exception' => $e]);
            // Optionally rethrow to allow job retries
            // throw $e;
        }
    }
}
