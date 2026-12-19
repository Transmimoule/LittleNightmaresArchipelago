from __future__ import annotations

from typing import TYPE_CHECKING

from BaseClasses import Entrance, Region

if TYPE_CHECKING:
    from .world import APLittleNightmaresWorld

def create_and_connect_regions(world: APLittleNightmaresWorld) -> None:
    menu_region = Region("Menu", world.player, world.multiworld)

    prison_chapter = Region("Prison chapter", world.player, world.multiworld)
    lair_chapter = Region("Lair chapter", world.player, world.multiworld)
    kitchen_chapter = Region("Kitchen chapter", world.player, world.multiworld)
    guest_area_chapter = Region("The guest area chapter", world.player, world.multiworld)
    ladys_quarters_chapter = Region("The lady's quarters chapter", world.player, world.multiworld)
    depths_chapter = Region("Depths chapter", world.player, world.multiworld)
    hideaway_chapter = Region("Hideaway chapter", world.player, world.multiworld)
    residence_chapter = Region("Residence chapter", world.player, world.multiworld)

    regions = [menu_region, prison_chapter, lair_chapter, kitchen_chapter, 
               guest_area_chapter, ladys_quarters_chapter, depths_chapter, hideaway_chapter, residence_chapter]

    world.multiworld.regions += regions 

    menu_region.connect(prison_chapter, rule= lambda state: state.has("Prison Chapter", world.player))
    menu_region.connect(lair_chapter, rule= lambda state: state.has("Lair Chapter", world.player))
    menu_region.connect(kitchen_chapter, rule= lambda state: state.has("Kitchen Chapter", world.player))
    menu_region.connect(guest_area_chapter, rule= lambda state: state.has("Guest Area Chapter", world.player))
    menu_region.connect(ladys_quarters_chapter, rule= lambda state: state.has("Lady's Quarters Chapter", world.player))
    menu_region.connect(depths_chapter, rule= lambda state: state.has("Depths Chapter", world.player))
    menu_region.connect(hideaway_chapter, rule= lambda state: state.has("Hideaway Chapter", world.player))
    menu_region.connect(residence_chapter, rule= lambda state: state.has("Residence Chapter", world.player))
