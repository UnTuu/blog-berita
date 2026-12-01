<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Spatie\Permission\Models\Role;

class AdminSeeder extends Seeder
{
    public function run(): void
    {
        $role = Role::firstOrCreate(['name' => 'admin']);

        // Email & password admin dibaca dari file .env (tidak ikut di-push ke GitHub)
        $admin = User::firstOrCreate(
            ['email' => env('ADMIN_EMAIL', 'admin@blog.test')],
            [
                'name' => 'Administrator',
                'password' => Hash::make(env('ADMIN_PASSWORD', 'password')),
            ]
        );
        $admin->assignRole($role);
    }
}
