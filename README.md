# skyrimMod
This is a modification for Skyrim (2011) that adds a rideable object that can fly

This is a modification for the game Skyrim (2011).
It adds an object that can be flown through scripts.
The character rests on the platform and activates the object.
It flies according to the settings.
The settings include following where the player looks or flying in a straight line.
The character can also be linked to the object and be automatically moved with the object.
Speed of the object can also be set.

There is a script that sets the control (controls).
There is a script that sets additional settings (settings).
There is a script that executes the code in a loop (movement).
There is a class that contains calculation logic (movecore).
There is a script to translate one object to another location (translateSignal).
There is a script to translate the character (translateRider).
There is a script to keep things synchronized and acts as a reference point (positionSignal).

Translation is parallelized by attaching the translation script to each translated object.
The objects then call their own translation when signaled to do so.

Changes I would make would be:
I would comment the code.
I would probably change variable groupings so that the code is better organized.

Just a heads up.
While the meshes and scripts are there, I am not 100% sure that this is in a plug-and-play state.
It might need some directory renaming.
I am posting it as an example of something I did on my own time.

