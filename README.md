# AGORPA by CAX: website

Plain static pages for GitHub Pages (no build step). `tools/check.sh` must print `site ok` before each push.

When the Chrome Web Store page exists, add this to `download.html` before the Uninstall heading:

```html
<h2>Chrome helper (optional)</h2>
<p>To let AGORPA put idle tabs to sleep, add the free AGORPA extension from the Chrome Web Store. Without it, tabs are left alone. <a href="STORE URL">Chrome Web Store page</a>.</p>
```

`terms.html` (between the `<!--EULA-->` markers) is generated from `docs/legal/eula.src` in the main repo by `docs/legal/build-legal.py`; edit the source, not the page. `refunds.html` is edited by hand. Both contain `{{PLACEHOLDERS}}` until Caris fills them in: `tools/check.sh` refuses to pass with them (that is deliberate, it blocks publishing); `tools/check.sh --draft` ignores them while drafting.
