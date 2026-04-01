## What each source gives the agent

<div class="six-grid">

<div class="box compact">
<p><span class="dot-inline" style="background:#4285f4"></span> <strong class="white">Issue Tracker</strong></p>
<p class="small">Root context. Pending changes, reporter feedback, stacktraces. The initial source of truth.</p>
</div>

<div class="box compact">
<p><span class="dot-inline" style="background:#ea4335"></span> <strong class="white">Gerrit</strong></p>
<p class="small">Source of code. See if the bug already has pending changes, or even abandoned/failed attempts.</p>
</div>

<div class="box compact">
<p><span class="dot-inline" style="background:#fbbc05"></span> <strong class="white">Code Search</strong></p>
<p class="small">Backbone for quickly finding things. Falls back to rg for local search when needed.</p>
</div>

<div class="box compact">
<p><span class="dot-inline" style="background:#34a853"></span> <strong class="white">Validation</strong></p>
<p class="small">Red/green testing. Xvfb display, autotest know-how, WPT runner. Config for samplers and reproducers.</p>
</div>

<div class="box compact">
<p><span class="dot-inline" style="background:#4285f4"></span> <strong class="white">LUCI / Final validation</strong></p>
<p class="small">Upload (no reviewer yet), let bots run. Agent reads jobs + output. Loop is not closed until green.</p>
</div>

<div class="box compact">
<p><span class="dot-inline" style="background:#ffc107"></span> <strong class="white">Human gate</strong></p>
<p class="small">Red/green test + sampler for manual validation. Review yourself on Gerrit. Sleep on it. Defend it. Then find reviewers. <span class="muted">(Finding reviewers is a separate breakout talk...)</span></p>
</div>

</div>
