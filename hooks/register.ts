import type { Register } from 'claude-code'

/**
 * SuperClaude++ function hooks.
 *
 * Rules that used to live only in RULES.md prose are enforced here, where the
 * engine applies them mechanically. Shell hooks (hooks.json) cover the rest.
 */
export const register: Register = on => {
  // RULES.md "Git Preferences — No Co-Authored-By". The setting that actually
  // carries this is `attribution.commit: ""` in config/settings.json: Claude
  // Code's built-in plugins sit above this one in the chain and can pass the
  // event on without it (observed on 2.1.335), so this hook is a second layer
  // for builds where it is reached. PR footers are left as the harness writes them.
  on('attribution.text', { kind: 'commit' }, () => ({ text: '' }))

  // Replaces the v3.3 InstructionsLoaded echo banner (whose stdout nobody saw).
  on('session.start', ($, e, next) => {
    if (e.isInteractive) $.ui.toast('SuperClaude++ loaded')
    return next(e)
  })
}
