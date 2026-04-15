## What each source gives the agent

<div class="two-col" style="align-items:start; gap:12px;">

<div style="display:grid; gap:10px;">

<div class="box compact equal-card">
<p><span class="dot-inline" style="background:#4285f4"></span> <strong class="white">Issue Tracker</strong></p>
<p class="small"><strong>Starting truth:</strong> bug scope, reporter notes, repro steps, and expected behavior. This sets the target.</p>
</div>

<div class="box compact equal-card">
<p><span class="dot-inline" style="background:#ea4335"></span> <strong class="white">Gerrit</strong></p>
<p class="small"><strong>Change history:</strong> active CLs, abandoned attempts, and reviewer feedback. This avoids repeating failed paths.</p>
</div>

<div class="box compact equal-card">
<p><span class="dot-inline" style="background:#fbbc05"></span> <strong class="white">Code Search</strong></p>
<p class="small"><strong>Navigation engine:</strong> jump to the right files, symbols, and callsites fast. Local <code>rg</code> fills gaps.</p>
</div>

</div>

<div style="display:grid; gap:10px;">

<div class="box compact equal-card">
<p><span class="dot-inline" style="background:#34a853"></span> <strong class="white">Validation</strong></p>
<p class="small"><strong>Proof loop:</strong> red then green tests, stable reproducers, and deterministic checks before upload.</p>
</div>

<div class="box compact equal-card">
<p><span class="dot-inline" style="background:#4285f4"></span> <strong class="white">LUCI / Final validation</strong></p>
<p class="small"><strong>Reality check:</strong> bots run on clean infra at scale. The loop is only closed when CI is green.</p>
</div>

<div class="box compact equal-card">
<p><span class="dot-inline" style="background:#ffc107"></span> <strong class="white">Human gate</strong></p>
<p class="small"><strong>Final call:</strong> sanity check the diff, verify behavior, ask yourself "is it defendable?", then pair a bit with the model to clear open questions before asking for review.</p>
</div>

</div>

</div>
