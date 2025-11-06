<?php

namespace Database\Seeders;

use App\Models\Post;
use Illuminate\Database\Seeder;

class PostSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Post::create([
            'name' => 'First Post',
            'description' => 'This is our first post description'
        ]);

        Post::create([
            'name' => 'Second Post',
            'description' => 'This is our second post description'
        ]);
    }
}
