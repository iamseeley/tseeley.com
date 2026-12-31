+++
title = "What I've Been Up To"
date = 2026-12-31
description = "Looking back at 2026."
draft = false

[taxonomies]
tags = ["year-in-review", "membrane", "nix", "self-hosting"]
+++

2026 has been _a year_. We moved back up to the mountains, I got a lot done at work, and I got a little obsessed with self-hosting. I feel like I didn't share much of it, so this seems like a good time.

## Work

I spent most of my time on [Brane](https://membrane.io/blog/brane), Membrane's AI agent. Brane went from a chat panel to a full-on server-side agent runtime in Rust, and it got its own sandbox to build and test code in.

Most of this isn't public yet. We're gearing up for a more public launch of all of it next year, so it's not quite ready to try.

Here's what I worked on (it was a busy year):

**Brane**

- Rebuilt the agent runtime on an append-only log. [Event sourcing](https://martinfowler.com/eaaDev/EventSourcing.html) is cool. Everything about an agent that we need on both the client and the server is computed from the log. We get fork and rewind by reading the log at an earlier point.
- Wrote an eval harness for Brane that runs 17 scenarios with regression, capability, and feature tests. We have a second agent that plays the user and checks Brane's work and grades it against a rubric.
- Redesigned Brane's tool and permission model around our program capability graph. Brane works through its own scratch program, with only the connections you give it.
- Gave Brane skills and slash commands that you write as ordinary Membrane programs. A tag in a comment makes a program a skill, and an [action](https://docs.membrane.io/concepts/actions) that returns a `Prompt` becomes a slash command.
- When I was redesigning how Brane reaches the graph, I found that `eval` never ran the job queue, so every graph call just came back empty. I fixed it in our fork of [QuickJS](https://bellard.org/quickjs/). I ported upstream's top-level `await` and added a REPL mode, inspired by how [Deno](https://docs.deno.com/runtime/reference/cli/repl/) does it, so variables carry over between runs.

**Platform**

- One of the more interesting things I worked on this year was `secrets`. Users need to store keys so their programs can call outside APIs. With Brane writing and running code, we want the keys to stay out of its reach. I looked to [Deno Sandbox](https://docs.deno.com/sandbox/security/), Fly.io's [Tokenizer](https://github.com/superfly/tokenizer), and [Vercel Sandbox](https://vercel.com/docs/sandbox/concepts/firewall), which all add the credential at a proxy with a list of allowed hosts for each secret, and did the same in our HTTP service.
- Moved program builds and type checks into a new toolchain service that runs [esbuild](https://esbuild.github.io), [pnpm](https://pnpm.io), and the TypeScript compiler, so Brane can deploy code on its own. Deploys are about 3x faster now, and our editor and CLI deploy through it too.
- It was a [wild year for security](https://www.fastly.com/blog/2026-retrospective-wild-year-for-security). We had a wake-up call, so I spent time hardening things. I patched dependencies and blocked user programs from our internal network. I fixed a bug that let one user get into someone else's agents and programs.
- Reduced the time to first frame from 6.0s to 1.1s and made the startup request about 4x smaller.
- Started building a component library and design system for Membrane's egui UI. I'm adding a story catalog and snapshot tests to it now.

I'm finishing the year strong, working on notifications, UI commands, and getting tools like Claude Code and Cursor to work with Membrane's agents.

## Open source

- [egui_markdown](https://github.com/membrane-io/egui_markdown), Membrane's Markdown renderer for egui. It renders Markdown as it streams in, healing unfinished text and parsing only what's new on each frame. [Rerun](https://rerun.io) now uses it!
- A fix in [egui](https://github.com/emilk/egui) ([#8941](https://github.com/emilk/egui/pull/8941)) for text backgrounds, underlines, and strikethroughs leaving their row when a line height is set.
- My [Nix config](https://forge.seeley.me/iamseeley/config) for my Mac and servers.

## Side projects

Like many others this year, I became interested in durable runtimes. I even made one for fun. It was for small, long-lived programs that keep their code, state, and full history in one object (you can rewind or replay a change against real history). It runs on Wasmtime and SQLite. I've stopped working on it for now, but maybe I'll pick it back up in 2027.

## Struggling with "Deep Blue"

"[Deep Blue](https://simonwillison.net/2026/Feb/15/deep-blue/)" is a term Adam Leventhal coined on [Oxide and Friends](https://www.youtube.com/watch?v=lVDhQMiAbR8&t=2835s) early this year for the existential dread software developers are feeling as AI is able to do more of their work.

I feel it for sure, and I think being early in my career makes it harder. I was just starting to get my footing, only to have the ground shift, or maybe crumble, beneath my feet. I started programming because I was interested in making useful software for people, and I ended up falling in love with the entire process.

I did follow the hype and studied machine learning in grad school, but my passion was always product development. I totally get that AI speeds it up, but just because we can build software faster doesn't mean we're building better products. I believe the best products come from developers who sweat the details and live close to the code for years. Writing the code is how you come to understand it. The further we get from the code, the worse the product gets.

But then I yo-yo back. People said the same thing about compilers. Code is just one part of the job. And if agents get good enough that the code doesn't break, maybe we don't even need to review it.

Then again, a compiler does the same thing every time, and an agent doesn't. I don't think we're ready to stop reading the code yet.

The irony is that I spent most of this year building an AI agent. How much to use AI is a choice, but it doesn't feel like it's entirely mine. In my personal projects I use AI less or not at all, but at work I feel like I need it to keep up, and that need is what worries me most. We're renting intelligence from a few companies, since they're the only ones who can afford to build the data centers. And the more we use it, the more we lose our own skills and the more we need them. Data centers already [use more electricity than all but ten countries](https://www.pbs.org/newshour/science/energy-water-use-and-pollution-of-ai-and-data-centers-rival-most-countries). And those same companies [trained their models on people's work without asking](https://www.npr.org/2025/09/05/nx-s1-5529404/anthropic-settlement-copyright-ai-authors). So in 2027, I want to think harder about the ethics of AI and how I use it.

## Moving

We moved from Charleston back up to the Appalachian Mountains of Western North Carolina (where I belong). It's nice being back in a place where the outdoors are so accessible. We've been hiking, climbing, and biking much more than we did in Charleston.

I started going to a local computer club meetup, and I hope to go to many more in-person events like it in 2027.

## Self-hosting, Nix, and owning my stuff

Some services I started hosting this year:

- Email. This didn't last long. [Hetzner](https://www.hetzner.com) locked my account, so my email was down for a bit, and I switched to [Fastmail](https://www.fastmail.com).
- An RSS reader ([Miniflux](https://miniflux.app))
- [My bookmarks](https://bookmarks.seeley.me) ([Shaarli](https://github.com/shaarli/Shaarli))
- Website analytics ([Umami](https://umami.is))
- Push notifications ([ntfy](https://ntfy.sh))
- Task sync for [Taskwarrior](https://taskwarrior.org) ([TaskChampion](https://github.com/GothenburgBitFactory/taskchampion-sync-server))
- Notes sync between my Mac, a home server, and my phone ([Syncthing](https://syncthing.net))
- This site
- [A git forge](https://forge.seeley.me) ([Forgejo](https://forgejo.org)), with its own CI runner

All of that runs on two servers. I was originally running my apps in Docker, but I got bit by the [Nix](https://nixos.org) bug. My intro to Nix was through per-project dev shells. I started adding flakes to all my projects so each one had its own tools. I liked it so much that I wanted my Mac and servers set up the same way. And look at me now: I manage my Mac and all my servers with Nix. My servers run NixOS, and my Mac uses [nix-darwin](https://github.com/nix-darwin/nix-darwin). You can check out [my config](https://forge.seeley.me/iamseeley/config).

I also got a Pixel this year and put [GrapheneOS](https://grapheneos.org) on it. I want to use more open source software and support smaller projects, and I want my data and privacy back. [Fastmail](https://www.fastmail.com) and [Kagi](https://kagi.com) have both been great. I've used Kagi for over a year now and love it. My phone gets push notifications from my own [ntfy](https://ntfy.sh) server instead of from Google.

## 2027

Things I want to do more of in 2027:

- Writing
- Open source work
- Reading
- In-person events
- Coworking
- Climbing outside

I spent a lot of time this year working by myself. I really want to change that by sharing more and working on projects with people in person.

Happy New Year.

Some other year-end posts I liked:

- [2026 Year in Review](https://macwright.com/2026/12/29/year-in-review.html) by Tom MacWright
- [December 2026](https://petemillspaugh.com/december-2026) by Pete Millspaugh
- [rose ▪ bud ▪ thorn - december 2026 & wrapped](https://blog.avas.space/rosebudthorn-dec26/) by ava
