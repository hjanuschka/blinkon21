## How I actually do this with a day job

<div class="two-col">

<div class="box">
<p class="accent">The constraints</p>

- Full time Head of Engineering at krone.at
- A few hours per day for Chromium, max
- Everything is async, everything is remote
- Multiple checkouts, multiple servers, SSH + zellij
- I actually love context switching

</div>

<div class="box">
<p class="accent">The setup</p>

- 3 remote servers, ~4 Chromium checkouts each (2 DevTools)
- Long-running zellij sessions, continue from any machine
- Long-running complex CLs get a dedicated machine/checkout to quickly address and rebase
- Chrome Remote Desktop for UI validation
- Pi extension for review feedback assessment

</div>

</div>
