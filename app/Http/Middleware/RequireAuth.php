<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Route;
use Symfony\Component\HttpFoundation\Response;

class RequireAuth
{
    /**
     * Handle an incoming request.
     */
    public function handle(Request $request, Closure $next): Response
    {
        if (
            !Auth::guard('account')->check() && !Route::is([
                'public.account.login',
                'public.account.register',
                'public.account.register.post',
                'public.account.login.post',
                'public.account.password.request',
                'public.account.password.email',
                'public.account.password.reset',
                'public.account.password.reset.update',
                'public.account.resend_confirmation',
                'public.account.confirm'
            ])
        ) {
            return redirect()->route('public.account.login');
        }

        return $next($request);
    }
}