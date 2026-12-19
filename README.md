# Little Nightmares Archipelago

Archipelago implementation for the game Little Nightmares, specifically the enhanced edition, contains both the apworld and the game's client.

I'd like to add that is very very very much alpha so expect bugs and crashes lol

## Installation

### Client

Download ue4ss (unreal engine modding tool) : https://github.com/Transmimoule/LittleNightmaresArchipelago/releases/download/v0.1.0-alpha.1/UE4SS.zip
, 

Extract it and place it's content inside Little Nightmares' game directory at ```Little Nightmares Enhanced Edition/Atlas/Binaries/Win64```

You should have ```ue4ss``` and ```dwmappi.dll``` in the ```Win64``` directory

Download the actual mod : https://github.com/Transmimoule/LittleNightmaresArchipelago/releases/download/v0.1.0-alpha.1/LN_ArchipelagoClient.zip

Extract it and place the resulting ```LN_ArchipelagoClient``` folder inside the ```ue4ss/Mods``` folder you just extracted

Launch the game from steam and you should see an Archipelago button in the main menu

If you are on Linux try adding ```WINEDLLOVERRIDES="dwmapi=n,b" %command%``` in the game's launch options on steam, although there is no guarantee that it will work


### Apworld

Download the apworld : https://github.com/Transmimoule/LittleNightmaresArchipelago/releases/download/v0.1.0-alpha.1/little_nightmares.apworld

Then with the archipelago launcher (6.8) install the apworld and generate the template yaml if you want

## Uninstallation

Simply remove the ```ue4ss``` folder at ```Little Nightmares Enhanced Edition/Atlas/Binaries/Win64/ue4ss``` as well as ```dwmappi.dll``` in the same directory

## General Information

### Game version
This implementation is only for the enhanced edition version of the game, it could work with the other one but it has not been tested

For now the dlcs are mandatory, I will make it optional in the future (you can check the TODO.md file in the repo)

### What's randomized ?

Locations are all the lanterns/candles + porcelain statues + dlc bottles (nomes later on)

Items you can get are the chapters + food items.
For now food items are just fillers but in the future there will be an option where you need a certain amount of food item to be able to fight the lady. 

The only goal for now is to defeat the lady.

### How to connect

In the main menu click on the ```Archipelago``` button, there you can fill the informations about the room and then click ```Connect```

I would advise having a text client open at the same time because there are no feedback in game yet of whether you successfully connected or not. Same for items you receive/send/

After you successfully connected, you can select a chapter in the ```Chapter selection``` menu and start playing. New game and load game buttons are disabled and that's on purpose so don't worry be happy :)

Also yeah the Extras button has disappeared but hopefully it will come back at some point