# Opening meeting

Ben runs this once, when the team is ready, by typing `/kickoff` in the `lead` window. Edit anything here beforehand, especially the opening words.

## Ben's opening words (draft)

> Welcome, everyone. We're making a survival game set in space, reminiscent of Project Zomboid. You start alone on a rinky-dink little ship with a seat or two, a small cargo hold and barely any weapons. You fly from ship to ship and station to station, dock, and look around.
>
> We're starting simple. The first version is about staying alive, with no enemies. Space pirates and other spacefarers come later, and planets are out of scope.
>
> I'm not an artist or a 3D modeller, and I'm here to learn how you all work. Explain things plainly, tell me when you disagree, and bring the big decisions to me.

## A question for each person

- **Engineer:** Which two or three ways could we build this, given that agents must be able to build, run and test it themselves? How does each cope with a top-down view and an isometric one?
- **Artist:** How would you give this game its own look, without 3D modelling and without copying Project Zomboid? What can you make well, and what would you struggle with?
- **QA:** What would make this game hard to test, and what should we set up from day one to avoid that?

## Decisions for Ben

1. **View:** straight top-down, or isometric? Ben likes the isometric style but wants the game to have its own identity.
2. **Where it runs:** in a browser or as a desktop app?
3. **Flying:** hands-on, or choose a destination and look after the ship on the way?
4. **Death:** permanent, or reload a save?
5. **First version:** is one trip to a single drifting ship and back the right first goal?

## Ready to start?

- [ ] The team setup is merged into `master`
- [ ] The tools are installed, and the folder is downloaded and up to date (`git pull`)
- [ ] `claude` has been run once in the folder, signed in and trusted, then closed with `/exit`
- [ ] Ben has read and edited the opening words
- [ ] `start-team.cmd` opens four panes without errors
