<?php

namespace Database\Seeders;

use App\Models\rw;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class RwSeeder extends Seeder
{
    public function run(): void
    {
        // Buat data RW
        $rw01 = rw::create([
            'nama' => 'RW 01',
            'nomor_rw' => '001',
            'userid' => null,
        ]);

        $rw02 = rw::create([
            'nama' => 'RW 02',
            'nomor_rw' => '002',
            'userid' => null,
        ]);

        // Buat user RW 01
        $user1 = User::updateOrCreate(
            ['username' => 'rw'],
            [
                'password' => Hash::make('rw123456'),
                'role' => 'rw',
            ]
        );

        // Kaitkan user ke RW
        $rw01->update(['userid' => $user1->id]);

        // Buat user RW 02 (opsional)
        $user2 = User::updateOrCreate(
            ['username' => 'rw02'],
            [
                'password' => Hash::make('rw123456'),
                'role' => 'rw',
            ]
        );

        $rw02->update(['userid' => $user2->id]);
    }
}