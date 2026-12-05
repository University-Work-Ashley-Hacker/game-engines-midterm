# Final Project Check In

In order to connect a controller to a character, you have to press the button labelled Start below.

# Controls
### Keyboard
Left - A
Right - D
Bubble - S
Jump - W
Start - LShift
### Controller
Movement - Left Stick
Bubble - West Button
Jump - South Button
Start - Start Button

# Improvements
The BubbleFactory from before now takes advantage of an ObjectPool.
There is a new SignalBus autoload Singleton.

I added sprites and behaviour to the enemies using State Machines, and generally improved the gameplay experience (although it is still quite barebones).


# Explanation
## Optimization Design Patterns 
I used an ObjectPool for the creation of bubbles. It's likely doesn't improve performance but it's there. I already discussed why that is on Lab Activity 9 (i believe). It ended up being more annoying that it needed to be since Godot does not have a global enable/disable the same way Unity does. This means when you remove something from the pool you need to show() it, enable all collisions, reset all timers, etc. Specifically re-enabling timers was giving me some trouble since I was connecting the before_retrieved_from_pool signal to start the timer in _ready(). But it would call the signal before it was connected because of the ordering in the code. I ended up adding all pooled objects to the tree and then instantly removing them, so it calls the _ready() function first and connects the signal before it's emitted. I will not testify that after doing object pooling twice in Godot it just does not seem worth it. Mayhaps I should have done dirty_flag instead but thats so boring...

## Observer
You saw my big long rant about the observer pattern (unless you are KC cuz you weren't there). My observer stuff in this project is the general use of Signals but especially as SignalBus autoload singleton that is used to essentially mimic static delegates. Instead of calling a signal locally it can be called through the SignalBus so that ANYTHING throughout the project can listen in on that signal. This was used for tracking the score when pickups were collected 

## State
Data the describes an object’s current condition. I used state machines to handle object level state.




## Performance Profiling

# Third party assets & AI Acknowledgement
## Third party assets 
I used sprites directly from bubble bobble downloaded from the Spriters Resource
https://www.spriters-resource.com/playstation/bubblebobblealsofeaturingrainbowislands/asset/615215/
https://www.spriters-resource.com/custom_edited/bubblebobblecustoms/asset/178750/

## AI Acknowledgement
I used AI a little to help debug code that wasn't working. For example with the Object Pooling for the bubbles I was having an issue where the bubble wouldn't fully reset when being pulled from the pool. It gave me a few solutions I could try but all code I implemented was written by myself taking suggestions and advice where applicable. No Generated Images, Audio, or Code were used in this project.

## Time is money
I probably could've done a better job on this project. The lack of time I had this week plus the quickly written midterm code made it kinda annoying to extend. It wasn't impossible by any means but like when I was interfacing with the bubbles that already existed in the project I thought about how much better the whole bubbling system could be if I had written it in more than 10 minutes.
