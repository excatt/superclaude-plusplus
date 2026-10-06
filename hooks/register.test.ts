import { expect, test } from 'claude-code/testing'

const CLAUDE_TRAILER = 'Co-Authored-By: Claude <noreply@anthropic.com>'

test('commit attribution trailer is dropped', async ($, on) => {
  on('attribution.text', (_$, e) => ({ text: e.text }))   // stands for the engine
  const result = await $.attribution.text({ kind: 'commit', text: CLAUDE_TRAILER })
  expect(result.text).toBe('')
})

test('pr attribution is left to the harness', async ($, on) => {
  on('attribution.text', (_$, e) => ({ text: e.text }))
  const result = await $.attribution.text({ kind: 'pr', text: 'Generated with Claude Code' })
  expect(result.text).toBe('Generated with Claude Code')
})
