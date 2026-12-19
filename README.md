# Little Nightmares Archipelago

Archipelago implementation for the game Little Nightmares, specifically the enhanced edition, contains both the apworld and the game's client.

I'd like to add that is very very very much alpha so expect bugs and crashes lol

## Installation

### Client

Install UE4SS.zip in the release page, extract it and place it's content inside Little Nightmares game directory at ```Little Nightmares Enhanced Edition/Atlas/Binaries/Win64```

Install Client.zip in the release page, extract it and place it's content inside the ue4ss/Mods folder you just extracted

Launch the game from steam and should see an Archipelago button in the main menu

If you are on Linux try adding ```WINEDLLOVERRIDES="dwmapi=n,b" %command%``` in the game's launch options on steam, although there is no guarantee

### Apworld

Download little_nightmares.apworld in the release page. Then with the archipelago launcher (6.8) install the apworld

## Uninstallation

Simply remove the ```ue4ss``` folder at ```Little Nightmares Enhanced Edition/Atlas/Binaries/Win64/ue4ss``` as well as ```dwmappi.dll``` in the same directory

## General Information

### Game version
This implementation is only for the enhanced edition version of the game, it could work with the other one but it has not been tested

For now the dlcs are mandatory, I will make it optional in the future (you can check the TODO.md file in the repo)

### What's randomized ?

Locations are all the lanterns/candles + porcelain statues + dlc bottles (nomes later on)

Items you can get are the chapters + food items
For now food items are just fillers but in the future there will be an option where you need a certain amount of food item to be able to fight the lady. 

The only goal for now is to defeat the lady.

