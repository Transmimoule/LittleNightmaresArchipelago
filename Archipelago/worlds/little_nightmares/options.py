from dataclasses import dataclass

from Options import Choice, OptionGroup, PerGameCommonOptions, Range, Toggle

class StartingChapter(Choice):
    """
    The starting chapter
    """
    display_name = "Starting Chapter"

    option_tutorial = 0
    option_lair = 1
    option_kitchen = 2
    option_guest_area = 3
    option_ladys_quarters = 4
    option_depths = 5
    option_hideaway = 6
    option_residence = 7
    option_random_chapter = 8

    default = option_tutorial

@dataclass
class APLittleNightmaresOptions(PerGameCommonOptions):
    starting_chapter: StartingChapter
