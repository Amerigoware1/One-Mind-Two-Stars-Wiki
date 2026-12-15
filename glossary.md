---
layout: default
title: Glossary
---

<style>
/* ==========================================================================
   INTERACTIVE SEARCH, TABS & CATEGORY UTILITIES
   ========================================================================== */
.search-container {
  max-width: 700px;
  margin: 2rem auto;
  position: relative;
  z-index: 100;
}

.search-wrapper {
  position: relative;
}

#glossarySearch {
  width: 100%;
  padding: 0.75rem 1rem;
  font-size: 1rem;
  border: 2px solid var(--neon-violet);
  border-radius: 8px;
  background: rgba(12, 0, 40, 0.8);
  color: white;
  outline: none;
  box-shadow: 0 0 10px var(--glow-violet);
  transition: all 0.3s ease;
  font-family: 'Inter', sans-serif;
}

#glossarySearch:focus {
  border-color: var(--neon-cyan);
  box-shadow: 0 0 15px var(--glow-cyan);
}

#glossarySearch::placeholder {
  color: var(--text-muted);
  opacity: 0.7;
}

.clear-search {
  position: absolute;
  right: 0.75rem;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: var(--text-muted);
  cursor: pointer;
  font-size: 1.25rem;
  padding: 0;
  display: none;
}

.clear-search:hover {
  color: var(--neon-magenta);
  text-shadow: 0 0 8px var(--neon-magenta);
}

.search-dropdown {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  max-height: 300px;
  overflow-y: auto;
  background: rgba(10, 0, 34, 0.95);
  border: 2px solid var(--neon-cyan);
  border-top: none;
  border-radius: 0 0 8px 8px;
  display: none;
  z-index: 101;
  backdrop-filter: blur(10px);
  box-shadow: 0 10px 20px rgba(0, 232, 255, 0.2);
}

.search-dropdown.show {
  display: block;
}

.search-result {
  padding: 0.75rem 1rem;
  border-bottom: 1px solid var(--border-glow);
  cursor: pointer;
  transition: background 0.2s ease;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.search-result:hover {
  background: rgba(0, 232, 255, 0.15);
}

.result-category {
  font-size: 0.75rem;
  color: var(--neon-cyan);
  background: rgba(193, 60, 255, 0.2);
  border: 1px solid var(--neon-violet);
  padding: 0.125rem 0.5rem;
  border-radius: 4px;
  white-space: nowrap;
  font-family: 'Orbitron', sans-serif;
}

.result-name {
  flex: 1;
  color: var(--text-heading);
  font-weight: 500;
}

.result-link {
  color: var(--neon-cyan);
  font-size: 0.875rem;
  text-decoration: none;
}

.result-link:hover {
  color: var(--neon-magenta);
  text-shadow: 0 0 5px var(--glow-cyan);
}

/* -------- TABS -------- */
.tab-bar {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
  justify-content: center;
  margin: 1.5rem 0 1rem;
  padding: 0.75rem;
  background: var(--bg-card-dark);
  border: 1px solid var(--border-glow);
  border-radius: 8px;
}

.tab-btn {
  padding: 0.375rem 0.75rem;
  background: rgba(12, 0, 40, 0.4);
  border: 1px solid var(--border-glow);
  border-radius: 4px;
  color: var(--text-muted);
  cursor: pointer;
  font-size: 0.875rem;
  font-family: 'Orbitron', sans-serif;
  transition: all 0.2s ease;
}

.tab-btn:hover {
  background: rgba(193, 60, 255, 0.2);
  border-color: var(--neon-violet);
  color: var(--neon-cyan);
  box-shadow: 0 0 10px var(--glow-violet);
}

.tab-btn.active {
  background: rgba(193, 60, 255, 0.3);
  border-color: var(--neon-cyan);
  color: var(--neon-cyan);
  box-shadow: 0 0 12px var(--glow-cyan);
}

.tab-panel {
  display: none;
  animation: fadeIn 0.3s ease;
}

.tab-panel.active {
  display: block;
}

@keyframes fadeIn {
  0% { opacity: 0; }
  100% { opacity: 1; }
}

/* -------- HIGHLIGHT -------- */
.glossary-highlight {
  animation: highlight-pulse 2s ease-in-out;
  border-left: 4px solid var(--neon-cyan) !important;
  padding-left: 0.75rem !important;
}

@keyframes highlight-pulse {
  0%, 100% { background: rgba(0, 232, 255, 0); }
  50% { background: rgba(0, 232, 255, 0.15); }
}

/* Mobile */
@media (max-width: 768px) {
  .search-container {
    margin: 1rem auto;
  }
  .tab-bar {
    overflow-x: auto;
    justify-content: flex-start;
    white-space: nowrap;
    flex-wrap: nowrap;
  }
}
</style>

<div class="search-container">
  <div class="search-wrapper">
    <input
      type="text"
      id="glossarySearch"
      placeholder="Search glossary terms, categories, or descriptions..."
      autocomplete="off"
    >
    <button class="clear-search" id="clearSearch">×</button>
    <div class="search-dropdown" id="searchDropdown"></div>
  </div>

</div>

<!-- ========== TAB BAR ========== -->
<div class="tab-bar" id="tabBar">
  <button class="tab-btn active" data-tab="tech">⚙️Technology</button>
  <button class="tab-btn" data-tab="astronomy">🌌Heavenly Bodies</button>
  <button class="tab-btn" data-tab="characters">👨🏻‍👩🏻‍👦🏻‍👦🏻Characters</button>
  <button class="tab-btn" data-tab="slang">🌬️Slang</button>
  <button class="tab-btn" data-tab="aliens">🪔Galinstanians</button>
  <button class="tab-btn" data-tab="medical">⚕️Medical</button>
  <button class="tab-btn" data-tab="locations">🏯Locations</button>
  <button class="tab-btn" data-tab="politics">🏛️Politics &amp; Organizations</button>
  <button class="tab-btn" data-tab="arts">🖼️Arts &amp; 🎼Culture</button>
<button class="tab-btn" data-tab="relationships">💞 Identity &amp; Relationships</button>

</div>

<!-- ========== TAB PANELS ========== -->

<!-- TECHNOLOGY -->
<div class="tab-panel active" id="panel-tech">
  <h2 class="category-header">Technology</h2>

  <div class="card-bg glossary-item" data-name="Auto-Otto" data-category="tech" data-search="auto otto automatic induction charger ottoman magnetism holopad charge device landing pad heels">
    <h2><a href="{{ '/auto-otto.html' | relative_url }}">Auto-Otto (automatic induction charger)</a></h2>
    <p><strong>Pronunciation:</strong> /ˈɔːtoʊ ˈɒtoʊ/<button class="speak-button">🔊</button></p>
    <p>Magnetic induction charging ottoman. A soft landing pad for heels that is firm enough to charge devices without them slipping off. See full entry → <a href="{{ '/auto-otto.html' | relative_url }}">auto-otto page</a></p>
  </div>

  <div class="card-bg glossary-item" data-name="Artificial Gills" data-category="tech" data-search="gills underwater breathing wetsuit">
    <h2><a href="{{ '/artificial-gills.html' | relative_url }}">Artificial Gills</a></h2>
    <p><strong>Pronunciation:</strong> /ˌɑːrtɪˈfɪʃəl ɡɪlz/<button class="speak-button">🔊</button></p>
    <p>Device to extract air from water integrated with a wetsuit.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Artificial Neural Interface" data-category="tech" data-search="ANI brain interface communication telepathy galinstanian">
    <h2><a href="{{ '/ani.html' | relative_url }}">Artificial Neural Interface</a></h2>
    <p><strong>Pronunciation:</strong> /ˌɑːrtɪˈfɪʃəl ˈnjʊərəl ˈɪntərfeɪs/ or commonly: ANI /ˌeɪ ɛn ˈaɪ/<button class="speak-button">🔊</button></p>
    <p>A device designed to allow normal humans to transmit thoughts to the Galinstanians. Soon after, it was exapted as a device to communicate with the AI for medical monitoring and proactive environmental controls.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Bismuth Veins" data-category="tech" data-search="bismuth network waveguide elf electromagnetic galinstanian communication">
    <h2><a href="{{ '/bismuth-network.html' | relative_url }}">Bismuth Veins / Bismuth Network</a></h2>
    <p><strong>Pronunciation:</strong> /ˈbɪzməθ veɪnz/<button class="speak-button">🔊</button></p>
    <p>Naturally occurring (but cultivated by galinstanians) deposits of bismuth that act as a waveguide for electromagnetic frequencies in the ELF range. Carries Galinstanian communication and human radio signals.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Butterflies" data-category="tech" data-search="papilio personal flight harness VTOL strap-on coaxial contra-rotating morphing smart-blades gaze-directed navigation two-second rule soft lock corded hand controllers prone flight emergency pitch-up canyon descent cliff ascent">
    <h2><a href="{{ '/butterflies.html' | relative_url }}">Butterflies</a></h2>
    <p><strong>Pronunciation:</strong> /ˈbʌtərflaɪ/ (colloquial); <em>Papilio</em>-Class /pəˈpɪlioʊ/ (official)<button class="speak-button">🔊</button></p>
    <p>Strap-on, human-piloted VTOL mobility units worn as a backpack harness, deployed in 2276 to replace remote micro-drones for canyon descent, cliff ascent, and tight-space exploration. Each harness mounts four high-output brushless electric ducted fans in a coaxial contra-rotating configuration (two blades per arm spinning in opposite directions), doubling thrust within a compact frame suited to Ares' 0.8 atm atmosphere. Morphing smart-blades of piezoelectric composite dynamically alter pitch and camber in real time to maximize lift efficiency. Navigation uses gaze-directed "Two-Second Rule" targeting with a "Soft Lock" safety requiring a body lean or thumb-trigger to engage, backed by corded hand controllers for absolute reliability in rugged terrain. The pilot transitions from standing to a prone, head-first flight position within a split second via the "Harness Tug" sequence, and emergency pitch-up braking reverses the launch logic to land upright on foot. Certified pilots must complete rigorous PPE and harmonic-safety training before solo deployment.</p>
  </div>
  
  <div class="card-bg glossary-item" data-name="Celectrum" data-category="tech" data-search="instrument music electronic crescent">
    <h2><a href="{{ '/celectrum.html' | relative_url }}">Celectrum</a></h2>
    <p><strong>Pronunciation:</strong> /sɛˈlɛktrəm/<button class="speak-button">🔊</button></p>
    <p>A crescent-shaped electronic instrument played through gesture and proximity, generating ambient sound via aurora-like energy fields. Designed to layer music without strings or keys, it symbolizes emotional resonance and unseen forces made audible.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Chronometer" data-category="tech" data-search="time clock measurement duration">
    <h2>Chronometer</h2>
    <p><strong>Pronunciation:</strong> /krəˈnɒmɪtər/<button class="speak-button">🔊</button></p>
    <p>Standard timekeeping device. Used throughout to mark times and durations.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Cryo-Silk" data-category="tech" data-search="cryo-silk textile material garment lyocell modal graphene fiber-optic MRE">
    <h2><a href="{{ '/cryo-silk.html' | relative_url }}">Cryo-Silk</a></h2>
    <p><strong>Pronunciation:</strong> /ˈkraɪoʊ sɪlk/<button class="speak-button">🔊</button></p>
    <p>An open-source advanced smart-apparel material blending graphene-infused high-denier lyocell with a plush MicroModal lining and flexible polymer optical fibers. Originally engineered by Dr. Alex Cruiz and Amerigo Carisco to soothe infant Celectra’s hypersensitive skin, its exceptional thermoregulation, durability, and phone-controlled, color-shifting aesthetic have made it the mainstream garment standard across the planetary and station networks.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Disintegrator (portable)" data-category="tech" data-search="handheld vaporize rock atom bore mining">
    <h2><a href="{{ '/mining-disintegrator.html' | relative_url }}">Disintegrator (portable)</a></h2>
    <p><strong>Pronunciation:</strong> /pɔːrtəbəl dɪsˈɪntɪɡreɪtər/<button class="speak-button">🔊</button></p>
    <p>A hand‑held directed‑energy tool that vaporizes rock atom by atom. Used for mining, cave access, and by Kret to create his unauthorized borehole.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Galinstan" data-category="tech" data-search="eutectic alloy gallium indium tin liquid metal">
    <h2>Galinstan</h2>
    <p><strong>Pronunciation:</strong> /ɡəˈlɪnstæn/<button class="speak-button">🔊</button></p>
    <p>The eutectic alloy (gallium, indium, tin) that forms the bodies of the Galinstanians. Liquid at room temperature, non‑toxic, with high electrical conductivity.</p>
  </div>

<div class="card-bg glossary-item" data-name="Holopad" data-category="tech" data-search="holopad holo-pad holo pad data tablet screen display monitor">
    <h2><a href="{{ '/holopad.html' | relative_url }}">Holopad</a></h2>
    <p><strong>Pronunciation:</strong> /ˈhoʊloʊˌpæd/<button class="speak-button">🔊</button></p>
    <p>A portable, handheld data tablet utilizing a completely transparent aluminosilicate glass substrate wrapped in an opaque composite frame. Rather than projecting light into mid-air, it utilizes advanced autostereoscopic light-field displays and real-time eye tracking to generate perceived 3D depth inside the display volume (the "Shadowbox Illusion"). Standard models feature a built-in liquid crystal layer for instant opacity control, an active ultrasonic "sonic shiver" self-cleaning system, and support for virtual haptic keyboards or resonant styluses.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Holoscreen" data-category="tech" data-search="holoscreen holo-screen holo screen display monitor television terminal bulkhead panel">
    <h2><a href="{{ '/holopad.html' | relative_url }}">Holoscreen</a></h2>
    <p><strong>Pronunciation:</strong> /ˈhoʊloʊˌskriːn/<button class="speak-button">🔊</button></p>
    <p>A large-scale, stationary or self-standing display panel leveraging the same transparent light-field architecture as a holopad. Commonly integrated directly into architectural bulkheads, workspace partitions, or bridge terminals, holoscreens coordinate dense multi-user parallax tracking to display distinct, distortion-free 3D spatial data to multiple observers simultaneously. Frequently linked with automated environment protocols to toggle the liquid crystal matrix from clear glass to deep opacity, serving as dynamic privacy barriers or synthetic night-shift window shuttering.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Hardline Network" data-category="tech" data-search="cable communication wired colony">
    <h2>Hardline Network</h2>
    <p><strong>Pronunciation:</strong> /ˈhɑːrdlaɪn ˈnɛtwɜːrk/<button class="speak-button">🔊</button></p>
    <p>A colony communication system using physical cables rather than wireless. Installed by Roan post‑disclosure to maintain contact during flares or jamming.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Memory Veins" data-category="tech" data-search="bismuth historical record resonance galinstanian consciousness">
    <h2><a href="{{ '/bismuth-network.html' | relative_url }}">Memory Veins</a></h2>
    <p><strong>Pronunciation:</strong> /ˈmɛməri veɪnz/<button class="speak-button">🔊</button></p>
    <p>Bismuth veins that record the electromagnetic resonance‑patterns of Galinstanian consciousness over time. A historical archive embedded in the stone.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Mining Disintegrator" data-category="tech" data-search="mining excavation atomize materials MRE reclamation portable">
    <h2><a href="{{ '/mining-disintegrator.html' | relative_url }}">Mining Disintegrator</a></h2>
    <p><strong>Pronunciation:</strong> /ˈmaɪnɪŋ dɪsˈɪntɪɡreɪtər/<button class="speak-button">🔊</button></p>
    <p>Large-scale excavation device that atomizes materials into base components for sorting and storage, based on MRE reclamation principles. Portable variant available for precision work.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Molecular Reconfiguration Engine" data-category="tech" data-search="MRE matter synthesis reclamation atom">
    <h2><a href="{{ '/mre.html' | relative_url }}">Molecular Reconfiguration Engine (mre)</a></h2>
    <p><strong>Pronunciation:</strong> /məˈlɛkjələr ˌriːkənˌfɪɡjʊˈreɪʃən ˈɛndʒɪn/<button class="speak-button">🔊</button></p>
    <p>Advanced device for matter synthesis and reclamation. See full entry → <a href="{{ '/mre.html' | relative_url }}">MRE page</a></p>
  </div>

  <div class="card-bg glossary-item" data-name="Pacifier" data-category="tech" data-search="sonic pacifier sp-4 acoustic compliance weapon ultrasound probe taser stun lullaby binky chief security roan biometric less-lethal emitter">
    <h2><a href="{{ '/pacifier.html' | relative_url }}">Pacifier (SP-4)</a></h2>
    <p><strong>Pronunciation:</strong> /ˈpæsɪfaɪər ˌɛs piː ˈfɔːr/<button class="speak-button">🔊</button></p>
    <p>Handheld sonic compliance emitter with a gated probe module; the only weapon pattern the MRE will fabricate, released solely to the Chief of Security under live biometric confirmation. See full entry → <a href="{{ '/pacifier.html' | relative_url }}">SP-4 page</a></p>
  </div>

  <div class="card-bg glossary-item" data-name="Portable MRE" data-category="tech" data-search="field mre matter recycler extractor synthesis food equipment">
    <h2><a href="{{ '/mre.html' | relative_url }}">Portable MRE (field-mre)</a></h2>
    <p><strong>Pronunciation:</strong> /ˈpɔːrtəbəl ɛm ɑːr iː/<button class="speak-button">🔊</button></p>
    <p>A portable version of the colony’s Matter Recycler/Extractor. Can synthesize food, equipment, and clothing from raw materials and stored blueprints. Celectra steals one from Kret’s office.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Reclamatics" data-category="tech" data-search="cleaning bot sterilization drone molecular disintegration">
    <h2><a href="{{ '/reclamatics.html' | relative_url }}">Reclamatics</a></h2>
    <p><strong>Pronunciation:</strong> /ˌrɛkləˈmætɪks/<button class="speak-button">🔊</button></p>
    <p>Automated cleaning and sterilization drones that utilize molecular disintegration technology to break down contaminants, dust, and biological residues into base components for recycling or safe disposal. Commonly deployed in habitats, spacecraft, and research facilities.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Resonance Chamber" data-category="tech" data-search="resonance chamber standing wave resonator bismuth vein frequency neural signal amplifier galinstanian">
    <h2><a href="{{ '/resonance-chamber.html' | relative_url }}">Resonance Chamber</a></h2>
    <p><strong>Pronunciation:</strong> /ˈrɛzənəns ˈtʃeɪmbər/<button class="speak-button">🔊</button></p>
    <p>A subterranean architectural node constructed by the Galinstanians using a specific geometric bismuth configuration. It functions as a physical standing wave resonator and neural amplifier, using constructive interference to sharpen cross-body synchronicity at an exact field frequency of 21.7 Hz.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Standing Wave Resonator" data-category="tech" data-search="chamber bismuth vein frequency neural signal">
    <h2><a href="{{ '/bismuth-network.html' | relative_url }}">Standing Wave Resonator</a></h2>
    <p><strong>Pronunciation:</strong> /ˈstændɪŋ weɪv ˈrɛzəneɪtər/<button class="speak-button">🔊</button></p>
    <p>The chamber the Galinstanians built to amplify Celectra’s neural signal using bismuth vein geometry tuned to her interbody frequency (~21.7-hz).</p>
  </div>

<div class="card-bg glossary-item" data-name="Sleipnir, The" data-category="tech" data-search="sleipnir freighter ship odin expedition fusion torch mass driver bullets easter eggs super-earth">
    <h2><a href="{{ '/sleipnir.html' | relative_url }}">The Sleipnir</a></h2>
    <p><strong>Pronunciation:</strong> /ˈslaɪpnɪər/<button class="speak-button">🔊</button></p>
    <p>New Eden's first heavy interplanetary freighter, assembled in the orbital shipyards of Utopis Station and first deployed in 2280 for the Odin Expedition. At 184 meters, the fusion-torch ship is built for brute-force physics: a Dual-Core fusion drive for high-G burns, water-and-polyethylene-shielded spine, and a rotating habitation ring spinning at 3 RPM to match New Eden's 0.9g. Rather than burning fuel lifting cargo out of Odin's brutal gravity well, the Sleipnir loiters in high orbit and catches metal ingots fired up by a surface Mass Driver — plain ferrous slugs the crew calls "bullets," and non-ferrous metals packed in iron sabot shells nicknamed "Easter eggs." Named for Odin's eight-legged steed, it rides between worlds. See full entry → <a href="{{ '/sleipnir.html' | relative_url }}">Sleipnir page</a></p>
  </div>

  <!-- NEW: Glide Pod -->
  <div class="card-bg glossary-item" data-name="Glide Pod" data-category="tech" data-search="maglev buggy vehicle all-terrain mlv-01 dust-skimmer glider-kart">
    <h2><a href="{{ '/glide-pod.html' | relative_url }}">MLV‑01 "Glide Pod" Maglev Buggy</a></h2>
    <p><strong>Pronunciation:</strong> /ˈɡlaɪd ˌpɒd/<button class="speak-button">🔊</button></p>
    <p>A high‑mobility recreational all‑terrain vehicle using hubless maglev drive and kinetic harvesting. Known as Glide Pod, Dust‑Skimmer, or Glider‑Kart. Seats 1–2 in twin recumbent positions, top speed 85 km/h.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Utara" data-category="tech" data-search="ai sentient unified thought resource architecture">
    <h2><a href="{{ '/characters/utara.html' | relative_url }}">Utara</a></h2>
    <p><strong>Pronunciation:</strong> /uːˈtɑːrə/<button class="speak-button">🔊</button></p>
    <p>Unified Thought and Resource Architecture—sentient AI of the system.</p>
  </div>
  
  <div class="card-bg glossary-item" data-name="The Wayfarer" data-category="tech" data-search="rover expedition vehicle mag-lev survey jointed tank tracks acoustic dampening bismuth-alloy hydroponics lithic chamber global planetary survey team">
    <h2><a href="{{ '/wayfarer.html' | relative_url }}">The Wayfarer</a></h2>
    <p><strong>Pronunciation:</strong> /ˈweɪˌfærər/<button class="speak-button">🔊</button></p>
    <p>A massive, custom-built, multi-segmented planetary exploration rover commissioned in 2276 for the Global Planetary Survey Team. Measuring 42.5 meters in length with a crew capacity of 12–15, <em>The Wayfarer</em> combines heavy-duty tank tracks for traction with an internal mag-lev suspension that completely decouples the crew compartments from mechanical vibration. Its three articulated segments—the Command &amp; Seismic "Head," the Habitation &amp; Hydroponics "Heart," and the mag-lev-suspended Bio-Harmonic &amp; Lithic "Soul"—are wrapped in a resonance-shielded bismuth-alloy hull and acoustic metamaterial baffles, rendering the vehicle effectively invisible to sensitive Galinstanian networks.</p>
  </div>

</div><!-- end panel-tech -->

<!-- ASTRONOMY -->
<div class="tab-panel" id="panel-astronomy">
  <h2 class="category-header">Heavenly Bodies</h2>

  <div class="card-bg glossary-item" data-name="Ares" data-category="astronomy" data-search="mars moon chaos">
    <h2><a href="{{ '/ares-wiki.html' | relative_url }}">Ares</a></h2>
    <p><strong>Pronunciation:</strong> /ˈɛəriːz/<button class="speak-button">🔊</button></p>
    <p>Mars-like moon of Chaos, slightly warmer and more massive than Mars.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Barycenter" data-category="astronomy" data-search="gravitational center orbit binary bodies">
    <h2>Barycenter</h2>
    <p><strong>Pronunciation:</strong> /ˈbærɪˌsɛntər/<button class="speak-button">🔊</button></p>
    <p>The gravitational center around which two celestial bodies orbit. Celectra uses it as a metaphor for her two bodies orbiting her single consciousness.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Chaos" data-category="astronomy" data-search="super-jupiter planet orbit binary">
    <h2>Chaos</h2>
    <p><strong>Pronunciation:</strong> /ˈkeɪ.ɒs/<button class="speak-button">🔊</button></p>
    <p>Warm super-Jupiter orbiting the binary stars Ciara and Niamh.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Ciara" data-category="astronomy" data-search="star orange dwarf binary">
    <h2>Ciara</h2>
    <p><strong>Pronunciation:</strong> /ˈkɪərə/ or /ˈkɪrə/<button class="speak-button">🔊</button></p>
    <p>Dimmer K-type orange dwarf star in the binary system.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Great Resonance" data-category="astronomy" data-search="coronal mass ejection niamh ionized galinstanian consciousness">
    <h2>Great Resonance</h2>
    <p><strong>Pronunciation:</strong> /ɡreɪt ˈrɛzənəns/<button class="speak-button">🔊</button></p>
    <p>The ancient coronal mass ejection from Niamh that ionized the Galinstanians’ ancestral pools and gave them collective consciousness.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Niamh" data-category="astronomy" data-search="star yellow dwarf binary">
    <h2>Niamh</h2>
    <p><strong>Pronunciation:</strong> /niːv/<button class="speak-button">🔊</button></p>
    <p>Brighter G-type yellow star in the binary system.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Oisín" data-category="astronomy" data-search="planet tidally locked niamh">
    <h2>Oisín</h2>
    <p><strong>Pronunciation:</strong> /ˈɒʃiːn/ or /ˈoʊʃiːn/<button class="speak-button">🔊</button></p>
    <p>Closest planet to Niamh, tidally locked.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Oscar" data-category="astronomy" data-search="moon rocky oisin">
    <h2>Oscar</h2>
    <p><strong>Pronunciation:</strong> /ˈɒskər/<button class="speak-button">🔊</button></p>
    <p>Rocky moon orbiting Oisín.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Hermes" data-category="astronomy" data-search="hermes moon chaos volcanic tidal heating orange">
  <h2>Hermes</h2>
  <p><strong>Pronunciation:</strong> /ˈhɜːrmiːz/ <button class="speak-button">🔊</button></p>
  <p>The innermost moon of Chaos. Volcanic and glowing orange due to intense tidal heating.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Athena" data-category="astronomy" data-search="athena moon chaos cold airless crystalline">
  <h2>Athena</h2>
  <p><strong>Pronunciation:</strong> /əˈθiːnə/ <button class="speak-button">🔊</button></p>
  <p>A cold, airless moon of Chaos, glittering with crystalline deposits.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Poseidon" data-category="astronomy" data-search="poseidon moon chaos ancient cratered resilient">
  <h2>Poseidon</h2>
  <p><strong>Pronunciation:</strong> /pəˈsaɪdən/ <button class="speak-button">🔊</button></p>
  <p>An ancient and resilient moon of Chaos, marked by a heavily cratered surface.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Demeter" data-category="astronomy" data-search="demeter moon chaos adaptive stable mid-orbit">
  <h2>Demeter</h2>
  <p><strong>Pronunciation:</strong> /dɪˈmiːtər/ <button class="speak-button">🔊</button></p>
  <p>An adaptive moon of Chaos residing in a stable mid-orbit.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Ra" data-category="astronomy" data-search="ra planet gas giant egyptian anubis isis osiris">
  <h2>Ra</h2>
  <p><strong>Pronunciation:</strong> /rɑː/ <button class="speak-button">🔊</button></p>
  <p>A gas giant named for the Egyptian sun god, accompanied by the moons Anubis, Isis, and Osiris.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Odin" data-category="astronomy" data-search="odin planet super-earth norse dark geologically active thor loki">
  <h2>Odin</h2>
  <p><strong>Pronunciation:</strong> /ˈoʊdɪn/ <button class="speak-button">🔊</button></p>
  <p>A dark, geologically active Super-Earth with Norse-named moons (Thor, Loki, Freyja, Baldr).</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Vishnu" data-category="astronomy" data-search="vishnu planet ocean world frozen subsurface indian">
  <h2>Vishnu</h2>
  <p><strong>Pronunciation:</strong> /ˈvɪʃnuː/ <button class="speak-button">🔊</button></p>
  <p>A frozen ocean world with subsurface oceans and Indian-named moons (Lakshmi, Shiva, Krishna).</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Quetzalcoatl" data-category="astronomy" data-search="quetzalcoatl planet gas giant aztec feathered serpent">
  <h2>Quetzalcoatl</h2>
  <p><strong>Pronunciation:</strong> /ˌkɛtsɑːlˈkoʊɑːtəl/ <button class="speak-button">🔊</button></p>
  <p>A gas giant named for the Aztec Feathered Serpent deity, with Aztec-named moons.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Amaterasu" data-category="astronomy" data-search="amaterasu planet frozen gas giant japanese sun goddess">
  <h2>Amaterasu</h2>
  <p><strong>Pronunciation:</strong> /əˌmætəˈrɑːtsuː/ <button class="speak-button">🔊</button></p>
  <p>A frozen gas giant named for the Japanese sun goddess.</p>
  <p><small>📖 See full details → <a href="{{ '/solarsystemoverview.html' | relative_url }}">System Overview</a></small></p>
</div>

</div><!-- end panel-astronomy -->

<!-- CHARACTERS -->
<div class="tab-panel" id="panel-characters">
  <h2 class="category-header">Characters &amp; Conditions</h2>

  <div class="card-bg glossary-item" data-name="Bridge" data-category="characters" data-search="celectra role connection galinstanian human transmitter">
    <h2>Bridge</h2>
    <p><strong>Pronunciation:</strong> /brɪdʒ/<button class="speak-button">🔊</button></p>
    <p>Celectra’s self‑described role as the only human who can transmit thoughts to the Galinstanians and relay their communications back. Not ambassador – a connection between places always meant to be reached.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Celectricity" data-category="characters" data-search="celectra neural signals brains">
    <h2><a href="{{ '/mononous-disomas.html' | relative_url }}">Celectricity</a></h2>
    <p><strong>Pronunciation:</strong> /sɛˈlɛktrɪsɪti/<button class="speak-button">🔊</button></p>
    <p>Celectra’s name for the neural signal that connects her two brains across distance. The “hum” she feels between her bodies. Distinct from “Celectrics” (the condition).</p>
  </div>

  <div class="card-bg glossary-item" data-name="Celectrics" data-category="characters" data-search="mononous disomas condition twin bodies">
    <h2><a href="{{ '/mononous-disomas.html' | relative_url }}">Celectrics</a></h2>
    <p><strong>Pronunciation:</strong> /sɛˈlɛktrɪks/<button class="speak-button">🔊</button></p>
    <p>Celectra's informal name for her condition, Mononous Disomas.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Mononous Disomas" data-category="characters" data-search="condition twin bodies one consciousness">
    <h2><a href="{{ '/mononous-disomas.html' | relative_url }}">Mononous Disomas</a></h2>
    <p><strong>Pronunciation:</strong> /ˈmɒnənəs dɪˈsoʊməs/<button class="speak-button">🔊</button></p>
    <p>Celectra's condition: one consciousness spanning identical twin bodies. Clinical Greek‑derived term: “one mind, two bodies.” She dislikes it because it sounds like a disease.</p>
  </div>

</div><!-- end panel-characters -->

<!-- SLANG -->
<div class="tab-panel" id="panel-slang">
  <h2 class="category-header">Slang</h2>
  <div class="glossary-group">
    <p>Common informal terminology used by teens and young adults on Ares and Utopis, often rooted in astronomy or orbital life.</p>

    <h3>Positive / Affectionate</h3>

    <div class="card-bg glossary-item" data-name="Aurora" data-category="slang" data-search="slang calming soothing presence">
      <h2>Aurora</h2>
      <p><strong>Pronunciation:</strong> /ɔːˈrɔːrə/<button class="speak-button">🔊</button></p>
      <p>Someone with a calming, soft, or visually soothing presence.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Constellating" data-category="slang" data-search="slang working together harmony">
      <h2>Constellating</h2>
      <p><strong>Pronunciation:</strong> /ˈkɒnstəˌleɪtɪŋ/<button class="speak-button">🔊</button></p>
      <p>Working together in harmony; forming a cohesive group or moment.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Full-Spectrum" data-category="slang" data-search="slang emotionally honest open">
      <h2>Full-Spectrum</h2>
      <p><strong>Pronunciation:</strong> /fʊl ˈspɛktrəm/<button class="speak-button">🔊</button></p>
      <p>Emotionally honest and open in a healthy, balanced way.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Hard-Dock" data-category="slang" data-search="slang collision trip embarrassing">
      <h2>Hard-Dock</h2>
      <p><strong>Pronunciation:</strong> /hɑːrd dɒk/<button class="speak-button">🔊</button></p>
      <p>A slang term for an unintended collision with the ground, wall, or another person—usually embarrassing, occasionally painful.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Orbit Buddy" data-category="slang" data-search="slang buddy friend pal">
      <h2>Orbit Buddy</h2>
      <p><strong>Pronunciation:</strong> /ˈɔːrbɪt ˌbʌdi/<button class="speak-button">🔊</button></p>
      <p>A close friend whose life naturally aligns with one's own.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Perihelion" data-category="slang" data-search="slang closeness joy happiness">
      <h2>Perihelion</h2>
      <p><strong>Pronunciation:</strong> /ˌpɛriˈhiːliən/<button class="speak-button">🔊</button></p>
      <p>A peak moment of closeness, joy, or emotional warmth.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Solar" data-category="slang" data-search="slang attractive hot sexy charismatic">
      <h2>Solar</h2>
      <p><strong>Pronunciation:</strong> /ˈsoʊlər/<button class="speak-button">🔊</button></p>
      <p>Attractive, warm, charismatic; someone who lights up a room.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Starborn" data-category="slang" data-search="slang gifted genius brilliant">
      <h2>Starborn</h2>
      <p><strong>Pronunciation:</strong> /ˈstɑːrˌbɔːrn/<button class="speak-button">🔊</button></p>
      <p>Gifted or exceptionally talented; someone seen as destined for greatness.</p>
    </div>

    <h3>Neutral / Descriptive</h3>

    <div class="card-bg glossary-item" data-name="Aphelion" data-category="slang" data-search="slang distant withdrawn space">
      <h2>Aphelion</h2>
      <p><strong>Pronunciation:</strong> /æfˈhiːliən/<button class="speak-button">🔊</button></p>
      <p>Emotionally distant; needing space or pulling away to recharge.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Gravity Check" data-category="slang" data-search="slang reminder reality ground">
      <h2>Gravity Check</h2>
      <p><strong>Pronunciation:</strong> /ˈɡrævɪti tʃɛk/<button class="speak-button">🔊</button></p>
      <p>A grounding reminder or reality check from a friend.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Moonphase" data-category="slang" data-search="slang mood shift cycle emotional">
      <h2>Moonphase</h2>
      <p><strong>Pronunciation:</strong> /ˈmuːnˌfeɪz/<button class="speak-button">🔊</button></p>
      <p>Shifting moods; natural emotional cycling.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Nebular" data-category="slang" data-search="slang confused foggy mixed signals">
      <h2>Nebular</h2>
      <p><strong>Pronunciation:</strong> /ˈnɛbjələr/<button class="speak-button">🔊</button></p>
      <p>Confused, foggy, or giving mixed emotional signals.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Nebulous" data-category="slang" data-search="slang dreamy spacey scatterbrained charming">
      <h2>Nebulous</h2>
      <p><strong>Pronunciation:</strong> /ˈnɛbjələs/<button class="speak-button">🔊</button></p>
      <p>Pretty but spacey, dreamy, or scatterbrained in a charming way.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Neutron Star" data-category="slang" data-search="slang memorial deceased grief influence">
      <h2>Neutron Star</h2>
      <p><strong>Pronunciation:</strong> /ˈnjuː.trɒn stɑːr/<button class="speak-button">🔊</button></p>
      <p>(colloquial, memorial) A term used for a deceased loved one whose presence has diminished in physical space but not in influence. Though the body is gone, their emotional gravity remains—dense, bright, and inescapable. Survivors are warned not to "orbit too close," lest memory collapse into obsession.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Orbital Load" data-category="slang" data-search="slang workload busy responsibilities stress">
      <h2>Orbital Load</h2>
      <p><strong>Pronunciation:</strong> /ˈɔːrbɪtəl loʊd/<button class="speak-button">🔊</button></p>
      <p>A heavy workload or piled-up responsibilities.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Retrograde" data-category="slang" data-search="slang setback backward slide unproductive">
      <h2>Retrograde</h2>
      <p><strong>Pronunciation:</strong> /rɛtroʊˌɡreɪd/<button class="speak-button">🔊</button></p>
      <p>A setback or backward slide; an unproductive day.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Stellar Drift" data-category="slang" data-search="slang growing apart relationship distance shift">
      <h2>Stellar Drift</h2>
      <p><strong>Pronunciation:</strong> /ˈstɛlər drɪft/<button class="speak-button">🔊</button></p>
      <p>Growing apart from someone; a natural shift in relationships.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Shade-beast" data-category="slang" data-search="trauma fear therapeutic metaphor walk toward">
      <h2>Shade-beast</h2>
      <p><strong>Pronunciation:</strong> /ʃeɪd biːst/<button class="speak-button">🔊</button></p>
      <p>A therapeutic metaphor from Zoë’s sessions: the thing you must walk toward rather than away from to realize it can’t hurt you. Represents trauma and fear.</p>
    </div>

    <h3>Negative / Critical</h3>

    <div class="card-bg glossary-item" data-name="Black Hole" data-category="slang" data-search="slang negative draining selfish empty">
      <h2>Black Hole</h2>
      <p><strong>Pronunciation:</strong> /blæk hoʊl/<button class="speak-button">🔊</button></p>
      <p>An emotionally draining person or institution; takes everything, gives nothing.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Cold Fusion" data-category="slang" data-search="slang manipulation pressure fake calm">
      <h2>Cold Fusion</h2>
      <p><strong>Pronunciation:</strong> /koʊld ˈfjuːʒən/<button class="speak-button">🔊</button></p>
      <p>A calm, polite exterior hiding pressure or manipulation.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Coronal Flare" data-category="slang" data-search="slang anger outburst temper explosive">
      <h2>Coronal Flare</h2>
      <p><strong>Pronunciation:</strong> /kəˈroʊnəl flɛər/<button class="speak-button">🔊</button></p>
      <p>An explosive outburst of anger or intense emotion.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Dark Matter" data-category="slang" data-search="slang mystery hidden influence secret">
      <h2>Dark Matter</h2>
      <p><strong>Pronunciation:</strong> /dɑːrk ˈmætər/<button class="speak-button">🔊</button></p>
      <p>Someone who works behind the scenes or influences things mysteriously.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Dead Satellite" data-category="slang" data-search="slang unavailable disengaged cold silent">
      <h2>Dead Satellite</h2>
      <p><strong>Pronunciation:</strong> /dɛd ˈsætəˌlaɪt/<button class="speak-button">🔊</button></p>
      <p>Emotionally unavailable or completely disengaged.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Event Horizon" data-category="slang" data-search="slang trap bureaucracy point no return">
      <h2>Event Horizon</h2>
      <p><strong>Pronunciation:</strong> /ɪˈvɛnt həˈraɪzən/<button class="speak-button">🔊</button></p>
      <p>A bureaucratic or personal point of no return; once you're in, you're trapped.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Faultline" data-category="slang" data-search="slang volatile unpredictable danger unstable">
      <h2>Faultline</h2>
      <p><strong>Pronunciation:</strong> /ˈfɔːltlaɪn/<button class="speak-button">🔊</button></p>
      <p>A volatile, unpredictable person likely to cause emotional disruption.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Gamma-Brained" data-category="slang" data-search="slang smart reckless dangerous brilliant">
      <h2>Gamma-Brained</h2>
      <p><strong>Pronunciation:</strong> /ˈɡæmə breɪnd/<button class="speak-button">🔊</button></p>
      <p>Highly intelligent but dangerously reckless; brilliant without caution.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Red Giant" data-category="slang" data-search="slang ego dominant overbearing loud">
      <h2>Red Giant</h2>
      <p><strong>Pronunciation:</strong> /rɛd ˈdʒaɪənt/<button class="speak-button">🔊</button></p>
      <p>An ego-dominating person who expands to take over every situation.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Ringlord" data-category="slang" data-search="slang rules rigid bossy authority">
      <h2>Ringlord</h2>
      <p><strong>Pronunciation:</strong> /ˈrɪŋlɔːrd/<button class="speak-button">🔊</button></p>
      <p>A rigid rule-enforcer who prioritizes procedures over people.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Telemetry" data-category="slang" data-search="slang watching prying supervisor spying">
      <h2>Telemetry</h2>
      <p><strong>Pronunciation:</strong> /təˈlɛmɪtri/<button class="speak-button">🔊</button></p>
      <p>Someone who watches others closely, especially in a supervisory or prying way.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Tidal-Locked" data-category="slang" data-search="slang stubborn mindset rigid unwilling">
      <h2>Tidal-Locked</h2>
      <p><strong>Pronunciation:</strong> /ˈtaɪdəl lɒkt/<button class="speak-button">🔊</button></p>
      <p>Stuck in one mindset; unwilling or unable to change perspective.</p>
    </div>

    <h3>Age &amp; Experience</h3>

    <div class="card-bg glossary-item" data-name="Baby Star" data-category="slang" data-search="slang young child kid youth">
      <h2>Baby Star</h2>
      <p><strong>Pronunciation:</strong> /ˈbeɪbi stɑːr/<button class="speak-button">🔊</button></p>
      <p>A very young person; affectionate term for a kid or pre-teen.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Comet-Tailed" data-category="slang" data-search="slang teen messy fast chaos energetic">
      <h2>Comet-Tailed</h2>
      <p><strong>Pronunciation:</strong> /ˈkɒmɪt teɪld/<button class="speak-button">🔊</button></p>
      <p>A kid or teen who rushes into things enthusiastically but leaves chaos behind.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Launchling" data-category="slang" data-search="slang newbie beginner trainee start">
      <h2>Launchling</h2>
      <p><strong>Pronunciation:</strong> /ˈlɔːntʃlɪŋ/<button class="speak-button">🔊</button></p>
      <p>A newbie; someone just starting a job, class, or responsibility.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Old Star" data-category="slang" data-search="slang elder respect experienced steady">
      <h2>Old Star</h2>
      <p><strong>Pronunciation:</strong> /oʊld stɑːr/<button class="speak-button">🔊</button></p>
      <p>An older person still respected; someone whose experience "burns steady."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Rust-Belted" data-category="slang" data-search="slang outdated old worn system">
      <h2>Rust-Belted</h2>
      <p><strong>Pronunciation:</strong> /rʌst ˈbɛltɪd/<button class="speak-button">🔊</button></p>
      <p>An older system, rule, or person seen as outdated or worn out.</p>
    </div>

    <div class="card-bg glossary-item" data-name="White Dwarf" data-category="slang" data-search="slang elderly sharp small wise quiet">
      <h2>White Dwarf</h2>
      <p><strong>Pronunciation:</strong> /waɪt dwɔːrf/<button class="speak-button">🔊</button></p>
      <p>An elderly person who's small, quiet, but still sharp and dense with experience.</p>
    </div>
  </div><!-- end card-bg wrapper for slang -->

</div><!-- end panel-slang -->

<!-- GALINSTANIANS -->
<div class="tab-panel" id="panel-aliens">
  <h2 class="category-header">Galinstanians</h2>
  <div class="card-bg glossary-item" data-name="Galinstanians" data-category="aliens" data-search="alien metal intelligent life">
    <h2><a href="{{ '/galinstanians.html' | relative_url }}">Galinstanians</a></h2>
    <p><strong>Pronunciation:</strong> /ˌɡælɪnˈstæni.ənz/<button class="speak-button">🔊</button></p>
    <p>Intelligent life based on the metal alloy galinstan. The indigenous, sentient, liquid‑metal beings living beneath Ares. Communicate via ELF electromagnetic fields. No collective name for themselves; named by Celectra.</p>
  </div>

</div><!-- end panel-aliens -->

<!-- MEDICAL -->
<div class="tab-panel" id="panel-medical">
  <h2 class="category-header">Medical Terms</h2>

  <div class="card-bg glossary-item" data-name="Biogenic Mineralization" data-category="medical" data-search="magnesium iron oxide skull waveguide galinstanian frequency">
    <h2>Biogenic Mineralization</h2>
    <p><strong>Pronunciation:</strong> /ˌbaɪoʊˈdʒɛnɪk ˌmɪnərəlaɪˈzeɪʃən/<button class="speak-button">🔊</button></p>
    <p>The unique magnesium and iron-oxide lacing in Celectra’s skull bones that acts as a biogenic waveguide, allowing her to broadcast on Galinstanian frequencies.</p>
  </div>

  <div class="card-bg glossary-item" data-name="CMS-1 Formula" data-category="medical" data-search="milkshake nutritional suspension metabolic bridge coconut">
    <h2><a href="{{ '/cms-1-formula.html' | relative_url }}">CMS-1 Formula (milkshake)</a></h2>
    <p><strong>Pronunciation:</strong> /siː ɛm ɛs wʌn ˈfɔːrmjʊlə/<button class="speak-button">🔊</button></p>
    <p>Originally synthesized on Utopis as an emergency high-density therapeutic to counteract Jenni Carisco’s acute gestational demineralization following the solar flare. Early formulations attempted to stabilize her brittle vascular walls and rapid bone density loss. Following her death, retrospective metabolic analysis revealed that the twins were actively drawing down specific trace elements to fuel their anomalous cellular and neural development. The formula was subsequently re-engineered as a pediatric metabolic stabilizer specifically tailored to support Celectra Carisco’s unique physiological demands. Tastes like coconut. Also called “milkshake.”</p>
  </div>

  <div class="card-bg glossary-item" data-name="Congenital Atrichia Universalis" data-category="medical" data-search="hairlessness complete alopecia congenital condition sam calder">
    <h2><a href="{{ '/atrichia-dossier.html' | relative_url }}">Congenital Atrichia Universalis</a></h2>
    <p><strong>Pronunciation:</strong> /kənˈdʒɛnɪtəl əˈtrɪkiə ˌjuːnɪˈvɜːrsəlɪs/<button class="speak-button">🔊</button></p>
    <p>A rare genetic condition resulting in complete absence of body hair, including scalp hair, eyebrows, and eyelashes, present from birth. Unlike alopecia areata, it is non‑scarring and non‑progressive. Individuals with this condition have smooth, often reflective skin on the scalp and elsewhere, and may be more sensitive to temperature extremes or UV exposure. In the Niamh‑Ciara system, the condition is managed with protective headwear, moisturising oils, and regular dermatological screening – not as a disability, but as a natural variation of human appearance.</p>
    <p><strong>Notable individuals:</strong> <a href="{{'/_characters/sam.html' | relative_url }}">Sam Calder</a>, audio engineer and co‑founder of the Samaya Gallery and <a href="{{'/_characters/indigo.html' | relative_url }}">Indigo Keahi-Calder</a>, Sam and Maya's daughter.</p>
    <p><small>📖 <em>Real‑world context:</em> See <a href="https://pmc.ncbi.nlm.nih.gov/articles/PMC4594399/" target="_blank" rel="noopener noreferrer">Wikipedia</a> for clinical details.</small></p>
  </div>

  <div class="card-bg glossary-item" data-name="Cryo-Silk" data-category="medical" data-search="cryo silk graphene lyocell thermal discharge heat pipe alex cruiz celectra albino skin neural damage onesies crib sheets">
    <h2><a href="{{ '/cryo-silk.html' | relative_url }}">Cryo-Silk</a></h2>
    <p><strong>Pronunciation:</strong> /ˈkraɪoʊ sɪlk/<button class="speak-button">🔊</button></p>
    <p><strong>Origin:</strong> Dr. Alex Cruiz, Orbital Medical Log 2225.10.14</p>
    <p><strong>Description:</strong> Originally prescribed as “Graphene-Infused High-Denier Lyocell (protocol-8)” for the infant Celectra. Alex began calling it “cryo‑silk” in his daily rounds because the graphene lattice provided the necessary thermal discharge (“cryo”), while the lyocell provided the sub‑micron smoothness required for her sensitive albino skin (“silk”).</p>
    <p><strong>History:</strong> The material was first used to manufacture onesies and crib sheets. Because her bodies were so small and their surface‑area‑to‑volume ratio was so high, her physiology threatened to cause heat‑induced neural damage. The cryo‑silk acts as a passive heat‑pipe, drawing thermal energy away from her spine and skulls and discharging it into the mattress or air. Celectra continues to use bedsheets and wear clothing made from cryo‑silk throughout her life.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Mononous Disomas" data-category="medical" data-search="medical condition twin bodies consciousness">
    <h2>Mononous Disomas</h2>
    <p><strong>Pronunciation:</strong> /ˈmɒnənəs dɪˈsoʊməs/<button class="speak-button">🔊</button></p>
    <p>Celectra's condition: one consciousness spanning identical twin bodies.</p>
  </div>

</div><!-- end panel-medical -->

<!-- LOCATIONS -->
<div class="tab-panel" id="panel-locations">
  <h2 class="category-header">Locations</h2>

  <div class="card-bg glossary-item" data-name="Bore Shaft" data-category="locations" data-search="vertical tunnel disintegrator cave system biometric door">
    <h2>Bore Shaft</h2>
    <p><strong>Pronunciation:</strong> /bɔːr ʃæft/<button class="speak-button">🔊</button></p>
    <p>A vertical tunnel created by a directed‑energy disintegrator. Used to access the cave system. The main bore shaft is secured with a biometric door.</p>
  </div>

  <div class="card-bg glossary-item" data-name="New Eden" data-category="locations" data-search="colony settlement ares pison river">
    <h2><a href="{{ '/new-eden.html' | relative_url }}">New Eden</a></h2>
    <p><strong>Pronunciation:</strong> /ˈnuː ˈiːdən/<button class="speak-button">🔊</button></p>
    <p>The first surface settlement established by colonists in the Niamh-Ciara system. Nestled in a crook of the north–south-running Pison River, New Eden blends modular colony units with newer stone, steel, and glass structures.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Pison River" data-category="locations" data-search="river ares swimming cave entrance">
    <h2>Pison River</h2>
    <p><strong>Pronunciation:</strong> /ˈpaɪsɒn ˈrɪvər/<button class="speak-button">🔊</button></p>
    <p>The river on Ares where Celectra went swimming on her birthday and where the cave entrance is located. Key location.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Plenum" data-category="locations" data-search="council chamber administrative building new eden">
    <h2><a href="{{ '/council.html' | relative_url }}">Plenum</a></h2>
    <p><strong>Pronunciation:</strong> /ˈpliːnəm/<button class="speak-button">🔊</button></p>
    <p>The council chamber and administrative building in New Eden’s town square.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Squeeze, The" data-category="locations" data-search="narrow passage crawl cave system half meter">
    <h2>The Squeeze</h2>
    <p><strong>Pronunciation:</strong> /ðə skwiːz/<button class="speak-button">🔊</button></p>
    <p>The narrow passage (approx. half a meter wide) that Celectra crawled through to enter the deep cave system. She scraped herself passing through.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Utopis" data-category="locations" data-search="space station orbit ares">
    <h2><a href="{{ '/utopis.html' | relative_url }}">Utopis</a></h2>
    <p><strong>Pronunciation:</strong> /ˈjuːtəpɪs/<button class="speak-button">🔊</button></p>
    <p>Space station orbiting Ares, home to Celectra and her father for the first seven years of her life.</p>
  </div>

</div><!-- end panel-locations -->

<!-- POLITICS -->
<div class="tab-panel" id="panel-politics">
  <h2 class="category-header">Politics &amp; Organizations</h2>

  <div class="card-bg glossary-item" data-name="First Contact Committee" data-category="politics" data-search="council protocol coexistence galinstanian santos roan alex cruiz amerigo zoë">
    <h2>First Contact Committee</h2>
    <p><strong>Pronunciation:</strong> /fɜːrst ˈkɒntækt kəˈmɪti/<button class="speak-button">🔊</button></p>
    <p>The council‑sanctioned body responsible for developing protocols for coexistence with the Galinstanians. Members: Santos, Roan, Alex Cruiz, Amerigo, Zoë, Celectra.</p>
  </div>

  <div class="card-bg glossary-item" data-name="Tribunal" data-category="politics" data-search="legal proceeding guilty probation demotion kret">
    <h2>Tribunal</h2>
    <p><strong>Pronunciation:</strong> /traɪˈbjuːnəl/<button class="speak-button">🔊</button></p>
    <p>The formal legal proceeding that found Dr. Kret guilty of unauthorized medical procedures and endangerment, leading to his probation and demotion.</p>
  </div>

  <div class="card-bg glossary-item" data-name="New Eden Council" data-category="politics" data-search="council government technocracy democracy 12 seats new eden plenum administrator">
  <h2><a href="{{ '/council.html' | relative_url }}">New Eden Council</a></h2>
  <p><strong>Pronunciation:</strong> /njuː ˈiːdən ˈkaʊnsəl/ <button class="speak-button">🔊</button></p>
  <p>The 12-seat, democratic technocratic governing body of New Eden. Daily administration, resource allocation, and judicial tribunals are facilitated by department experts, but ultimate sovereignty remains with the citizens, who retain an absolute democratic veto via referendum.</p>
  <p><small>📖 See full details → <a href="{{ '/council.html' | relative_url }}">The Plenum and the Council Chamber</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Directorate" data-category="politics" data-search="directorate executive department heads policy implementation budget">
  <h2>Directorate</h2>
  <p><strong>Pronunciation:</strong> /dɪˈrɛktərɪt/ <button class="speak-button">🔊</button></p>
  <p>The executive body that executes the policies set by the Council. Key Department Heads report to the Council but do not hold voting seats, attending sessions to defend budgets, present feasibility assessments, and implement council decisions.</p>
  <p><small>📖 See full details → <a href="{{ '/council.html' | relative_url }}">The Plenum and the Council Chamber</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Technocracy" data-category="politics" data-search="technocracy governance merit competence experts council">
  <h2>Technocracy</h2>
  <p><strong>Pronunciation:</strong> /tɛkˈnɒkrəsi/ <button class="speak-button">🔊</button></p>
  <p>New Eden's system of governance, where authority is derived from proven competence and merit. Field heads automatically assume Council seats, but their power is checked by direct popular vote and citizen referendums.</p>
  <p><small>📖 See full details → <a href="{{ '/council.html' | relative_url }}">The Plenum and the Council Chamber</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Listener Corps" data-category="politics" data-search="listener corps celectra galinstanian translation em electromagnetic bismuth network volunteers unfocusing">
  <h2>Listener Corps</h2>
  <p><strong>Pronunciation:</strong> /ˈlɪsənər kɔːr/ <button class="speak-button">🔊</button></p>
  <p>Humanity's foundational auxiliary translation team, founded by Celectra in 2239. Before the Artificial Neural Interface (ANI), volunteers were trained in mental "unfocusing" to passively receive and document Galinstanian electromagnetic impressions.</p>
  <p><small>📖 See full history → <a href="{{ '/listener-corps.html' | relative_url }}">Listener Corps & Stewardship</a></small></p>
</div>

<div class="card-bg glossary-item" data-name="Resonance Stewardship Program" data-category="politics" data-search="resonance stewardship program listener corps evolution bismuth network monitoring protection crust harmonic">
  <h2>Resonance Stewardship Program</h2>
  <p><strong>Pronunciation:</strong> /ˈrɛzənəns ˈstjuːərdʃɪp ˈproʊɡræm/ <button class="speak-button">🔊</button></p>
  <p>The 2255 evolution of the Listener Corps. With the ANI standardizing daily translation, this joint human-Galinstanian initiative shifted focus to monitoring, protecting, and studying the physical and harmonic health of the subsurface bismuth network and planetary crust.</p>
  <p><small>📖 See full history → <a href="{{ '/listener-corps.html' | relative_url }}">Listener Corps & Stewardship</a></small></p>
</div>

</div><!-- end panel-politics -->

<!-- ARTS -->
<div class="tab-panel" id="panel-arts">
  <h2 class="category-header">Arts &amp; Culture</h2>

  <div class="card-bg glossary-item" data-name="Parisian Promise" data-category="arts" data-search="song amerigo jenni memory love">
    <h2><a href="{{ '/parisian-promise.html' | relative_url }}">Parisian Promise</a></h2>
    <p><strong>Pronunciation:</strong> /pəˈrɪziən ˈprɒmɪs/<button class="speak-button">🔊</button></p>
    <p>A song written by Amerigo for his late wife Jenni. He hums it when he thinks no one can hear. Represents enduring love and memory.</p>
  </div>

  <div class="card-bg glossary-item" data-name="I Like The Me That I Am" data-category="arts" data-search="song maya celectra exhibition">
    <h2><a href="{{ '/i-like-me.html' | relative_url }}">I Like The Me That I Am</a></h2>
    <p><strong>Pronunciation:</strong> /aɪ laɪk ðə miː ðæt aɪ æm/<button class="speak-button">🔊</button></p>
    <p>A song written by Maya for Celectra sung by Maya at her art exhibition in Book 2. Rather than the romantic song Celectra feared it would be, its a song celebrating differences in friendship.</p>
  </div>
</div><!-- end panel-arts -->
<!-- IDENTITY & RELATIONSHIPS -->
<div class="tab-panel" id="panel-relationships">
  <h2 class="category-header">Identity &amp; Relationships</h2>
  <div class="glossary-group">
    <p>A living reference for the spectrum of gender identities, sexual and romantic orientations, and relationship structures recognized across Ares, Utopis, and the wider Niamh–Ciara system. These terms describe human experience; Galinstanian concepts of self and connection are structured differently and are covered under their own entries.</p>

    <h3>Gender Identities</h3>

    <div class="card-bg glossary-item" data-name="Agender" data-category="relationships" data-search="gender no gender null gender neutral">
      <h2>Agender</h2>
      <p><strong>Pronunciation:</strong> /eɪˈdʒɛndər/<button class="speak-button">🔊</button></p>
      <p>A person who does not identify with any gender, or who experiences a complete absence of gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Bigender" data-category="relationships" data-search="gender two genders dual">
      <h2>Bigender</h2>
      <p><strong>Pronunciation:</strong> /baɪˈdʒɛndər/<button class="speak-button">🔊</button></p>
      <p>A person who identifies with two genders, either simultaneously or fluidly.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Cisgender" data-category="relationships" data-search="gender identity birth sex aligned">
      <h2>Cisgender</h2>
      <p><strong>Pronunciation:</strong> /sɪsˈdʒɛndər/<button class="speak-button">🔊</button></p>
      <p>A person whose gender identity aligns with the sex they were assigned at birth.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Demiboy" data-category="relationships" data-search="gender partial boy man non-binary">
      <h2>Demiboy</h2>
      <p><strong>Pronunciation:</strong> /ˈdɛmi bɔɪ/<button class="speak-button">🔊</button></p>
      <p>A person who partially, but not fully, identifies as a boy or man—regardless of assigned sex at birth.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Demigirl" data-category="relationships" data-search="gender partial girl woman non-binary">
      <h2>Demigirl</h2>
      <p><strong>Pronunciation:</strong> /ˈdɛmi ɡɜːrl/<button class="speak-button">🔊</button></p>
      <p>A person who partially, but not fully, identifies as a girl or woman—regardless of assigned sex at birth.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Genderfluid" data-category="relationships" data-search="gender shifting fluid change">
      <h2>Genderfluid</h2>
      <p><strong>Pronunciation:</strong> /ˈdʒɛndər fluːɪd/<button class="speak-button">🔊</button></p>
      <p>A person whose gender identity shifts over time or depending on context.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Genderflux" data-category="relationships" data-search="gender intensity fluctuating">
      <h2>Genderflux</h2>
      <p><strong>Pronunciation:</strong> /ˈdʒɛndər flʌks/<button class="speak-button">🔊</button></p>
      <p>A person whose experience of gender varies in intensity—sometimes strong, sometimes faint, sometimes absent.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Genderqueer" data-category="relationships" data-search="gender non-normative queer umbrella">
      <h2>Genderqueer</h2>
      <p><strong>Pronunciation:</strong> /ˈdʒɛndər kwɪər/<button class="speak-button">🔊</button></p>
      <p>A person whose gender identity falls outside conventional gender norms. Often used as an umbrella term alongside non-binary.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Neutrois" data-category="relationships" data-search="gender neutral null agender">
      <h2>Neutrois</h2>
      <p><strong>Pronunciation:</strong> /ˈnjuːtrɔɪs/<button class="speak-button">🔊</button></p>
      <p>A person with a neutral or null gender identity—often described as genderless with a sense of neutrality rather than absence.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Non-binary" data-category="relationships" data-search="gender outside binary enby umbrella">
      <h2>Non-binary</h2>
      <p><strong>Pronunciation:</strong> /nɒn ˈbaɪnəri/<button class="speak-button">🔊</button></p>
      <p>An umbrella term for genders that fall outside the strict man/woman binary. Often shortened to "enby" (from NB).</p>
    </div>

    <div class="card-bg glossary-item" data-name="Pangender" data-category="relationships" data-search="gender all genders many">
      <h2>Pangender</h2>
      <p><strong>Pronunciation:</strong> /ˈpændʒɛndər/<button class="speak-button">🔊</button></p>
      <p>A person who identifies with all genders, or with a vast multiplicity of genders.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Transgender" data-category="relationships" data-search="gender trans birth sex different">
      <h2>Transgender</h2>
      <p><strong>Pronunciation:</strong> /trænzˈdʒɛndər/<button class="speak-button">🔊</button></p>
      <p>A person whose gender identity differs from the sex they were assigned at birth. Often shortened to "trans."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Androromantic" data-category="relationships" data-search="romantic men masculinity attraction">
      <h2>Androromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌændroʊroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>Romantic attraction to men or masculinity, regardless of the attractor's own gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Gyneromantic" data-category="relationships" data-search="romantic women femininity attraction">
      <h2>Gyneromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌdʒaɪnoʊroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>Romantic attraction to women or femininity, regardless of the attractor's own gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="AFAB" data-category="relationships" data-search="assigned female at birth sex modality">
      <h2>AFAB (Assigned Female at Birth)</h2>
      <p><strong>Pronunciation:</strong> /ˈeɪ fæb/ or /eɪ ɛf eɪ biː/<button class="speak-button">🔊</button></p>
      <p>Indicates that an individual was designated female at birth based on anatomical and biological markers; distinct from current gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="AMAB" data-category="relationships" data-search="assigned male at birth sex modality">
      <h2>AMAB (Assigned Male at Birth)</h2>
      <p><strong>Pronunciation:</strong> /ˈeɪ mæb/ or /eɪ ɛm eɪ biː/<button class="speak-button">🔊</button></p>
      <p>Indicates that an individual was designated male at birth based on anatomical and biological markers; distinct from current gender identity.</p>
    </div>
    
    <h3>Sexual Orientations</h3>

    <div class="card-bg glossary-item" data-name="Asexual" data-category="relationships" data-search="orientation no sexual attraction ace">
      <h2>Asexual</h2>
      <p><strong>Pronunciation:</strong> /eɪˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person who experiences little to no sexual attraction to others. Often shortened to "ace."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Bisexual" data-category="relationships" data-search="orientation two or more genders bi">
      <h2>Bisexual</h2>
      <p><strong>Pronunciation:</strong> /baɪˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person attracted to two or more genders. Often shortened to "bi."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Demisexual" data-category="relationships" data-search="orientation emotional bond attraction demi">
      <h2>Demisexual</h2>
      <p><strong>Pronunciation:</strong> /ˈdɛmiˌsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person who only experiences sexual attraction after forming a strong emotional bond.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Gay" data-category="relationships" data-search="orientation same gender men">
      <h2>Gay</h2>
      <p><strong>Pronunciation:</strong> /ɡeɪ/<button class="speak-button">🔊</button></p>
      <p>A person attracted to people of the same gender. Most commonly used for men attracted to men, but sometimes used as an umbrella term.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Graysexual" data-category="relationships" data-search="orientation rare attraction gray ace spectrum">
      <h2>Graysexual</h2>
      <p><strong>Pronunciation:</strong> /ˈɡreɪˌsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person who experiences sexual attraction rarely, weakly, or only under specific circumstances—falling on the ace spectrum between asexual and allosexual.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Heterosexual" data-category="relationships" data-search="orientation opposite gender straight">
      <h2>Heterosexual</h2>
      <p><strong>Pronunciation:</strong> /ˌhɛtərəˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person attracted to people of a gender different from their own. Commonly called "straight."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Lesbian" data-category="relationships" data-search="orientation women same gender">
      <h2>Lesbian</h2>
      <p><strong>Pronunciation:</strong> /ˈlɛzbiən/<button class="speak-button">🔊</button></p>
      <p>A woman who is attracted to women.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Omnisexual" data-category="relationships" data-search="orientation all genders aware omni">
      <h2>Omnisexual</h2>
      <p><strong>Pronunciation:</strong> /ˌɒmniˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person attracted to all genders, with gender still factoring into the attraction (unlike pansexual, where gender is not a factor).</p>
    </div>

    <div class="card-bg glossary-item" data-name="Pansexual" data-category="relationships" data-search="orientation all genders regardless pan">
      <h2>Pansexual</h2>
      <p><strong>Pronunciation:</strong> /pænˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person attracted to others regardless of gender. Often shortened to "pan."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Polysexual" data-category="relationships" data-search="orientation multiple genders not all poly">
      <h2>Polysexual</h2>
      <p><strong>Pronunciation:</strong> /ˌpɒliˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person attracted to multiple genders, but not all genders.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Queer" data-category="relationships" data-search="orientation umbrella reclaimed non-straight">
      <h2>Queer</h2>
      <p><strong>Pronunciation:</strong> /kwɪər/<button class="speak-button">🔊</button></p>
      <p>An umbrella term for sexual and gender identities outside the heterosexual/cisgender norm. Reclaimed from its historical use as a slur; not all people are comfortable with it, but it is widely used on Ares as a broad, inclusive label.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Questioning" data-category="relationships" data-search="orientation exploring unsure identity">
      <h2>Questioning</h2>
      <p><strong>Pronunciation:</strong> /ˈkwɛstʃənɪŋ/<button class="speak-button">🔊</button></p>
      <p>A person exploring or unsure of their sexual orientation, romantic orientation, or gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Androsexual" data-category="relationships" data-search="orientation men masculinity androphilic attraction">
      <h2>Androsexual / Androphilic</h2>
      <p><strong>Pronunciation:</strong> /ˌændroʊˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>Sexual attraction to men, boys, or masculinity, regardless of the attractor's own gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Ceterosexual" data-category="relationships" data-search="orientation non-binary enby genderqueer attraction">
      <h2>Ceterosexual</h2>
      <p><strong>Pronunciation:</strong> /ˌsɛtəroʊˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>Sexual attraction specifically toward non-binary, genderqueer, or otherwise non-binary-identified people.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Diamoric" data-category="relationships" data-search="orientation non-binary attraction umbrella">
      <h2>Diamoric</h2>
      <p><strong>Pronunciation:</strong> /ˌdaɪəˈmɔːrɪk/<button class="speak-button">🔊</button></p>
      <p>An umbrella term for attraction experienced by non-binary individuals that exists outside of monosexual or binary-anchored framing.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Enbian" data-category="relationships" data-search="orientation non-binary attracted to non-binary enby">
      <h2>Enbian</h2>
      <p><strong>Pronunciation:</strong> /ˈɛnbiən/<button class="speak-button">🔊</button></p>
      <p>A non-binary person who experiences attraction to other non-binary people (derived from "enby").</p>
    </div>

    <div class="card-bg glossary-item" data-name="Gynesexual" data-category="relationships" data-search="orientation women femininity gynephilic attraction">
      <h2>Gynesexual / Gynephilic</h2>
      <p><strong>Pronunciation:</strong> /ˌdʒaɪnoʊˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>Sexual attraction to women, girls, or femininity, regardless of the attractor's own gender identity.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Toric" data-category="relationships" data-search="orientation non-binary attracted to men">
      <h2>Toric</h2>
      <p><strong>Pronunciation:</strong> /ˈtɔːrɪk/<button class="speak-button">🔊</button></p>
      <p>A non-binary or agender person who is exclusively or primarily attracted to men.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Trixic" data-category="relationships" data-search="orientation non-binary attracted to women">
      <h2>Trixic</h2>
      <p><strong>Pronunciation:</strong> /ˈtrɪksɪk/<button class="speak-button">🔊</button></p>
      <p>A non-binary or agender person who is exclusively or primarily attracted to women.</p>
    </div>
    <h3>Romantic Orientations</h3>

    <div class="card-bg glossary-item" data-name="Aromantic" data-category="relationships" data-search="romantic no attraction aro">
      <h2>Aromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌeɪroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences little to no romantic attraction. Often shortened to "aro."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Biromantic" data-category="relationships" data-search="romantic two or more genders">
      <h2>Biromantic</h2>
      <p><strong>Pronunciation:</strong> /baɪroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences romantic attraction to two or more genders.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Demiromantic" data-category="relationships" data-search="romantic emotional bond attraction">
      <h2>Demiromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌdɛmiroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who only experiences romantic attraction after forming a strong emotional bond.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Grayromantic" data-category="relationships" data-search="romantic rare attraction gray aro spectrum">
      <h2>Grayromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌɡreɪroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences romantic attraction rarely, weakly, or only under specific circumstances—falling on the aro spectrum.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Heteroromantic" data-category="relationships" data-search="romantic opposite gender straight">
      <h2>Heteroromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌhɛtəroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences romantic attraction to people of a gender different from their own.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Homoromantic" data-category="relationships" data-search="romantic same gender">
      <h2>Homoromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌhoʊmoʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences romantic attraction to people of the same gender.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Panromantic" data-category="relationships" data-search="romantic all genders regardless">
      <h2>Panromantic</h2>
      <p><strong>Pronunciation:</strong> /pænroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences romantic attraction to others regardless of gender.</p>
    </div>

    <h3>Relationship Structures &amp; Preferences</h3>

    <div class="card-bg glossary-item" data-name="Ambiamorous" data-category="relationships" data-search="relationship mono poly comfortable either">
      <h2>Ambiamorous</h2>
      <p><strong>Pronunciation:</strong> /ˌæmbiˈæmərəs/<button class="speak-button">🔊</button></p>
      <p>A person comfortable with either monogamous or polyamorous relationship structures, without a strong preference for one over the other.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Casual" data-category="relationships" data-search="relationship no strings attached uncommitted hookup">
      <h2>Casual / No Strings Attached</h2>
      <p><strong>Pronunciation:</strong> /ˈkæʒuəl/<button class="speak-button">🔊</button></p>
      <p>A relationship or encounter without expectation of long-term commitment or exclusivity. Boundaries and expectations are openly discussed rather than assumed.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Celibate" data-category="relationships" data-search="relationship no sex abstinence celibacy">
      <h2>Celibate / Celibacy</h2>
      <p><strong>Pronunciation:</strong> /ˈsɛlɪbət/<button class="speak-button">🔊</button></p>
      <p>The conscious choice to abstain from sexual activity, whether temporarily or permanently. Distinct from asexuality (which is about attraction, not action).</p>
    </div>

    <div class="card-bg glossary-item" data-name="Hedonist" data-category="relationships" data-search="relationship pleasure pursuit hedonism sensory joy">
      <h2>Hedonist / Hedonism</h2>
      <p><strong>Pronunciation:</strong> /ˈhiːdənɪst/<button class="speak-button">🔊</button></p>
      <p>A person who pursues pleasure and sensory enjoyment as a central value. In relationship contexts, hedonism may describe someone who prioritizes shared joy, physical affection, and novel experiences—generally with informed consent and mutual respect.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Hierarchical Polyamory" data-category="relationships" data-search="relationship poly primary secondary hierarchy">
      <h2>Hierarchical Polyamory</h2>
      <p><strong>Pronunciation:</strong> /ˌhaɪəˈrɑːrkɪkəl ˌpɒliˈæməri/<button class="speak-button">🔊</button></p>
      <p>A polyamorous structure where partners are explicitly ranked—often as "primary" and "secondary"—with different levels of commitment, entanglement, or priority.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Kitchen Table Polyamory" data-category="relationships" data-search="relationship poly KTP family communal">
      <h2>Kitchen Table Polyamory (KTP)</h2>
      <p><strong>Pronunciation:</strong> /ˈkɪtʃɪn ˈteɪbəl ˌpɒliˈæməri/<button class="speak-button">🔊</button></p>
      <p>A polyamorous style where partners and metamours (partners' partners) are comfortable interacting socially—sharing meals, conversation, and community—even if they are not romantically involved with one another.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Monogamish" data-category="relationships" data-search="relationship mostly monogamous exceptions">
      <h2>Monogamish</h2>
      <p><strong>Pronunciation:</strong> /məˈnɒɡəmɪʃ/<button class="speak-button">🔊</button></p>
      <p>A primarily monogamous relationship that permits occasional exceptions—such as a shared encounter, a hall pass, or specific negotiated openness.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Monogamous" data-category="relationships" data-search="relationship one partner monogamist exclusive">
      <h2>Monogamous / Monogamist</h2>
      <p><strong>Pronunciation:</strong> /məˈnɒɡəməs/<button class="speak-button">🔊</button></p>
      <p>A relationship structure in which two people commit to romantic and sexual exclusivity with one another.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Open Relationship" data-category="relationships" data-search="relationship sexually open romantically exclusive">
      <h2>Open Relationship</h2>
      <p><strong>Pronunciation:</strong> /ˈoʊpən rɪˈleɪʃənʃɪp/<button class="speak-button">🔊</button></p>
      <p>A committed romantic relationship that is sexually open—partners may pursue sexual encounters with others under agreed boundaries, while the romantic partnership remains primary.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Parallel Polyamory" data-category="relationships" data-search="relationship poly separate parallel">
      <h2>Parallel Polyamory</h2>
      <p><strong>Pronunciation:</strong> /ˈpærəlɛl ˌpɒliˈæməri/<button class="speak-button">🔊</button></p>
      <p>A polyamorous style where partners maintain separate relationships with minimal overlap or interaction between metamours. Sometimes called "DADT" (don't ask, don't tell) in more extreme forms.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Polyamorous" data-category="relationships" data-search="relationship multiple partners consensual polyamorist poly">
      <h2>Polyamorous / Polyamorist</h2>
      <p><strong>Pronunciation:</strong> /ˌpɒliˈæmərəs/<button class="speak-button">🔊</button></p>
      <p>A relationship structure (or a person practicing it) in which multiple simultaneous romantic and/or sexual relationships are pursued openly, honestly, and with the informed consent of all involved. Often shortened to "poly."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Polyfidelity" data-category="relationships" data-search="relationship closed poly faithful group">
      <h2>Polyfidelity</h2>
      <p><strong>Pronunciation:</strong> /ˌpɒli fɪˈdɛlɪti/<button class="speak-button">🔊</button></p>
      <p>A closed polyamorous structure—often a triad or larger group—in which all members commit to exclusivity within the group. No outside partners are taken.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Relationship Anarchy" data-category="relationships" data-search="relationship no hierarchy autonomy RA rules">
      <h2>Relationship Anarchy (RA)</h2>
      <p><strong>Pronunciation:</strong> /rɪˈleɪʃənʃɪp ˈænɑːrki/<button class="speak-button">🔊</button></p>
      <p>A relationship philosophy that rejects imposed hierarchies and social scripts. Relationships are defined by the people in them rather than by labels, and no relationship is automatically assumed to take priority over another.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Solo Poly" data-category="relationships" data-search="relationship poly solo autonomous single">
      <h2>Solo Poly</h2>
      <p><strong>Pronunciation:</strong> /ˈsoʊloʊ pɒli/<button class="speak-button">🔊</button></p>
      <p>A polyamorous approach in which a person prioritizes autonomy, non-hierarchy, and independence—often eschewing the "relationship escalator" (cohabitation, marriage, shared finances) with any partner.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Swinging" data-category="relationships" data-search="relationship partner swap consensual recreational">
      <h2>Swinging</h2>
      <p><strong>Pronunciation:</strong> /ˈswɪŋɪŋ/<button class="speak-button">🔊</button></p>
      <p>A consensual recreational activity in which committed partners engage in sexual encounters with others, often together or at organized events. Distinct from polyamory in that emotional/romantic exclusivity may still be maintained.</p>
    </div>

    <h3>Attraction Spectrum &amp; Adjacent Terms</h3>

    <div class="card-bg glossary-item" data-name="Alloromantic" data-category="relationships" data-search="romantic standard attraction not aro">
      <h2>Alloromantic</h2>
      <p><strong>Pronunciation:</strong> /ˌæloʊroʊˈmæntɪk/<button class="speak-button">🔊</button></p>
      <p>A person who experiences romantic attraction in the conventional way—i.e., not on the aromantic spectrum.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Allosexual" data-category="relationships" data-search="sexual standard attraction not ace">
      <h2>Allosexual</h2>
      <p><strong>Pronunciation:</strong> /ˌæloʊˈsɛkʃuəl/<button class="speak-button">🔊</button></p>
      <p>A person who experiences sexual attraction in the conventional way—i.e., not on the asexual spectrum.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Alterous Attraction" data-category="relationships" data-search="attraction between platonic romantic gray area">
      <h2>Alterous Attraction</h2>
      <p><strong>Pronunciation:</strong> /ˈɔːltərəs əˈtrækʃən/<button class="speak-button">🔊</button></p>
      <p>A form of attraction that falls between platonic and romantic—characterized by emotional closeness and a desire for partnership that is neither fully romantic nor fully platonic.</p>
    </div>

    <div class="card-bg glossary-item" data-name="QPR" data-category="relationships" data-search="queerplatonic relationship committed non-romantic partnership">
      <h2>QPR (Queerplatonic Relationship)</h2>
      <p><strong>Pronunciation:</strong> /kjuː piː ɑːr/<button class="speak-button">🔊</button></p>
      <p>A committed, emotionally intimate partnership that is not romantic in nature. QPRs often involve shared life goals, cohabitation, or deep mutual support, but are explicitly defined by the people involved rather than by romantic or sexual expectations.</p>
    </div>

    <div class="card-bg glossary-item" data-name="Squish" data-category="relationships" data-search="platonic crush friend attraction">
      <h2>Squish</h2>
      <p><strong>Pronunciation:</strong> /skwɪʃ/<button class="speak-button">🔊</button></p>
      <p>A strong desire for platonic friendship or emotional closeness with a specific person—essentially a "platonic crush."</p>
    </div>

    <div class="card-bg glossary-item" data-name="Amatonormativity" data-category="relationships" data-search="societal assumption romantic love universal">
      <h2>Amatonormativity</h2>
      <p><strong>Pronunciation:</strong> /ˌæmətənoʊrˈmætɪvɪti/<button class="speak-button">🔊</button></p>
      <p>The societal assumption that romantic love is universally desired and that a monogamous romantic partnership is the natural or superior life path. Frequently discussed in aromantic and relationship-anarchist communities.</p>
    </div>
  </div><!-- end card-bg wrapper for relationships -->
</div><!-- end panel-relationships -->
<!-- ==========================================================================
     JAVASCRIPT: Search + Tabs
     ========================================================================== -->
<script>
(function() {
  'use strict';

  // -------- DOM refs --------
  const searchInput = document.getElementById('glossarySearch');
  const clearBtn = document.getElementById('clearSearch');
  const dropdown = document.getElementById('searchDropdown');
  const allItems = document.querySelectorAll('.glossary-item');
  const tabPanels = document.querySelectorAll('.tab-panel');
  const tabBtns = document.querySelectorAll('.tab-btn');

  // -------- Tab switching --------
  function switchTab(tabId) {
    // Update panels
    tabPanels.forEach(panel => {
      panel.classList.toggle('active', panel.id === 'panel-' + tabId);
    });
    // Update buttons
    tabBtns.forEach(btn => {
      btn.classList.toggle('active', btn.dataset.tab === tabId);
    });
    // Clear search input and dropdown when switching tabs
    searchInput.value = '';
    dropdown.classList.remove('show');
    clearBtn.style.display = 'none';
    // Remove any highlights
    allItems.forEach(item => item.classList.remove('glossary-highlight'));
  }

  // 👇 PLACE THE TRAFFIC CONTROLLER HERE (Inside the function, below switchTab)
  window.addEventListener('DOMContentLoaded', () => {
    const currentHash = window.location.hash.substring(1);
    if (currentHash) {
      switchTab(currentHash);
      
      const targetPanel = document.getElementById('panel-' + currentHash);
      if (targetPanel) {
        targetPanel.scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
    }
  });

  // -------- Regular Tab Click Events --------
  tabBtns.forEach(btn => {
    btn.addEventListener('click', function(e) {
      const tab = this.dataset.tab;
      switchTab(tab);
    });
  });

  // -------- Search logic follows down here normally... --------

  // -------- Search logic --------
  function getSearchableText(item) {
    // data-search + name + description (innerText)
    const searchAttr = item.dataset.search || '';
    const name = (item.dataset.name || '').toLowerCase();
    // get all paragraph text except buttons
    const desc = item.textContent.replace(/\s+/g, ' ').trim().toLowerCase();
    return (searchAttr + ' ' + name + ' ' + desc).toLowerCase();
  }

  function performSearch(query) {
    const q = query.trim().toLowerCase();
    if (!q) {
      dropdown.classList.remove('show');
      clearBtn.style.display = 'none';
      // remove highlights
      allItems.forEach(item => item.classList.remove('glossary-highlight'));
      return;
    }

    // Gather matches
    const matches = [];
    allItems.forEach(item => {
      const text = getSearchableText(item);
      if (text.includes(q)) {
        // Determine which tab this item belongs to
        const parentPanel = item.closest('.tab-panel');
        const tabId = parentPanel ? parentPanel.id.replace('panel-', '') : null;
        const category = item.dataset.category || 'unknown';
        const name = item.dataset.name || 'Unknown';
        // find link or just name
        const linkEl = item.querySelector('a');
        const link = linkEl ? linkEl.getAttribute('href') : '#';
        const displayName = linkEl ? linkEl.textContent : name;
        matches.push({
          item: item,
          tabId: tabId,
          category: category,
          name: displayName,
          link: link
        });
      }
    });

    if (matches.length === 0) {
      dropdown.innerHTML = '<div class="search-result" style="color: var(--text-muted); justify-content:center;">No results found</div>';
      dropdown.classList.add('show');
      clearBtn.style.display = 'block';
      return;
    }

    // Build dropdown
    let html = '';
    matches.forEach(m => {
      html += `<div class="search-result" data-tab="${m.tabId}" data-link="${m.link}">
        <span class="result-category">${m.category}</span>
        <span class="result-name">${m.name}</span>
        <a href="${m.link}" class="result-link">↗</a>
      </div>`;
    });
    dropdown.innerHTML = html;
    dropdown.classList.add('show');
    clearBtn.style.display = 'block';

    // Click on a result: switch tab, highlight item, scroll to it
    dropdown.querySelectorAll('.search-result').forEach(resultDiv => {
      resultDiv.addEventListener('click', function(e) {
        // If click is on the link itself, let it navigate normally
        if (e.target.tagName === 'A') return;
        const tab = this.dataset.tab;
        const link = this.dataset.link;
        if (tab) {
          switchTab(tab);
          // Find the corresponding item and highlight
          const targetItem = document.querySelector(`.glossary-item[data-name="${this.querySelector('.result-name').textContent}"]`);
          if (targetItem) {
            // Remove previous highlights
            allItems.forEach(el => el.classList.remove('glossary-highlight'));
            targetItem.classList.add('glossary-highlight');
            // Scroll to it
            targetItem.scrollIntoView({ behavior: 'smooth', block: 'center' });
          }
          // Close dropdown
          dropdown.classList.remove('show');
          clearBtn.style.display = 'none';
          searchInput.value = '';
        } else if (link && link !== '#') {
          window.location.href = link;
        }
      });
    });
  }

  // -------- Input events --------
  searchInput.addEventListener('input', function() {
    performSearch(this.value);
  });

  searchInput.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
      this.value = '';
      dropdown.classList.remove('show');
      clearBtn.style.display = 'none';
      allItems.forEach(item => item.classList.remove('glossary-highlight'));
    }
  });

  clearBtn.addEventListener('click', function() {
    searchInput.value = '';
    dropdown.classList.remove('show');
    this.style.display = 'none';
    allItems.forEach(item => item.classList.remove('glossary-highlight'));
    searchInput.focus();
  });

  // Close dropdown on outside click
  document.addEventListener('click', function(e) {
    if (!e.target.closest('.search-wrapper')) {
      dropdown.classList.remove('show');
    }
  });

// -------- Speech synthesis (speak buttons) --------
document.querySelectorAll('.speak-button').forEach(btn => {
  btn.addEventListener('click', function(e) {
    e.stopPropagation();
    
    // Find the parent glossary-item or card-bg
    const item = this.closest('.glossary-item, .card-bg');
    if (!item) return;
    
    // Get the actual word from the <h2> tag. 
    // .textContent naturally strips out HTML, so it works whether the text 
    // is plain or wrapped inside an <a> tag.
    const h2 = item.querySelector('h2');
    let text = '';
    
    if (h2) {
      text = h2.textContent.trim();
    } else if (item.dataset.name) {
      // Fallback to the data-name attribute if the <h2> is missing
      text = item.dataset.name.trim();
    }
    
    if (!text) return;

    if (window.speechSynthesis) {
      const utterance = new SpeechSynthesisUtterance(text);
      utterance.rate = 0.9;
      utterance.pitch = 1;
      window.speechSynthesis.speak(utterance);
    }
  });
});

})();
</script>