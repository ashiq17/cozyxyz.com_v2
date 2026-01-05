<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

use App\Models\GeneralSetting;
use App\Models\Category;
use App\Models\Brand;
use App\Models\SocialMedia;
use App\Models\Contact;
use App\Models\CreatePage;
use App\Models\OrderStatus;
use App\Models\EcomPixel;
use App\Models\GoogleTagManager;
use App\Models\Order;
use App\Models\PaymentGateway;
// use Config;
use Session;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Cache;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        // Bind SmsService into the container for easy resolution
        $this->app->singleton('sms', function ($app) {
            return new \App\Services\SmsService();
        });
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        // Determine if DB is available. Don't return early; instead proceed with safe defaults
        $dbAvailable = true;
        if (app()->runningInConsole()) {
            // avoid DB-heavy operations while running artisan commands
            $dbAvailable = false;
        } else {
            try {
                DB::connection()->getPdo();
            } catch (\Throwable $e) {
                Log::warning('AppServiceProvider: DB connection not available', ['exception' => $e->getMessage()]);
                $dbAvailable = false;
            }
        }

        // Validate expected DB name but don't abort the boot process
        $expectedDbName = 'ebazarh1_cozyxyz';
        $actualDbName = env('DB_DATABASE');
        if ($actualDbName !== $expectedDbName) {
            Log::warning('AppServiceProvider: DB_DATABASE does not match expected name', ['expected' => $expectedDbName, 'actual' => $actualDbName]);
            $dbAvailable = false;
        }

        // If DB available, load real settings; otherwise provide safe defaults so views don't break
        if ($dbAvailable) {
            $shurjopay = PaymentGateway::where(['status' => 1, 'type' => 'shurjopay'])->first();
            if ($shurjopay) {
                Config::set(['shurjopay.apiCredentials.username' => $shurjopay->username]);
                Config::set(['shurjopay.apiCredentials.password' => $shurjopay->password]);
                Config::set(['shurjopay.apiCredentials.prefix' => $shurjopay->prefix]);
                Config::set(['shurjopay.apiCredentials.return_url' => $shurjopay->success_url]);
                Config::set(['shurjopay.apiCredentials.cancel_url' => $shurjopay->return_url]);
                Config::set(['shurjopay.apiCredentials.base_url' => $shurjopay->base_url]);
            }

            $generalsetting = GeneralSetting::where('status',1)->limit(1)->first();
            $sidecategories = Category::where('parent_id','=','0')->where('status',1)->select('id','name','slug','status','image')->get();

            // Eager-load subcategories and childcategories to prevent N+1 queries.
            // Cache the menu for 60 minutes to improve performance.
            $menucategories = Cache::remember('menucategories', 60, function () {
                return Category::where('status', 1)
                    ->with(['subcategories' => function ($q) {
                        $q->where('status', 1)->with(['childcategories' => function ($qq) {
                            $qq->where('status', 1);
                        }]);
                    }])
                    ->select('id', 'name', 'slug', 'status', 'image')
                    ->get();
            });

            $contact = Contact::where('status',1)->first();
            $socialicons = SocialMedia::where('status',1)->get();
            $pages = CreatePage::where('status',1)->limit(3)->get();
            $pagesright = CreatePage::where('status',1)->skip(3)->limit(10)->get();
            $cmnmenu = CreatePage::where('status',1)->get();
            $brands = Brand::where('status',1)->get();
            $neworder = Order::where('order_status','1')->count();
            $pendingorder = Order::where('order_status','1')->latest()->limit(9)->get();
            $orderstatus = OrderStatus::get();
            $pixels = EcomPixel::where('status',1)->get();
            $gtm_code = GoogleTagManager::where('status',1)->get();
        } else {
            // Safe fallbacks to prevent view errors when DB is not reachable
            $generalsetting = (object) [
                'white_logo' => 'frontEnd/images/default-logo.png',
                'favicon' => 'favicon.ico',
                'name' => config('app.name', 'Website'),
            ];
            $sidecategories = collect();
            $menucategories = collect();
            $contact = null;
            $socialicons = collect();
            $pages = collect();
            $pagesright = collect();
            $cmnmenu = collect();
            $brands = collect();
            $neworder = 0;
            $pendingorder = collect();
            $orderstatus = collect();
            $pixels = collect();
            $gtm_code = collect();
        }

        // Share variables with all views (available even if DB is down)
        view()->share('generalsetting', $generalsetting);
        view()->share('sidecategories', $sidecategories);
        view()->share('menucategories', $menucategories);
        view()->share('contact', $contact);
        view()->share('socialicons', $socialicons);
        view()->share('pages', $pages);
        view()->share('pagesright', $pagesright);
        view()->share('cmnmenu', $cmnmenu);
        view()->share('brands', $brands);
        view()->share('neworder', $neworder);
        view()->share('pendingorder', $pendingorder);
        view()->share('orderstatus', $orderstatus);
        view()->share('pixels', $pixels);
        view()->share('gtm_code', $gtm_code);
    }
}
