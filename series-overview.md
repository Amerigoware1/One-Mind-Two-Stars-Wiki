---
layout: default
title: "One Mind Two Stars Series Overview"
---

# The definitive guide to the sci-fi series by Emmery Chrisco

<div class="card-bg" markdown="1">

## Series Metadata

**Genre:** Speculative Hard Sci-Fi / Character-Driven Space Opera  
**Target Audience:** Adult / YA Crossover  
**Core Themes:** Autonomy, Neurodiversity, First Contact Ethics, Found Family, Sustainable Systems  
**Series Length:** Nine-book generational ennealogy (three connected trilogies spanning ~60 years)  

</div> <div class="card-bg" markdown="1">

## Series Logline

> A girl whose single consciousness spans two bodies becomes the first bridge between humanity and a hidden alien collective—sparking a multi-generational legacy that reshapes both species across sixty years on the moon Ares.

</div> <div class="card-bg" markdown="1">

## Book-by-Book Breakdown

## Book-by-Book Breakdown

{% for arc in site.data.books.arcs %}

### {{ arc.title }} ({{ arc.years }})

{% for b in arc.books %}
* **Book {{ b.number }}: {{ b.title }} ({{ b.year | default: arc.years }})** – {{ b.logline }} {% if b.page %}[📖 Wiki]({{ b.page | relative_url }}){% endif %}{% if b.sample %} | [✍️ Sample]({{ b.sample | relative_url }}){% endif %}
{% endfor %}
{% endfor %}


</div> <div class="card-bg" markdown="1">

## Why This Series Stands Out & Publishing Info

* **Highlights:** Grounded scientific rigor, non-humanoid liquid-metal alien concepts, interactive worldbuilding, and timely themes on colonization and identity.
* **Available Materials:** Complete Book 1 manuscript (~93,000 words), character bios, outlines through Book 6, and a series bible.
* **Contact:** Emmery Chrisco at [echrisco@gmail.com](mailto:echrisco@gmail.com) | [Explore full wiki]({{ '/index.html' | relative_url }})

</div> <div class="card-bg" markdown="1">

## Explore the Universe

* [🪐 Star System Overview]({{ '/solarsystemoverview.html' | relative_url }})
* [🌌 Galinstanians Biology & Culture]({{ '/galinstanians.html' | relative_url }})
* [⚙️ MRE Technology Breakdown]({{ '/mre.html' | relative_url }})
* [🚜 The Wayfarer Rover]({{ '/wayfarer.html' | relative_url }})
* [👥 Character Bios & Relationships]({{ '/_characters/' | relative_url }})
* [💡 Inspiration Behind the Story]({{ '/behind-the-story.html' | relative_url }})

</div>