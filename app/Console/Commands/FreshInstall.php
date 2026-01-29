<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Artisan;

class FreshInstall extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'db:fresh-install {--force : Force the operation to run in production}';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Drop all tables and run migrations from scratch';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        if ($this->getLaravel()->environment() === 'production' && !$this->option('force')) {
            $this->error('Application is in production. Use --force to proceed.');
            return 1;
        }

        if (!$this->confirm('This will delete all database tables. Do you want to continue?', false)) {
            $this->info('Operation cancelled.');
            return 0;
        }

        $this->info('Dropping all tables and running fresh migrations...');
        
        // Run fresh migrations
        Artisan::call('migrate:fresh', [], $this->output);
        
        $this->newLine();
        $this->info('Database has been reset successfully!');
        
        if ($this->confirm('Do you want to run seeders?', true)) {
            $this->info('Running database seeders...');
            Artisan::call('db:seed', [], $this->output);
            $this->newLine();
            $this->info('Seeders completed!');
        }
        
        $this->newLine();
        $this->info('Fresh installation completed successfully!');
        
        return 0;
    }
}
