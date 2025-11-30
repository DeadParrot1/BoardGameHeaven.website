<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function index()
    {
        $products = [
            [
                'id' => 1,
                'name' => 'Backgammon',
                'image' => '/images/Backgammon.png',
                'frame' => '/images/BackgammonFrame.png',
                'price' => 2999,
                'category' => 'Board Games'
            ],
            [
                'id' => 2,
                'name' => 'Bunker',
                'image' => '/images/Bunker.png',
                'frame' => '/images/BunkerFrame.png',
                'price' => 3499,
                'category' => 'Board Games'
            ],
            [
                'id' => 3,
                'name' => 'Combat Patrol',
                'image' => '/images/CombatPatrol.png',
                'frame' => '/images/CombatPatrolFrame.png',
                'price' => 4999,
                'category' => 'Miniatures'
            ],
            [
                'id' => 4,
                'name' => 'Pathfinder',
                'image' => '/images/Pathfinder.png',
                'price' => 3999,
                'category' => 'RPG'
            ],
            [
                'id' => 5,
                'name' => 'Poker Set',
                'image' => '/images/PokerFrame.png',
                'price' => 1999,
                'category' => 'Card Games'
            ],
            [
                'id' => 6,
                'name' => 'Space Game',
                'image' => '/images/SpaceFrame.png',
                'price' => 4499,
                'category' => 'Board Games'
            ],
        ];

        return response()->json($products);
    }
}


