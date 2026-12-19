from __future__ import annotations

from typing import TYPE_CHECKING

from BaseClasses import Item, ItemClassification

if TYPE_CHECKING:
    from .world import APLittleNightmaresWorld

CHAPTER_NAMES = ["Prison Chapter", "Lair Chapter", "Kitchen Chapter", "Guest Area Chapter", "Lady's Quarters Chapter",
                 "Depths Chapter", "Hideaway Chapter", "Residence Chapter"]

ITEM_NAME_TO_ID = {
    "Prison Chapter": 1,
    "Lair Chapter": 2,
    "Kitchen Chapter": 3,
    "Guest Area Chapter": 4,
    "Lady's Quarters Chapter": 5,
    "Depths Chapter": 6,
    "Hideaway Chapter" : 7,
    "Residence Chapter" : 8,
    "Food": 9,
    "Special Item": 10
}

DEFAULT_ITEM_CLASSIFICATIONS = {
    "Prison Chapter": ItemClassification.progression,
    "Lair Chapter": ItemClassification.progression,
    "Kitchen Chapter": ItemClassification.progression,
    "Guest Area Chapter": ItemClassification.progression,
    "Lady's Quarters Chapter": ItemClassification.progression,
    "Depths Chapter": ItemClassification.progression,
    "Hideaway Chapter": ItemClassification.progression,
    "Residence Chapter": ItemClassification.progression,
    "Food": ItemClassification.filler,
    "Special Item": ItemClassification.progression 
}

class APLittleNightmaresItem(Item):
    game = "Little Nightmares"

def get_random_filler_item_name(world: APLittleNightmaresWorld) -> str:
    return "Nome"

def create_item_with_correct_classification(world: APLittleNightmaresWorld, name: str) -> APLittleNightmaresItem:
    classification = DEFAULT_ITEM_CLASSIFICATIONS[name]

    return APLittleNightmaresItem(name, classification, ITEM_NAME_TO_ID[name], world.player)

def create_all_items(world: APLittleNightmaresWorld) -> None:
    itempool: list[Item] = [
        world.create_item("Special Item")
    ]

    starting_chapter_id = world.options.starting_chapter

    if starting_chapter_id == 8:
        starting_chapter_id = world.random.randint(0, len(CHAPTER_NAMES))

    for i in range(len(CHAPTER_NAMES)):
        if i != starting_chapter_id:
            itempool.append(world.create_item(CHAPTER_NAMES[i]))

    number_of_items = len(itempool)
    number_of_unfilled_locations = len(world.multiworld.get_unfilled_locations(world.player))
    needed_number_of_filler_items = number_of_unfilled_locations - number_of_items

    itempool += [world.create_filler() for _ in range(needed_number_of_filler_items)]

    world.multiworld.itempool += itempool

    world.push_precollected(world.create_item(CHAPTER_NAMES[starting_chapter_id]))
