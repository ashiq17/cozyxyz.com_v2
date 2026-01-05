<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;

class SmsBalance extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'sms:balance {--json : Output raw JSON}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Show Elitbuzz SMS gateway credit balance';

    /**
     * Execute the console command.
     *
     * @return int
     */
    public function handle()
    {
        $this->info('Fetching Elitbuzz balance...');

        try {
            $sms = app('sms');
            $result = $sms->elitbuzzBalance();

            if ($this->option('json')) {
                $this->line(json_encode($result, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE));
                return 0;
            }

            if (is_array($result)) {
                $this->info('Balance response:');
                $this->line(json_encode($result, JSON_UNESCAPED_UNICODE));
            } else {
                $this->info('Balance: ' . $result);
            }

            return 0;
        } catch (\Throwable $e) {
            $this->error('Failed to fetch balance: ' . $e->getMessage());
            return 1;
        }
    }
}
