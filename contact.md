---
layout: page
title: Contact
eyebrow: Contact
lede: A terminal, a topic, a message. Goes straight to my inbox.
permalink: /contact/
---

<div class="contact-term">
  <p class="ct-crumb">~/contact</p>
  <h2 class="ct-cmd">$ ./contact --new-message</h2>
  <p class="ct-dim"># opens a message to the maintainer of securityfirstai.org</p>

  <hr class="ct-rule">

  <form action="https://api.web3forms.com/submit" method="POST" id="contact-form">
    <input type="hidden" name="access_key" value="8a44d079-7411-4a10-94f1-dbf453aacf72">
    <input type="hidden" name="subject" id="ct-subject" value="[Security disclosure] Message from the contact form">
    <input type="hidden" name="from_name" value="securityfirstai.org contact form">

    <div class="ct-field">
      <span class="ct-label">topic</span>
      <div class="ct-chips" role="radiogroup" aria-label="Topic">
        <button type="button" class="ct-chip on" role="radio" aria-checked="true" data-subject="Security disclosure">Security disclosure</button>
        <button type="button" class="ct-chip" role="radio" aria-checked="false" data-subject="Correction">Correction</button>
        <button type="button" class="ct-chip" role="radio" aria-checked="false" data-subject="Feedback">Feedback</button>
        <button type="button" class="ct-chip" role="radio" aria-checked="false" data-subject="Post idea">Post idea</button>
        <button type="button" class="ct-chip" role="radio" aria-checked="false" data-subject="Hello">Just saying hi</button>
      </div>
    </div>

    <div class="ct-subject" aria-live="polite">
      <span class="ct-k">subject:</span> <span class="ct-v" id="ct-subject-preview">[Security disclosure] Message from the contact form</span>
    </div>

    <div class="ct-field">
      <label class="ct-label" for="ct-email">your email</label>
      <input id="ct-email" type="email" name="email" placeholder="you@example.com" autocomplete="email" required>
    </div>

    <div class="ct-field">
      <label class="ct-label" for="ct-message">message</label>
      <textarea id="ct-message" name="message" placeholder="Which post or pack, and what's on your mind?" required></textarea>
    </div>

    <input type="checkbox" name="botcheck" class="ct-hp" tabindex="-1" autocomplete="off" aria-hidden="true">

    <button class="ct-send" type="submit">→ send</button>
    <p class="ct-fine"># sent through a third-party form service — no address is printed on this page.</p>
  </form>
</div>

<script>
  (function () {
    var chips = Array.prototype.slice.call(document.querySelectorAll('.ct-chip'));
    var preview = document.getElementById('ct-subject-preview');
    var hidden = document.getElementById('ct-subject');
    function pick(chip) {
      chips.forEach(function (c) { c.classList.remove('on'); c.setAttribute('aria-checked', 'false'); });
      chip.classList.add('on');
      chip.setAttribute('aria-checked', 'true');
      var s = '[' + chip.dataset.subject + '] Message from the contact form';
      preview.textContent = s;
      hidden.value = s;
    }
    chips.forEach(function (chip) { chip.addEventListener('click', function () { pick(chip); }); });
  })();
</script>
