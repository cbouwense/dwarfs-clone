# Things for next game

## Non-negotiables

- hotreloading
- consolidated entity functions
- prebaked maps
- in-world UI system
- Testing
    - need a better way of testing out little chunks of the code, other than booting up the entire game and repro'ing the situation
        - perhaps a way to create and then save scenarios
- Not name everything with fucking TILEMAP_ lol

## Explore / consider

- less confusing sprite processing
    - wtf is padding, scale, etc
- Better in-game dev tools
    - goto entity id
    - entity tab targeting
    - entity / prop CRUD
- Entity state based off of animation state entirely
- Tighter entity animation setup / update
    - Need to be able to do a if #complete on the animations, essentially
- Make shadowing a compile error
