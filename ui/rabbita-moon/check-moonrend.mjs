// Real local assembly, synthetic lighting sample, five deterministic frames.
import { createRequire } from 'node:module'
import assert from 'node:assert/strict'
const { chromium } = createRequire(import.meta.url)(process.env.PLAYWRIGHT_MODULE || 'playwright')
const browser = await chromium.launch({
  channel: 'chrome',
  args: ['--allow-file-access-from-files', '--enable-unsafe-swiftshader'],
})
try {
  const page = await browser.newPage({ viewport: { width: 840, height: 550 }, serviceWorkers: 'block' })
  const errors = []
  page.on('pageerror', (e) => errors.push(e.stack))
  page.on('console', (m) => {
    if (m.type() === 'error' || /GL_INVALID|WebGL: INVALID|GL_OUT_OF_MEMORY/.test(m.text()))
      errors.push(m.text())
  })
  await page.route(/^https?:/, (route) => route.abort())
  await page.goto(new URL('./moonrend-test.html', import.meta.url).href)
  await page.waitForFunction(() => document.querySelector('output').value !== 'starting', null, {
    polling: 150,
    timeout: 90000,
  })
  const result = await page.locator('output').textContent()
  console.log(result)
  assert.match(result, /^Passed/)
  const stats = await page.evaluate(() => {
    const { renderedFrames, moonrendRenderCalls, moonrendRenderTriangles } =
      document.querySelector('canvas').dataset
    return { renderedFrames, moonrendRenderCalls, moonrendRenderTriangles }
  })
  console.log(stats)
  assert.equal(stats.renderedFrames, '5')
  assert.ok(stats.moonrendRenderTriangles > 40000)
  if (process.env.MOONREND_IMAGES)
    await page.screenshot({ path: process.env.MOONREND_IMAGES + '/moonmoon.png' })
  assert.deepEqual(errors, [])
} finally {
  await browser.close()
}
