from __future__ import annotations

from typing import TYPE_CHECKING

from BaseClasses import ItemClassification, Location

if TYPE_CHECKING:
    from .world import APLittleNightmaresWorld

LOCATION_NAME_TO_ID = {
    "Prison first lantern": 1,
    "Prison lantern on the right of the fridge room": 2,
    "Prison lantern lever room after falling leeches": 3,
    "Prison lantern after dark room filled with leeches then jumping the wooden bridge": 4,
    "Prison lantern on the left of the drain in the first prison room after climbing the rope": 5,
    "Prison lantern right after the petrifying eye on top of a cage": 6,
    "Prison lantern through a vent on the right of the petrifying eye room after climbing the cages then falling": 7,
    "Prison candles in the bedroom between two beds near the exit": 8,
    "Prison lantern on top of all the cages in the room full of cages": 9,
    "Prison lantern before going in the elevator cage on the left after turning off the power": 10,
    "Lair lantern on top of the desk in first room of the chapter after the stairs": 11,
    "Lair lantern in the corridor with pipes right before eating the meat piece in the cage": 12,
    "Lair lantern after escaping the cage on the left": 13,
    "Lair candles after escaping the cage on the upfloor near a bathtub": 14,
    "Lair lantern in the ventilations before shoe monster next to a big suitcase": 15,
    "Lair candles on the right of the suspended piano": 16,
    "Lair candles on a high bookshelf before the small bridge in the library": 17,
    "Lair candles at  level in the library when escaping": 18,
    "Lair candles on top of a pile of books on the right on the suspended piano after elevating it": 19,
    "Lair lantern in the corridor where the janitor tries to catch you with his arms": 20,
    "Kitchen lantern on top of the white cabinet at the end of the kitchen": 21,
    "Kitchen candles in the toilets room after climbing to the shelf": 22,
    "Kitchen lantern above the meat grinder through a hole on the right": 23,
    "Kitchen candles in top right corner after climbing shelves in the room where the second chief is slicing meat":24,
    "Kitchen lantern after climbing the left dish shelf in the dishing room": 25,
    "Kitchen lantern through a hole on the left just after the kitchen escape with the hook": 26,
    "Guest area lantern through a hole on the right of the room full of guests sitting at a table": 27,
    "Guest area candles on the table in the room full of guests sitting at the table": 28,
    "Guest area lantern in the room after taking the elevator" : 29,
    "Guest area lantern in the corner of the small room after escaping the wave of guests": 30,
    "Prison doll statue in backalley" : 31,
    "Prison doll statue in small room on the left after climbing over the petrifying eye area": 32,
    "Lair doll statue in Janitor's room on the top left shelf ": 33,
    "Lair doll statue in the back under the floor below the Janitor": 34,
    "Kitchen doll statue on the left under a lid after moving a lid on the other side to get across corpse containers": 35,
    "Kitchen doll statue above the meat grinder through a hole on the right": 36,
    "Kitchen doll statue in the bottom left corner in garbage room": 37,
    "Guest area doll statue on a chest of drawers in a corridor": 38,
    "Guest area doll statue on the left of the Lady's elevator": 39,
    "Ladys quarters doll statue in the Lady's room": 40,
    "Depths flotsam on the sink": 41,
    "Depths flotsam in pump area": 42,
    "Depths flotsam on a small platform after two cylindrical tanks": 43,
    "Depths flotsam on the left upper wooden platform": 44,
    "Depths flotsam behind planks before leaving the depths": 45,
    "Hideaway flotsam through a hole in the top left of the room where a nome is trapped in a cage": 46,
    "Hideaway flotsam under stairs on the top left level of the large furnace area": 47,
    "Hideaway flotsam on a shelf at the left end of the rails": 48,
    "Hideaway flotsam in the dark room with the Janitor": 49,
    "Hideaway flotsam on left rafter in the drawers room": 50,
    "Residence flotsam on the top of a bookshelf in an alcove near the beginning of the chapter": 51,
    "Residence flotsam after top left door of the main hall": 52,
    "Residence flotsam behind painting in piano room": 53,
    "Residence flotsam in right corner of falling mannequin room": 54,
    "Residence flotsam through a hole on the right of the doll statue on a table room": 55

}

class APLittleNightmaresLocation(Location):
    game = "Little Nightmares"

def get_location_names_with_ids(location_names: list[str]) -> dict[str, int]:
    return {location_name: LOCATION_NAME_TO_ID[location_name] for location_name in location_names}

def get_location_names_from_chapter_name(chapter_name: str) -> list[str]:
    return [location_name for location_name in LOCATION_NAME_TO_ID.keys() if chapter_name in location_name]

def create_all_locations(world: APLittleNightmaresWorld) -> None:
    prison_chapter = world.get_region("Prison chapter")
    lair_chapter = world.get_region("Lair chapter")
    kitchen_chapter = world.get_region("Kitchen chapter")
    guest_area_chapter = world.get_region("The guest area chapter")
    ladys_quarters_chapter = world.get_region("The lady's quarters chapter")
    depths_chapter = world.get_region("Depths chapter")
    hideaway_chapter = world.get_region("Hideaway chapter")
    residence_chapter = world.get_region("Residence chapter")

    prison_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Prison"))
    lair_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Lair"))
    kitchen_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Kitchen"))
    guest_area_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Guest"))
    ladys_quarters_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Ladys"))
    depths_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Depths"))
    hideaway_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Hideaway"))
    residence_chapter_locations = get_location_names_with_ids(get_location_names_from_chapter_name("Residence"))


    prison_chapter.add_locations(prison_chapter_locations, APLittleNightmaresLocation)
    lair_chapter.add_locations(lair_chapter_locations, APLittleNightmaresLocation)
    kitchen_chapter.add_locations(kitchen_chapter_locations, APLittleNightmaresLocation)
    guest_area_chapter.add_locations(guest_area_chapter_locations, APLittleNightmaresLocation)
    ladys_quarters_chapter.add_locations(ladys_quarters_chapter_locations, APLittleNightmaresLocation)
    depths_chapter.add_locations(depths_chapter_locations, APLittleNightmaresLocation)
    hideaway_chapter.add_locations(hideaway_chapter_locations, APLittleNightmaresLocation)
    residence_chapter.add_locations(residence_chapter_locations, APLittleNightmaresLocation)
