class_name GroceryData
extends Resource

## One thing on the Saturday shopping list. Authored as a .tres in
## data/groceries/ - adding a grocery is a data file, never a code change.
## A paid jar brings `weekly_packs` of each; a short jar lets the teen pick
## (Jar, the grocery list screen).

@export var id: StringName = &""
## The ItemData it puts in the fridge (data/items/).
@export var item: StringName = &""
## What it's called on the shelf (the list shows this, not the fridge name).
@export var display_name := ""
## How it's sold, for the list: "a loaf", "a dozen".
@export var pack_name := ""
## Items per pack.
@export_range(1, 24) var pack_size := 1
## Whole dollars per pack, 2001 small-town prices (Proposed). The normal
## week (price x weekly_packs, summed) should come to about $60 (decision 98),
## so a short jar - at most $40 - always buys less than a paid one.
@export_range(1, 20) var price := 1
## Packs a normal (paid) week brings home.
@export_range(0, 10) var weekly_packs := 1
