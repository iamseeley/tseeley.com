+++
title = "Meta"
weight = 3
+++

The site's [style guide](#style-guide) and [colophon](#colophon).

## Style Guide

### Foundations

#### Color

|  | Token | Value | Used for |
| - | ----- | ----- | -------- |
| <span style="display: inline-block; width: 1.5em; height: 1.5em; vertical-align: middle; background: var(--color-bg)"></span> | `--color-bg` | `oklch(24% 0.012 52)` | page background |
| <span style="display: inline-block; width: 1.5em; height: 1.5em; vertical-align: middle; background: var(--color-surface)"></span> | `--color-surface` | `oklch(30% 0.015 52)` | code, asides, table headers |
| <span style="display: inline-block; width: 1.5em; height: 1.5em; vertical-align: middle; background: var(--color-text)"></span> | `--color-text` | `oklch(92% 0.012 80)` | body text |
| <span style="display: inline-block; width: 1.5em; height: 1.5em; vertical-align: middle; background: var(--color-muted)"></span> | `--color-muted` | `oklch(72% 0.025 65)` | dates, captions, asides |
| <span style="display: inline-block; width: 1.5em; height: 1.5em; vertical-align: middle; background: var(--color-accent)"></span> | `--color-accent` | `#e0b84a` | links, highlights |

#### Typography

The site uses [Charter](https://en.wikipedia.org/wiki/Bitstream_Charter) for the body and the system monospace font for code. Text is sized relative to the browser's default font size.

I use two relative text sizes: `sm: 0.875rem` and `lg: 1.25rem`.

#### Layout

The site is a single centered column, like a page in a book. Spacing is done in one direction with `margin-block-start` on sibling elements.

### Text

#### Headings

Each page has one `h1`. I rarely go past `h3`.

# h1

## h2

### h3

#### h4

#### Emphasis

This is _italic_ and this is **bold**. This is **_bold and italic_**.

If I get something wrong, I'll ~~strike it through~~.

#### Links

A link's underline indicates its destination:

- **Internal links** get a solid underline, like [this link to posts](/posts/)
- **External links** get a dotted underline, like [this link to djot](https://djot.net/)

Links in body copy use the accent color and are always underlined; the underline thickens on hover. Other links inherit the color of the surrounding text and only show their underline on hover.

#### Lists

**Unordered**

- 2x russet potato
- carrots
- 2x yellow onion
- kokumaro curry (med hot)
- 2x extra firm tofu
- panko

**Ordered**

1. Chop the veggies
2. Sauté the onions
3. Bread the tofu
   1. Set out bowls of flour, egg, and panko
   2. Coat the tofu in each, in that order
4. Fry the tofu

### Code

Both inline code, like `fn main()`, and code blocks are set in the system monospace font.

```rust
fn main() {
    println!("Hello, tseeley.com!");
}
```

### Dinkus

Section breaks use this [dinkus](https://en.wikipedia.org/wiki/Dinkus):

---

### Elements

The site has a few repeat elements.

**Aside**: a callout with smaller, muted text on the surface color.

<aside>This is an aside.</aside>

**Blockquote**: a styled quote with attribution.

<blockquote>
    <q>The computer is the first metamedium, and as such it has degrees of freedom for representation and expression never before encountered.</q>
    <cite>Alan Kay</cite>
</blockquote>

**Figure**: an image with a caption.

<figure style="max-width: 200px">
  <img src="/images/cute-ferris.png" alt="Cute Ferris the crab">
  <figcaption>Ferris by <a href="https://rustacean.net/">Karen Rustad Tölva</a>, CC0.</figcaption>
</figure>

**Tables**

| Header  | Another header |
| ------- | -------------- |
| field 1 | something      |
| field 2 | something else |

## Colophon

### How it's built

I designed and built the site on [Zola](https://www.getzola.org/). Everything is intentionally simple: plain HTML, CSS, and minimal JavaScript.
Much of the design inspiration comes from the sites in my [blogroll](/blogroll).

The site is served by [Caddy](https://caddyserver.com/) on a [Hetzner](https://www.hetzner.com/) VPS.

### Mascot

The site's mascot is Sally, a [Yellow Spotted Salamander](https://auth1.dpr.ncparks.gov/amphibians/view.php?sciName=Ambystoma+maculatum) (_Ambystoma maculatum_). Her species is native to much of the eastern United States, including the Appalachian Mountains. You'll spot ;) her around the site.

### Feeds

Subscribe to the [full site feed](/atom.xml). Each [tag](/tags) also has its own feed, linked from its page.

### AI

All of the words written here are my own. The templates and styles will also always be written by me.

I sometimes use AI for research or help with code; when I do, I'll say so.

### Privacy

I use [Umami](https://umami.is/) for basic analytics like page views and referrers. It's self-hosted, collects no personal information, and uses no cookies.
