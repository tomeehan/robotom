# Tom's Toy Robot Simulator

## Setup

1. Install Ruby 4.0.9
2. run `bundle install`

## Run

```
bin/toy_robot_simulator
```

## Provide an explanation of your approach

- I started by writing some sudocode and mapping out the consituent objects in the app (i.e. Simulator, Table, Robot and Position). I wanted to design from the outside in - and see what feels like a nice interface for moving around a robot (i.e. `robot#place`, `robot#left`).
- The work was split into four PR's.
- Each have atomic commits that - when reviewed in order -  (hopefully!) tell the story of how the feature came together.

There are four classes: 
- `ToyRobotSimulator` process $stdin commands and calls the matching 
- `Robot` holds the robots position. It's resposible for checking new positions before moving.
- `Position` represents a position (current or next) on the `Table`. 
- `Table` 'draws' the table and provides a method for checking of a given position's coordinates are OK. 

Here are the examples from the brief:

![The three examples from the brief, run in a terminal](example.png)

## What would I do with more time

- Maybe better commits
- Some docs for AI
- Sanitising input and providing nice error messages

## AI use

- No coding agents/autocomplete 
- Google puts AI in the search results - used for the rspec boilerplate
